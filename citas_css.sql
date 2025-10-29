-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-10-2025 a las 18:44:00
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
-- Base de datos: `citas_css`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `citas`
--

CREATE TABLE `citas` (
  `id` int(11) NOT NULL,
  `paciente_id` int(11) DEFAULT NULL,
  `especialista_id` int(11) DEFAULT NULL,
  `fecha_hora` datetime NOT NULL,
  `motivo` text DEFAULT NULL,
  `estado` enum('programada','cancelada') DEFAULT 'programada',
  `institucion` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `citas`
--

INSERT INTO `citas` (`id`, `paciente_id`, `especialista_id`, `fecha_hora`, `motivo`, `estado`, `institucion`) VALUES
(1, 4, 4, '2025-10-27 08:00:00', 'Mi hijo esta con resfriado.', 'programada', 'CSS'),
(10, 4, 6, '2025-10-27 10:30:00', 'hshs', 'cancelada', 'MINSA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `disponibilidad`
--

CREATE TABLE `disponibilidad` (
  `id` int(11) NOT NULL,
  `especialista_id` int(11) DEFAULT NULL,
  `fecha_hora_inicio` datetime NOT NULL,
  `fecha_hora_fin` datetime NOT NULL,
  `institucion` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `disponibilidad`
--

INSERT INTO `disponibilidad` (`id`, `especialista_id`, `fecha_hora_inicio`, `fecha_hora_fin`, `institucion`) VALUES
(1, 1, '2025-10-27 08:00:00', '2025-10-27 10:00:00', 'CSS'),
(2, 2, '2025-10-27 10:00:00', '2025-10-27 12:00:00', 'CSS'),
(3, 1, '2025-10-28 14:00:00', '2025-10-28 16:00:00', 'CSS'),
(4, 3, '2025-10-29 09:00:00', '2025-10-29 13:00:00', 'Instituto Oncológico'),
(5, 1, '2025-10-28 08:00:00', '2025-10-28 12:00:00', 'MINSA'),
(6, 1, '2025-10-27 08:00:00', '2025-10-27 12:00:00', 'MINSA'),
(8, 2, '2025-11-02 08:00:00', '2025-11-02 12:00:00', 'MINSA'),
(9, 5, '2025-10-27 08:00:00', '2025-10-27 16:00:00', 'Instituto Oncológico'),
(10, 5, '2025-10-28 08:00:00', '2025-10-28 12:00:00', 'Instituto Oncológico'),
(11, 5, '2025-11-10 08:00:00', '2025-11-10 12:00:00', 'Instituto Oncológico'),
(12, 4, '2025-10-27 08:00:00', '2025-10-27 12:00:00', 'CSS'),
(13, 6, '2025-10-27 08:00:00', '2025-10-27 16:00:00', 'MINSA'),
(14, 1, '2025-10-30 08:00:00', '2025-10-30 12:00:00', 'Instituto Oncológico'),
(15, 5, '2025-10-31 08:00:00', '2025-10-31 12:00:00', 'CSS');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `especialistas`
--

CREATE TABLE `especialistas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `especialidad` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `especialistas`
--

INSERT INTO `especialistas` (`id`, `nombre`, `especialidad`) VALUES
(1, 'Dr. Carlos Gómez', 'Cardiología'),
(2, 'Dra. Ana Pérez', 'Medicina General'),
(3, 'Dr. Juan Batista', 'Oncología'),
(4, 'Dr. Blas Batista', 'Pediatra'),
(5, 'Dra. Darian Fernandez', 'Cirujana'),
(6, 'Dra. Leilani Gil', 'Geriatra'),
(7, 'Dr. Joel Bonilla', 'Odontologo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificaciones`
--

CREATE TABLE `notificaciones` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `mensaje` text NOT NULL,
  `enlace_reagendar` varchar(255) DEFAULT NULL,
  `leida` tinyint(1) DEFAULT 0,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registrosactividad`
--

CREATE TABLE `registrosactividad` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `accion` varchar(255) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `registrosactividad`
--

INSERT INTO `registrosactividad` (`id`, `usuario_id`, `accion`, `timestamp`) VALUES
(1, 1, 'Actualizó especialista ID: 3', '2025-10-26 22:58:38'),
(2, 1, 'Asignó disponibilidad a ID 1', '2025-10-26 23:04:05'),
(3, 1, 'Asignó disponibilidad a ID 1', '2025-10-26 23:04:36'),
(4, 1, 'Asignó disponibilidad a ID 3', '2025-10-26 23:05:08'),
(5, 1, 'Eliminó disponibilidad ID: 7', '2025-10-26 23:05:12'),
(6, 1, 'Asignó disponibilidad a ID 2', '2025-10-26 23:07:36'),
(7, 1, 'Actualizó especialista ID: 2', '2025-10-26 23:08:49'),
(8, 1, 'Creó especialista: Dr. Blas Batista', '2025-10-26 23:09:40'),
(9, 1, 'Creó especialista: Dra. Darian Fernandez', '2025-10-26 23:10:30'),
(10, 1, 'Asignó disponibilidad a ID 5', '2025-10-26 23:11:09'),
(11, 1, 'Asignó disponibilidad a ID 5', '2025-10-26 23:11:19'),
(12, 1, 'Asignó disponibilidad a ID 5', '2025-10-26 23:11:25'),
(13, 1, 'Creó especialista: Dra. Leilani Gil', '2025-10-26 23:21:31'),
(14, 1, 'Asignó disponibilidad a ID 4', '2025-10-26 23:27:13'),
(15, 1, 'Asignó disponibilidad a ID 6', '2025-10-26 23:27:33'),
(16, 4, 'Agendó cita para 2025-10-27 08:00:00', '2025-10-26 23:42:35'),
(17, 4, 'Agendó cita para 2025-10-27 15:00:00', '2025-10-27 14:35:44'),
(18, 4, 'Agendó cita para 2025-10-27 10:30:00', '2025-10-27 14:47:15'),
(19, 1, 'Asignó disponibilidad a ID 1', '2025-10-27 16:31:44'),
(20, 1, 'Asignó disponibilidad a ID 5', '2025-10-27 16:42:13'),
(21, 1, 'Creó especialista: Dr. Joel Bonilla', '2025-10-27 16:52:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `cedula` varchar(15) DEFAULT NULL,
  `correo` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` enum('paciente','admin') NOT NULL DEFAULT 'paciente',
  `institucion_preferida` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `cedula`, `correo`, `telefono`, `password_hash`, `rol`, `institucion_preferida`) VALUES
(1, 'Dario Fernandez', NULL, 'admin@css.pa', NULL, '$2y$10$fswWBYnNjN2WgZLKiHQg7.dYkTgm4lC5oIzqS0PolXOUT0GbK0Wzm', 'admin', 'CSS'),
(3, 'Leilani Gil', NULL, 'leilani@gmail.com', '65877898', '$2y$10$mM.iAQcK5MqhHIAOcRWBg.d3DY4YzYjfAedCJw99Oy0betmWNmG3u', 'paciente', 'Instituto Oncológico'),
(4, 'blas', NULL, 'blas@gmail.com', '4542812318', '$2y$10$EPDxpN07qFd7Gs6zL7RB3O0pC04xzFdoho0vPcfJLmY5S1ZttCcNa', 'paciente', 'MINSA'),
(5, 'iker ortiz', '8-106-2152', 'iker@gmail.com', '', '$2y$10$ocOFcRXRTMF2a0Q6P7Bwk.hmvvThYfg6pSU9Cey3frvAW6zEY2lmW', 'paciente', 'Instituto Oncológico');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `citas`
--
ALTER TABLE `citas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `paciente_id` (`paciente_id`,`fecha_hora`),
  ADD UNIQUE KEY `UC_Especialista_Hora` (`especialista_id`,`fecha_hora`);

--
-- Indices de la tabla `disponibilidad`
--
ALTER TABLE `disponibilidad`
  ADD PRIMARY KEY (`id`),
  ADD KEY `especialista_id` (`especialista_id`);

--
-- Indices de la tabla `especialistas`
--
ALTER TABLE `especialistas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `registrosactividad`
--
ALTER TABLE `registrosactividad`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD UNIQUE KEY `cedula` (`cedula`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `citas`
--
ALTER TABLE `citas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `disponibilidad`
--
ALTER TABLE `disponibilidad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `especialistas`
--
ALTER TABLE `especialistas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `registrosactividad`
--
ALTER TABLE `registrosactividad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `citas`
--
ALTER TABLE `citas`
  ADD CONSTRAINT `citas_ibfk_1` FOREIGN KEY (`paciente_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `citas_ibfk_2` FOREIGN KEY (`especialista_id`) REFERENCES `especialistas` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `disponibilidad`
--
ALTER TABLE `disponibilidad`
  ADD CONSTRAINT `disponibilidad_ibfk_1` FOREIGN KEY (`especialista_id`) REFERENCES `especialistas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `notificaciones`
--
ALTER TABLE `notificaciones`
  ADD CONSTRAINT `notificaciones_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `registrosactividad`
--
ALTER TABLE `registrosactividad`
  ADD CONSTRAINT `registrosactividad_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
