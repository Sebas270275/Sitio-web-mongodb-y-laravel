-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 21-11-2025 a las 19:22:56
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
-- Base de datos: `noticias_choco`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `noticias`
--

CREATE TABLE `noticias` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `contenido` text NOT NULL,
  `categoria` enum('Inundaciones','Educación','Salud','Infraestructura','Seguridad','Eventos','Transporte','Economía','Turismo','Comunicaciones','Comunidad','Cultura') NOT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `fecha_publicacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `usuario_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `noticias`
--

INSERT INTO `noticias` (`id`, `titulo`, `contenido`, `categoria`, `imagen`, `fecha_publicacion`, `usuario_id`) VALUES
(1, 'Inundaciones en Quibdó', 'Las lluvias intensas han afectado a 12 barrios. Autoridades reportan 200 familias damnificadas y habilitan albergues temporales.', 'Inundaciones', 'https://ejemplo.com/imagen1.jpg', '2025-09-15 19:34:49', 1),
(2, 'Nuevo colegio en Istmina', 'Inauguran institución educativa con capacidad para 500 estudiantes. Dotada con laboratorios modernos y conectividad a internet.', 'Educación', 'https://ejemplo.com/imagen2.jpg', '2025-09-15 19:34:49', 1),
(3, 'Campaña de vacunación', 'Minsalud inicia jornada masiva contra 15 enfermedades en 30 municipios chocoanos. Priorizan niños y adultos mayores.', 'Salud', 'https://ejemplo.com/imagen3.jpg', '2025-09-15 19:34:49', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes`
--

CREATE TABLE `reportes` (
  `id` int(11) NOT NULL,
  `nombre_completo` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `tipo_reporte` enum('noticia','emergencia','denuncia') NOT NULL,
  `mensaje` text NOT NULL,
  `estado` enum('pendiente','revisado','resuelto') DEFAULT 'pendiente',
  `fecha_reporte` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `reportes`
--

INSERT INTO `reportes` (`id`, `nombre_completo`, `email`, `tipo_reporte`, `mensaje`, `estado`, `fecha_reporte`) VALUES
(1, 'Juan Pérez', 'juan@email.com', 'noticia', 'Hay un derrumbe en la vía hacia Medellín que ha bloqueado el paso completamente.', 'pendiente', '2025-09-15 19:34:49'),
(2, 'María García', 'maria@email.com', 'emergencia', 'Falta de agua potable en el barrio San Vicente desde hace 3 días.', 'revisado', '2025-09-15 19:34:49'),
(3, 'Carlos López', 'carlos@email.com', 'denuncia', 'Acumulación de basura en el parque central que está generando problemas de salubridad.', 'resuelto', '2025-09-15 19:34:49'),
(4, 'Alex Castaño', 'alex@gmail.com', 'noticia', 'Es uniclaretiano', 'pendiente', '2025-09-15 19:39:11');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','editor','usuario') DEFAULT 'usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `email`, `password`, `rol`, `fecha_registro`) VALUES
(1, 'Administrador', 'admin@noticiaschoco.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', '2025-09-15 19:34:49'),
(2, 'Jesus Navas Palacios', 'jesus@gmail.com', '$2y$10$VCEs4/jP85bIHKW3TpTXS.ipbacTkdZ2qhs5hrY7t7jCR7a759DQ2', 'usuario', '2025-09-15 19:38:23');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `noticias`
--
ALTER TABLE `noticias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `reportes`
--
ALTER TABLE `reportes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `noticias`
--
ALTER TABLE `noticias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `reportes`
--
ALTER TABLE `reportes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `noticias`
--
ALTER TABLE `noticias`
  ADD CONSTRAINT `noticias_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
