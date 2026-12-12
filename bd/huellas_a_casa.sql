-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 12-12-2026 a las 20:30:43
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `huellas_a_casa`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `donaciones`
--

CREATE TABLE `donaciones` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `monto` int(11) NOT NULL,
  `estado` enum('Recibido','No recibido') NOT NULL,
  `mensaje` text NOT NULL,
  `ruta_comp` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `donaciones`
--

INSERT INTO `donaciones` (`id`, `usuario_id`, `monto`, `estado`, `mensaje`, `ruta_comp`) VALUES
(1, 6, 10000, 'No recibido', 'Sigan ayudando', 'ed4fe20a1edb44e2908235640315cd9c.pdf'),
(2, 4, 12000, 'No recibido', '', '5094ae9cd51e41b1a5db81ad16247ba0.pdf'),
(3, 7, 50000, 'No recibido', 'Para que sigan creciendo', 'c902d8db482a42ccbe7eff323b869637.pdf'),
(4, 7, 5000, 'No recibido', '', '6cd9071975ed48658fd66ef44ff7cbcc.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `formularios`
--

CREATE TABLE `formularios` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `grupo_familiar` varchar(32) NOT NULL,
  `alergias` varchar(32) NOT NULL,
  `otras_mascotas` varchar(32) NOT NULL,
  `cuidador_ausencia` varchar(32) NOT NULL,
  `tiempo_solo` varchar(32) NOT NULL,
  `ubicacion` enum('PH','Departamento','Casa') NOT NULL,
  `estado` enum('Aceptado','Rechazado','En proceso') NOT NULL,
  `mascota_id` int(11) NOT NULL,
  `fecha_enviado` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `formularios`
--

INSERT INTO `formularios` (`id`, `usuario_id`, `grupo_familiar`, `alergias`, `otras_mascotas`, `cuidador_ausencia`, `tiempo_solo`, `ubicacion`, `estado`, `mascota_id`, `fecha_enviado`) VALUES
(1, 2, 'Vivo con mi esposa y dos hijos', 'Ninguna', 'Si, un perro de 5 años', 'Mi esposa trabaja desde casa', '2 horas por dia', 'Casa', 'En proceso', 1, '2026-12-12 16:21:11'),
(2, 2, 'Vivo sola con mi pareja', 'Ninguna', 'Si, un perro de 5 años', 'Mi esposa trabaja desde casa', '2 horas por dia', 'Casa', 'En proceso', 7, '2026-12-12 16:21:38'),
(3, 3, 'Vivo sola con mi pareja', 'Si, al polvo', 'No tengo otras mascotas', 'Mi pareja puede cuidarlo', '6 horas, cuando trabajo', 'Departamento', 'En proceso', 1, '2026-12-12 16:22:04'),
(4, 4, 'Vivo con mis padres y mi tio', 'Ninguna', 'Si, dos gatos de 3 años', 'Mis padres pueden cuidarlo', '4 horas por la mañana', 'Casa', 'En proceso', 4, '2026-12-12 16:22:45'),
(5, 5, 'Vivo con mi hija de 10 años', 'Mi hija es alergica al polen', 'No', 'Mi madre vive a pocas cuadras', '5 horas cuando trabajo', 'PH', 'En proceso', 6, '2026-12-12 16:23:25'),
(6, 5, 'Vivo con mi hija de 10 años', 'Mi hija es alergica al polen', 'No', 'Mi madre vive a pocas cuadras', '5 horas cuando trabajo', 'PH', 'En proceso', 5, '2026-12-12 16:24:24'),
(7, 6, 'Vivo sola', 'Ninguna', 'Si, un conejo', 'Una amiga puede cuidarlo', '8 horas durante la semana', 'PH', 'En proceso', 3, '2026-12-12 16:24:59'),
(8, 6, 'Vivo sola', 'Ninguna', 'Si, un conejo', 'Una amiga puede cuidarlo', '8 horas durante la semana', 'PH', 'En proceso', 10, '2026-12-12 16:25:19');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mascotas`
--

CREATE TABLE `mascotas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(16) NOT NULL,
  `edad` int(8) NOT NULL,
  `peso` float NOT NULL,
  `personalidad` varchar(32) NOT NULL,
  `descripcion` varchar(32) NOT NULL,
  `castrado` tinyint(1) NOT NULL,
  `tipo` enum('Perro','Gato') NOT NULL,
  `genero` enum('Macho','Hembra') NOT NULL,
  `ruta_img` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mascotas`
--

INSERT INTO `mascotas` (`id`, `nombre`, `edad`, `peso`, `personalidad`, `descripcion`, `castrado`, `tipo`, `genero`, `ruta_img`) VALUES
(1, 'Rocky', 6, 22.5, 'Activo y protector', 'Negro con pecho blanco y patas m', 1, 'Perro', 'Macho', '806a1598d1ad42038f5c1b3e264eb96c.jpg'),
(2, 'Mora', 2, 8.4, 'Tranquila y cariñosa', 'Negra con manchas blancas\r\n', 0, 'Gato', 'Hembra', '98756db7c87e4486a3c0142739f5925d.jpg'),
(3, 'Toby', 3, 14.5, 'Jugueton y sociable', 'Pelaje gris con ojos negros y ve', 1, 'Gato', 'Macho', 'd5a82b565ae14367ba8f656ef389bd6c.jpg'),
(4, 'Milo', 2, 4.5, 'Curioso y travieso', 'Pelo negro con marron ', 0, 'Perro', 'Macho', 'abcde6abea62453881ab8a2d0b2f9f81.jpg'),
(5, 'Cleo', 4, 3.8, 'Independiente y afectuosa', 'Blanca con manchas grises en el ', 0, 'Perro', 'Hembra', '5f61749c7e6e48bab3ec5a7c8793816d.jpg'),
(6, 'Duke', 7, 15.4, 'Leal y compañero', 'Marron oscuro con hocico chocola', 1, 'Perro', 'Hembra', 'be724a56ee744c35897bbc8736b8db03.jpg'),
(7, 'Pipa', 1, 2.9, 'Energica y juguetona', 'Tricolor con manchas negras y na', 0, 'Perro', 'Hembra', '9d7099aead454ca0b0dd029e4d200a25.jpg'),
(8, 'Bruno', 5, 0.5, 'Amigable y obediente', 'Blanco con manchas marrones en l', 0, 'Perro', 'Hembra', '40e0b3d5052c4bb8a7553686e14c0f76.jpg'),
(9, 'Miau', 2, 5.1, 'Muy inquieto y lleno de energia', 'Negro con manchas blancas ', 0, 'Gato', 'Hembra', 'c2974eb65f0742e7bf9c91c6bcdd75af.jpg'),
(10, 'Fiufiu', 13, 20.2, 'Muy amable con los bebes', 'Dorado, con manchas blancas ', 1, 'Perro', 'Macho', '3ce6d4894c19432cbc8150158dd3c747.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(16) NOT NULL,
  `apellido` varchar(16) NOT NULL,
  `correo` varchar(64) NOT NULL,
  `contrasena` varchar(16) NOT NULL,
  `telefono` varchar(12) NOT NULL,
  `dni` int(8) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `ruta_img` varchar(64) NOT NULL,
  `tipo` enum('Admin','Usuario') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `apellido`, `correo`, `contrasena`, `telefono`, `dni`, `fecha_nacimiento`, `ruta_img`, `tipo`) VALUES
(1, 'German', 'Gomez', 'gergomez1@gmail.com', 'G3rM@nGomez', '11-2342-1234', 18234621, '2000-11-08', '', 'Admin'),
(2, 'Maria', 'Laura', 'marianalaura@gmail.com', 'M@r1lauR0', '11-2318-0231', 83273162, '2002-10-01', '', 'Usuario'),
(3, 'Lautaro', 'Britez', 'lautabri@gmail.com', 'L@uatRB1as', '11-3924-1298', 22842731, '2001-12-03', '', 'Usuario'),
(4, 'Maria', 'Saenz', 'mrzaens@gmail.com', 'm@R1aS3Az', '11-5823-1650', 11394574, '2003-11-25', '', 'Usuario'),
(5, 'Emiliano', 'Vargas', 'emiliano.vargas@gmail.com', 'EmiR@a6G', '11-3145-8296', 39124567, '1994-06-18', '', 'Usuario'),
(6, 'Abril', 'Navarro', 'abril.navarro@hotmail.com', 'ABR1kl2A@c\\', '11-6284-1937', 42876135, '2000-02-11', '', 'Usuario'),
(7, 'Ramiro', 'Medina', 'ramiro.medina@yahoo.com', 'AR@S82asO', '11-7953-4628', 35412879, '1988-09-27', '', 'Usuario');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `donaciones`
--
ALTER TABLE `donaciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ruta_comp` (`ruta_comp`),
  ADD KEY `fk__usuario_id__usuarios` (`usuario_id`);

--
-- Indices de la tabla `formularios`
--
ALTER TABLE `formularios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk__form_usuario_id__usuarios` (`usuario_id`),
  ADD KEY `fk__mascota_id__mascotas` (`mascota_id`);

--
-- Indices de la tabla `mascotas`
--
ALTER TABLE `mascotas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ruta_img` (`ruta_img`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `un__correo__usuarios` (`correo`),
  ADD UNIQUE KEY `un__telefono__usuarios` (`telefono`),
  ADD UNIQUE KEY `un__dni__usuarios` (`dni`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `donaciones`
--
ALTER TABLE `donaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `formularios`
--
ALTER TABLE `formularios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `mascotas`
--
ALTER TABLE `mascotas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `donaciones`
--
ALTER TABLE `donaciones`
  ADD CONSTRAINT `fk__usuario_id__usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Filtros para la tabla `formularios`
--
ALTER TABLE `formularios`
  ADD CONSTRAINT `fk__form_usuario_id__usuarios` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `fk__mascota_id__mascotas` FOREIGN KEY (`mascota_id`) REFERENCES `mascotas` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
