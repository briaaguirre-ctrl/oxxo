-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 27-11-2026 a las 03:25:16
-- Versión del servidor: 10.11.19-MariaDB
-- Versión de PHP: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `oxxo`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_ventas`
--

CREATE TABLE `detalle_ventas` (
  `id_detalle` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(10) UNSIGNED NOT NULL,
  `precio_unitario` int(10) UNSIGNED NOT NULL,
  `subtotal` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_ventas`
--

INSERT INTO `detalle_ventas` (`id_detalle`, `id_venta`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(1, 1, 7, 2, 500, 1000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inventario`
--

CREATE TABLE `inventario` (
  `id_inventario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inventario`
--

INSERT INTO `inventario` (`id_inventario`, `id_producto`, `stock`) VALUES
(1, 1, 20),
(2, 2, 20),
(3, 3, 20),
(4, 4, 20),
(5, 5, 20),
(6, 6, 20),
(7, 7, 18),
(8, 8, 20),
(9, 9, 20),
(10, 10, 20),
(11, 11, 20),
(12, 12, 20),
(13, 13, 20),
(14, 14, 20),
(15, 15, 20),
(16, 16, 20),
(17, 17, 20),
(18, 18, 20),
(19, 19, 20),
(20, 20, 20),
(32, 21, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id_pago` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `metodo_pago` enum('Efectivo','Debito','Credito') NOT NULL,
  `monto` int(10) UNSIGNED NOT NULL,
  `monto_recibido` int(10) UNSIGNED DEFAULT NULL,
  `vuelto` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `fecha_pago` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`id_pago`, `id_venta`, `metodo_pago`, `monto`, `monto_recibido`, `vuelto`, `fecha_pago`) VALUES
(1, 1, 'Efectivo', 1000, 2000, 1000, '2026-11-26 23:17:09');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio` int(10) UNSIGNED NOT NULL,
  `activo` tinyint(1) DEFAULT 1,
  `fecha_creacion` datetime DEFAULT current_timestamp(),
  `categoria` varchar(50) NOT NULL DEFAULT 'Otros',
  `codigo` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `descripcion`, `precio`, `activo`, `fecha_creacion`, `categoria`, `codigo`) VALUES
(1, 'Coca-Cola', 'Bebida gaseosa 350 ml', 1000, 1, '2026-11-23 23:52:57', 'Bebidas', 'OX1'),
(2, 'Pepsi', 'Bebida gaseosa 350 ml', 900, 1, '2026-11-23 23:52:57', 'Bebidas', 'OX2'),
(3, 'Sprite', 'Bebida gaseosa 350 ml', 900, 1, '2026-11-23 23:52:57', 'Bebidas', 'OX3'),
(4, 'Agua mineral', 'Agua sin gas 500 ml', 700, 1, '2026-11-23 23:52:57', 'Bebidas', 'OX4'),
(5, 'Jugo Watts', 'Jugo de fruta 300 ml', 800, 1, '2026-11-23 23:52:57', 'Bebidas', 'OX5'),
(6, 'Monster', 'Bebida energética 473 ml', 1800, 1, '2026-11-23 23:52:57', 'Bebidas', 'OX6'),
(7, 'Super 8', 'Chocolate wafer', 500, 1, '2026-11-23 23:52:57', 'Chocolates', 'OX7'),
(8, 'Sahne-Nuss', 'Chocolate con almendras', 1800, 1, '2026-11-23 23:52:57', 'Chocolates', 'OX8'),
(9, 'Mantecol', 'Barra de chocolate', 1200, 1, '2026-11-23 23:52:57', 'Chocolates', 'OX9'),
(10, 'Galletas Oreo', 'Galletas de chocolate', 1200, 1, '2026-11-23 23:52:57', 'Galletas', 'OX10'),
(11, 'Costa Triton', 'Galletas rellenas', 900, 1, '2026-11-23 23:52:57', 'Galletas', 'OX11'),
(12, 'Galletas Kuky', 'Galletas con chips de chocolate', 700, 1, '2026-11-23 23:52:57', 'Galletas', 'OX12'),
(13, 'Papas Lays', 'Papas fritas clásicas', 1500, 1, '2026-11-23 23:52:57', 'Snacks', 'OX13'),
(14, 'Doritos', 'Snack de maíz sabor queso', 1600, 1, '2026-11-23 23:52:57', 'Snacks', 'OX14'),
(15, 'Cheetos', 'Snack de maíz sabor queso', 1300, 1, '2026-11-23 23:52:57', 'Snacks', 'OX15'),
(16, 'Leche Soprole', 'Leche entera 1 litro', 1300, 1, '2026-11-23 23:52:57', 'Lácteos', 'OX16'),
(17, 'Yogurt Colun', 'Yogurt individual', 600, 1, '2026-11-23 23:52:57', 'Lácteos', 'OX17'),
(18, 'M&M', 'Confites de chocolate', 1500, 1, '2026-11-23 23:52:57', 'Confites', 'OX18'),
(19, 'Frugelé', 'Caramelos surtidos', 500, 1, '2026-11-23 23:52:57', 'Confites', 'OX19'),
(20, 'Fideos Carozzi', 'Paquete de fideos 400 g', 1200, 1, '2026-11-23 23:52:57', 'Abarrotes', 'OX20'),
(21, 'Producto de prueba modificado', NULL, 1500, 0, '2026-11-24 09:03:06', 'Otros', 'PRUEBA01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL,
  `fecha_venta` datetime DEFAULT current_timestamp(),
  `total` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id_venta`, `fecha_venta`, `total`) VALUES
(1, '2026-11-26 23:17:09', 1000);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_venta` (`id_venta`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD PRIMARY KEY (`id_inventario`),
  ADD UNIQUE KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id_pago`),
  ADD UNIQUE KEY `id_venta` (`id_venta`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id_venta`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `inventario`
--
ALTER TABLE `inventario`
  MODIFY `id_inventario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD CONSTRAINT `detalle_ventas_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`),
  ADD CONSTRAINT `detalle_ventas_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `inventario`
--
ALTER TABLE `inventario`
  ADD CONSTRAINT `inventario_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
