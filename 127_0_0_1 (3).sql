-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 14-12-2026 a las 20:17:56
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
-- Base de datos: `code_breaker`
--
DROP DATABASE IF EXISTS `code_breaker`;
CREATE DATABASE IF NOT EXISTS `code_breaker` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `code_breaker`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `configuraciones_codigo`
--

DROP TABLE IF EXISTS `configuraciones_codigo`;
CREATE TABLE `configuraciones_codigo` (
  `id_configuracion` int(11) NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `longitud` tinyint(4) NOT NULL,
  `colores_disponibles` tinyint(4) NOT NULL,
  `permitir_repeticiones` tinyint(1) NOT NULL DEFAULT 0,
  `max_intentos` tinyint(4) NOT NULL DEFAULT 0
) ;

--
-- Volcado de datos para la tabla `configuraciones_codigo`
--

INSERT INTO `configuraciones_codigo` (`id_configuracion`, `nombre`, `longitud`, `colores_disponibles`, `permitir_repeticiones`, `max_intentos`) VALUES
(1, 'Facil', 4, 6, 0, 12),
(2, 'Media', 4, 8, 1, 10),
(3, 'Dificil', 5, 8, 1, 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estadisticas_partida`
--

DROP TABLE IF EXISTS `estadisticas_partida`;
CREATE TABLE `estadisticas_partida` (
  `id_partida` int(11) NOT NULL,
  `intentos_totales` tinyint(4) NOT NULL,
  `tiempo_total_seg` int(11) NOT NULL,
  `eficiencia` decimal(5,2) NOT NULL DEFAULT 0.00
) ;

--
-- Volcado de datos para la tabla `estadisticas_partida`
--

INSERT INTO `estadisticas_partida` (`id_partida`, `intentos_totales`, `tiempo_total_seg`, `eficiencia`) VALUES
(1, 7, 87, 14.29),
(2, 12, 10, 0.00),
(3, 10, 15, 0.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `intentos`
--

DROP TABLE IF EXISTS `intentos`;
CREATE TABLE `intentos` (
  `id_intento` int(11) NOT NULL,
  `id_partida` int(11) NOT NULL,
  `intento_num` tinyint(4) NOT NULL,
  `combinacion_intentada` varchar(60) NOT NULL,
  `aciertos_posicion` tinyint(4) NOT NULL DEFAULT 0,
  `aciertos_color` tinyint(4) NOT NULL DEFAULT 0,
  `fecha_hora` datetime NOT NULL
) ;

--
-- Volcado de datos para la tabla `intentos`
--

INSERT INTO `intentos` (`id_intento`, `id_partida`, `intento_num`, `combinacion_intentada`, `aciertos_posicion`, `aciertos_color`, `fecha_hora`) VALUES
(1, 1, 1, 'rojo,verde,azul,amarillo', 2, 2, '2026-12-14 06:42:45'),
(2, 1, 2, 'amarillo,azul,rojo,verde', 1, 3, '2026-12-14 06:42:47'),
(3, 1, 3, 'rojo,verde,morado,naranja', 1, 1, '2026-12-14 06:42:59'),
(4, 1, 4, 'verde,rojo,morado,naranja', 0, 2, '2026-12-14 06:43:11'),
(5, 1, 5, 'rojo,azul,verde,amarillo', 1, 3, '2026-12-14 06:43:42'),
(6, 1, 6, 'rojo,amarillo,azul,verde', 0, 4, '2026-12-14 06:43:52'),
(7, 1, 7, 'azul,verde,rojo,amarillo', 4, 0, '2026-12-14 06:44:11'),
(8, 2, 1, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:47'),
(9, 2, 2, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:47'),
(10, 2, 3, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:48'),
(11, 2, 4, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:49'),
(12, 2, 5, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:49'),
(13, 2, 6, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:50'),
(14, 2, 7, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:51'),
(15, 2, 8, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:51'),
(16, 2, 9, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:52'),
(17, 2, 10, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 06:51:53'),
(18, 2, 11, 'amarillo,azul,verde,rojo', 0, 2, '2026-12-14 06:51:55'),
(19, 2, 12, 'verde,rojo,azul,amarillo', 1, 1, '2026-12-14 06:51:56'),
(20, 3, 1, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 14:32:16'),
(21, 3, 2, 'amarillo,azul,verde,rojo', 0, 2, '2026-12-14 14:32:21'),
(22, 3, 3, 'rojo,verde,azul,azul', 0, 1, '2026-12-14 14:32:23'),
(23, 3, 4, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 14:32:24'),
(24, 3, 5, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 14:32:24'),
(25, 3, 6, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 14:32:25'),
(26, 3, 7, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 14:32:25'),
(27, 3, 8, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 14:32:26'),
(28, 3, 9, 'rojo,verde,azul,amarillo', 0, 2, '2026-12-14 14:32:26'),
(29, 3, 10, 'rojo,azul,amarillo,verde', 2, 0, '2026-12-14 14:32:29');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jugadores`
--

DROP TABLE IF EXISTS `jugadores`;
CREATE TABLE `jugadores` (
  `id_jugador` int(11) NOT NULL,
  `nombre_usuario` varchar(30) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `jugadores`
--

INSERT INTO `jugadores` (`id_jugador`, `nombre_usuario`, `correo`, `fecha_registro`) VALUES
(1, 'amjoa', 'amjoa@codebreaker.local', '2026-12-14 06:44:11');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `partidas`
--

DROP TABLE IF EXISTS `partidas`;
CREATE TABLE `partidas` (
  `id_partida` int(11) NOT NULL,
  `id_jugador` int(11) NOT NULL,
  `id_configuracion` int(11) NOT NULL,
  `fecha_inicio` datetime NOT NULL,
  `fecha_fin` datetime DEFAULT NULL,
  `dificultad` enum('facil','media','dificil') NOT NULL,
  `codigo_secreto` varchar(60) NOT NULL,
  `resultado` enum('ganada','perdida','abandonada') NOT NULL
) ;

--
-- Volcado de datos para la tabla `partidas`
--

INSERT INTO `partidas` (`id_partida`, `id_jugador`, `id_configuracion`, `fecha_inicio`, `fecha_fin`, `dificultad`, `codigo_secreto`, `resultado`) VALUES
(1, 1, 1, '2026-12-14 06:42:43', '2026-12-14 06:44:11', 'facil', 'azul,verde,rojo,amarillo', 'ganada'),
(2, 1, 1, '2026-12-14 06:51:45', '2026-12-14 06:51:56', 'facil', 'verde,morado,rojo,naranja', 'perdida'),
(3, 1, 2, '2026-12-14 14:32:14', '2026-12-14 14:32:29', 'media', 'celeste,naranja,amarillo,verde', 'perdida');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ranking`
--

DROP TABLE IF EXISTS `ranking`;
CREATE TABLE `ranking` (
  `id_ranking` int(11) NOT NULL,
  `id_partida` int(11) NOT NULL,
  `puntaje` int(11) NOT NULL,
  `intentos_mejor` tinyint(4) NOT NULL
) ;

--
-- Volcado de datos para la tabla `ranking`
--

INSERT INTO `ranking` (`id_ranking`, `id_partida`, `puntaje`, `intentos_mejor`) VALUES
(1, 1, 700, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registro_logros`
--

DROP TABLE IF EXISTS `registro_logros`;
CREATE TABLE `registro_logros` (
  `id_logro` int(11) NOT NULL,
  `id_partida` int(11) NOT NULL,
  `tipo_logro` varchar(40) NOT NULL,
  `fecha_hora` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `registro_logros`
--

INSERT INTO `registro_logros` (`id_logro`, `id_partida`, `tipo_logro`, `fecha_hora`) VALUES
(1, 1, 'SIN_AYUDA', '2026-12-14 06:44:11'),
(2, 1, 'VELOZ', '2026-12-14 06:44:11');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reglas_puntaje`
--

DROP TABLE IF EXISTS `reglas_puntaje`;
CREATE TABLE `reglas_puntaje` (
  `id_regla` int(11) NOT NULL,
  `tipo_regla` varchar(30) NOT NULL,
  `valor_puntos` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reglas_puntaje`
--

INSERT INTO `reglas_puntaje` (`id_regla`, `tipo_regla`, `valor_puntos`) VALUES
(1, 'acierto_posicion', 10),
(2, 'acierto_color', 5),
(3, 'victoria', 100),
(4, 'intento_extra', -5);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `configuraciones_codigo`
--
ALTER TABLE `configuraciones_codigo`
  ADD PRIMARY KEY (`id_configuracion`),
  ADD UNIQUE KEY `uq_configuraciones_nombre` (`nombre`);

--
-- Indices de la tabla `estadisticas_partida`
--
ALTER TABLE `estadisticas_partida`
  ADD PRIMARY KEY (`id_partida`);

--
-- Indices de la tabla `intentos`
--
ALTER TABLE `intentos`
  ADD PRIMARY KEY (`id_intento`),
  ADD UNIQUE KEY `uq_intentos_partida_num` (`id_partida`,`intento_num`);

--
-- Indices de la tabla `jugadores`
--
ALTER TABLE `jugadores`
  ADD PRIMARY KEY (`id_jugador`),
  ADD UNIQUE KEY `uq_jugadores_nombre_usuario` (`nombre_usuario`),
  ADD UNIQUE KEY `uq_jugadores_correo` (`correo`);

--
-- Indices de la tabla `partidas`
--
ALTER TABLE `partidas`
  ADD PRIMARY KEY (`id_partida`),
  ADD KEY `fk_partidas_jugador` (`id_jugador`),
  ADD KEY `fk_partidas_configuracion` (`id_configuracion`);

--
-- Indices de la tabla `ranking`
--
ALTER TABLE `ranking`
  ADD PRIMARY KEY (`id_ranking`),
  ADD UNIQUE KEY `uq_ranking_partida` (`id_partida`);

--
-- Indices de la tabla `registro_logros`
--
ALTER TABLE `registro_logros`
  ADD PRIMARY KEY (`id_logro`),
  ADD KEY `fk_logros_partida` (`id_partida`);

--
-- Indices de la tabla `reglas_puntaje`
--
ALTER TABLE `reglas_puntaje`
  ADD PRIMARY KEY (`id_regla`),
  ADD UNIQUE KEY `uq_reglas_puntaje_tipo` (`tipo_regla`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `configuraciones_codigo`
--
ALTER TABLE `configuraciones_codigo`
  MODIFY `id_configuracion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `intentos`
--
ALTER TABLE `intentos`
  MODIFY `id_intento` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `jugadores`
--
ALTER TABLE `jugadores`
  MODIFY `id_jugador` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `partidas`
--
ALTER TABLE `partidas`
  MODIFY `id_partida` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ranking`
--
ALTER TABLE `ranking`
  MODIFY `id_ranking` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `registro_logros`
--
ALTER TABLE `registro_logros`
  MODIFY `id_logro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `reglas_puntaje`
--
ALTER TABLE `reglas_puntaje`
  MODIFY `id_regla` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `estadisticas_partida`
--
ALTER TABLE `estadisticas_partida`
  ADD CONSTRAINT `fk_estadisticas_partida` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `intentos`
--
ALTER TABLE `intentos`
  ADD CONSTRAINT `fk_intentos_partida` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `partidas`
--
ALTER TABLE `partidas`
  ADD CONSTRAINT `fk_partidas_configuracion` FOREIGN KEY (`id_configuracion`) REFERENCES `configuraciones_codigo` (`id_configuracion`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_partidas_jugador` FOREIGN KEY (`id_jugador`) REFERENCES `jugadores` (`id_jugador`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `ranking`
--
ALTER TABLE `ranking`
  ADD CONSTRAINT `fk_ranking_partida` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `registro_logros`
--
ALTER TABLE `registro_logros`
  ADD CONSTRAINT `fk_logros_partida` FOREIGN KEY (`id_partida`) REFERENCES `partidas` (`id_partida`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
