from producto import Producto
from conexion import conectar

class Inventario:

    def __init__(self):
        self.__productos = {}
        self.cargar_productos()
        
    def cargar_productos(self):

        conexion = conectar()

        if conexion is None:
            raise ConnectionError("No se pudo conectar con MySQL.")

        cursor = conexion.cursor(dictionary=True)

        try:
            consulta = """
                SELECT
                    p.codigo,
                    p.nombre,
                    p.categoria,
                    p.precio,
                    i.stock
                FROM productos p
                INNER JOIN inventario i
                    ON p.id_producto = i.id_producto
                WHERE p.activo = TRUE
            """
            cursor.execute(consulta)

            resultados = cursor.fetchall()

            for fila in resultados:

                producto = Producto(
                    fila["codigo"],
                    fila["nombre"],
                    fila["categoria"],
                    fila["precio"],
                    fila["stock"]
                )

                self.__productos[producto.codigo] = producto

        finally:
            cursor.close()
            conexion.close()
            
    def agregar_producto(self, producto):
        codigo = producto.codigo

        if codigo in self.__productos:
            raise ValueError("Ya existe un producto con ese código.")

        conexion = conectar()

        if conexion is None:
            raise ConnectionError("No se pudo conectar con MySQL.")

        cursor = conexion.cursor()

        try:
            consulta_producto = """
                INSERT INTO productos
                (codigo, nombre, categoria, precio)
                VALUES (%s, %s, %s, %s)
            """

            valores_producto = (
                producto.codigo,
                producto.nombre,
                producto.categoria,
                producto.precio
            )

            cursor.execute(consulta_producto, valores_producto)

            id_producto = cursor.lastrowid

            consulta_inventario = """
                INSERT INTO inventario (id_producto, stock)
                VALUES (%s, %s)
            """
            cursor.execute(
                consulta_inventario,
                (id_producto, producto.stock)
            )

            conexion.commit()

            self.__productos[codigo] = producto

        except Exception as error:
            conexion.rollback()
            raise ValueError(f"No se pudo agregar el producto: {error}")

        finally:
            cursor.close()
            conexion.close()
            
    def buscar_producto(self, codigo):

        producto = self.__productos.get(codigo)

        if producto is None:
            raise ValueError("Producto no encontrado.")

        return producto

    def modificar_producto(self, codigo, nombre, categoria, precio):

        producto = self.buscar_producto(codigo)

        if nombre.strip() == "":
            raise ValueError("El nombre no puede estar vacío.")

        if precio <= 0:
            raise ValueError("El precio debe ser mayor que cero.")

        conexion = conectar()

        if conexion is None:
            raise ConnectionError("No se pudo conectar con MySQL.")

        cursor = conexion.cursor()

        try:
            consulta = """
                UPDATE productos
                SET nombre = %s,
                    categoria = %s,
                    precio = %s
                WHERE codigo = %s
            """

            valores = (nombre, categoria, precio, codigo)

            cursor.execute(consulta, valores)
            conexion.commit()

            producto.modificar(nombre, categoria, precio)

        except Exception as error:
            conexion.rollback()
            raise ValueError(f"No se pudo modificar el producto: {error}")

        finally:
            cursor.close()
            conexion.close()
        
    def modificar_stock(self, codigo, nuevo_stock):

        if nuevo_stock < 0:
            raise ValueError("El stock no puede ser negativo.")

        producto = self.buscar_producto(codigo)

        conexion = conectar()

        if conexion is None:
            raise ConnectionError("No se pudo conectar con MySQL.")

        cursor = conexion.cursor()

        try:
            consulta = """
                UPDATE inventario i
                INNER JOIN productos p
                    ON p.id_producto = i.id_producto
                SET i.stock = %s
                WHERE p.codigo = %s
            """

            cursor.execute(consulta, (nuevo_stock, codigo))

            conexion.commit()

            diferencia = nuevo_stock - producto.stock

            if diferencia > 0:
                producto.agregar_stock(diferencia)

            elif diferencia < 0:
                producto.reducir_stock(-diferencia)

        except Exception as error:
            conexion.rollback()
            raise ValueError(f"No se pudo modificar el stock: {error}")

        finally:
            cursor.close()
            conexion.close()

    def eliminar_producto(self, codigo):

        producto = self.buscar_producto(codigo)

        conexion = conectar()

        if conexion is None:
            raise ConnectionError("No se pudo conectar con MySQL.")

        cursor = conexion.cursor()

        try:
            consulta = """
                UPDATE productos
                SET activo = FALSE
                WHERE codigo = %s
            """

            cursor.execute(consulta, (codigo,))

            conexion.commit()

            del self.__productos[codigo]

            return producto

        except Exception as error:
            conexion.rollback()
            raise ValueError(f"No se pudo eliminar el producto: {error}")

        finally:
            cursor.close()
            conexion.close()

    def listar_productos(self):

        return list(self.__productos.values())

    def cantidad_productos(self):

        return len(self.__productos)
