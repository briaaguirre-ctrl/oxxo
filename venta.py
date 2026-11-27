from conexion import conectar

class Venta:

    def __init__(self, inventario):
        self.__inventario = inventario
        self.__productos = {}
        self.__confirmada = False

    def agregar_producto(self, codigo, cantidad):
        if self.__confirmada:
            raise ValueError("La venta ya fue confirmada.")

        if cantidad <= 0:
            raise ValueError("La cantidad debe ser mayor que cero.")

        producto = self.__inventario.buscar_producto(codigo)

        cantidad_actual = self.__productos.get(codigo, 0)
        cantidad_total = cantidad_actual + cantidad

        if cantidad_total > producto.stock:
            raise ValueError("No hay suficiente stock disponible.")

        self.__productos[codigo] = cantidad_total

    def calcular_total(self):
        total = 0

        for codigo, cantidad in self.__productos.items():
            producto = self.__inventario.buscar_producto(codigo)
            total += producto.calcular_precio_final() * cantidad

        return total

    def listar_productos(self):
        detalle = []

        for codigo, cantidad in self.__productos.items():
            producto = self.__inventario.buscar_producto(codigo)

            detalle.append({
                "codigo": codigo,
                "nombre": producto.nombre,
                "cantidad": cantidad,
                "precio": producto.precio,
                "subtotal": producto.precio * cantidad
            })

        return detalle

    def confirmar_venta(self, metodo_pago, monto_recibido=0):

        if self.__confirmada:
            raise ValueError("Esta venta ya fue confirmada.")

        if not self.__productos:
            raise ValueError("No hay productos en la venta.")

        total = self.calcular_total()
        metodo_pago = metodo_pago.lower()

        if metodo_pago not in ["efectivo", "debito", "credito"]:
            raise ValueError("Método de pago no válido.")

        if metodo_pago == "efectivo":
            if monto_recibido < total:
                raise ValueError("El dinero recibido no alcanza para pagar.")

            vuelto = monto_recibido - total
            monto_pago = monto_recibido

        else:
            vuelto = 0
            monto_pago = total

        for codigo, cantidad in self.__productos.items():
            producto = self.__inventario.buscar_producto(codigo)

            if cantidad > producto.stock:
                raise ValueError(
                    f"Stock insuficiente para {producto.nombre}."
                )

        conexion = conectar()

        if conexion is None:
            raise ConnectionError("No se pudo conectar con MySQL.")

        cursor = conexion.cursor()

        try:
            cursor.execute(
                """
                INSERT INTO ventas (fecha_venta, total)
                VALUES (NOW(), %s)
                """,
                (total,)
            )

            id_venta = cursor.lastrowid

            for codigo, cantidad in self.__productos.items():

                producto = self.__inventario.buscar_producto(codigo)

                cursor.execute(
                    """
                    SELECT id_producto
                    FROM productos
                    WHERE codigo = %s AND activo = TRUE
                    """,
                    (codigo,)
                )

                resultado = cursor.fetchone()

                if resultado is None:
                    raise ValueError(f"Producto {codigo} no encontrado.")

                id_producto = resultado[0]
                precio = producto.precio
                subtotal = precio * cantidad

                cursor.execute(
                    """
                    INSERT INTO detalle_ventas
                    (id_venta, id_producto, cantidad, precio_unitario, subtotal)
                    VALUES (%s, %s, %s, %s, %s)
                    """,
                    (id_venta, id_producto, cantidad, precio, subtotal)
                )

                cursor.execute(
                    """
                    UPDATE inventario
                    SET stock = stock - %s
                    WHERE id_producto = %s AND stock >= %s
                    """,
                    (cantidad, id_producto, cantidad)
                )

                if cursor.rowcount != 1:
                    raise ValueError(
                        f"Stock insuficiente para {producto.nombre}."
                    )

            cursor.execute(
                """
                INSERT INTO pagos
                (id_venta, metodo_pago, monto, monto_recibido, vuelto, fecha_pago)
                VALUES (%s, %s, %s, %s, %s, NOW())
                """,
                (id_venta, metodo_pago, total, monto_pago, vuelto)
            )

            conexion.commit()

            for codigo, cantidad in self.__productos.items():
                producto = self.__inventario.buscar_producto(codigo)
                producto.reducir_stock(cantidad)

            self.__confirmada = True

            return {
                "total": total,
                "metodo_pago": metodo_pago,
                "vuelto": vuelto
            }

        except Exception as error:
            conexion.rollback()
            raise ValueError(f"No se pudo confirmar la venta: {error}")

        finally:
            cursor.close()
            conexion.close()