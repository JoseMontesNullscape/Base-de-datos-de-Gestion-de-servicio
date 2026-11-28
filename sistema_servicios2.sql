-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 28-11-2026 a las 23:52:34
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistema_servicios2`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuenta`
--

CREATE TABLE `cuenta` (
  `id` int(11) NOT NULL,
  `user` varchar(32) NOT NULL,
  `password` varchar(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cuenta`
--

INSERT INTO `cuenta` (`id`, `user`, `password`) VALUES
(1, 'John Grace', '123123'),
(2, 'Mart Apocalypse', '321321');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuotas`
--

CREATE TABLE `cuotas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(32) NOT NULL,
  `apepat` varchar(32) NOT NULL,
  `hora` varchar(15) NOT NULL,
  `localidad` varchar(32) NOT NULL,
  `tipoDisp` varchar(32) NOT NULL,
  `modelo` varchar(32) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `fecha` varchar(15) NOT NULL,
  `telefono` int(15) NOT NULL,
  `prioridad` varchar(32) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cuotas`
--

INSERT INTO `cuotas` (`id`, `nombre`, `apepat`, `hora`, `localidad`, `tipoDisp`, `modelo`, `precio`, `fecha`, `telefono`, `prioridad`) VALUES
(1, 'Mart', 'Perez', '12:43 AM', 'Aqui, Perusalem', 'Lenovo', 'ThinkerMArt', 345.12, '28/11/2026', 33333, 'Selecciona la prioridad'),
(2, 'Mart', 'Juan', '12:43 AM', 'Aqui, Perusalem', 'Lenovo', 'ThinkerMArt', 345.12, '28/11/2026', 33333, 'Alta'),
(3, 'Mart4', 'Perez', '12:43 AM', 'Aqui, peru2', 'PC', 'ThinkerPad TP-440', 1200.54, '28/11/2026', 33331, 'Selecciona la prioridad'),
(4, 'Mart4', 'Perez', '12:43 AM', 'Aqui, peru2', 'Selecciona el tipo', 'PCnauta', 354.00, '28/11/2026', 32, 'Alta'),
(5, 'Mart4', 'Perez-32', '12:43 AM', 'Aqui, peru2', 'Selecciona el tipo', 'PCnauta', 354.00, '28/11/2026', 32, 'Alta'),
(6, 'Mart4', 'Perez-32', '12:43 AM', 'Aqui, peru2', 'Selecciona el tipo', 'PCnauta', 354.00, '28/11/2026', 0, 'Alta');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cuenta`
--
ALTER TABLE `cuenta`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `cuotas`
--
ALTER TABLE `cuotas`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cuenta`
--
ALTER TABLE `cuenta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `cuotas`
--
ALTER TABLE `cuotas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
