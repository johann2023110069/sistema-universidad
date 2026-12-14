-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 14-12-2026 a las 03:45:49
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
-- Base de datos: `sistema_universidad`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnos`
--

CREATE TABLE `alumnos` (
  `id` int(11) NOT NULL,
  `matricula` varchar(30) NOT NULL,
  `aspirante_id` int(11) DEFAULT NULL,
  `programa_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `fecha_alta` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `alumnos`
--

INSERT INTO `alumnos` (`id`, `matricula`, `aspirante_id`, `programa_id`, `nombre`, `apellidos`, `fecha_alta`) VALUES
(2, 'MAT-1', 1, 1, 'Johann', 'Marquez Juarez', '2026-12-09 01:15:31'),
(13, 'MAT-11', 11, 1, 'Jorge', 'Montiel Palacios', '2026-12-09 01:15:31'),
(14, 'MAT-12', 12, 1, 'Brisa Arleth', 'Tapia Osorio', '2026-12-09 01:15:31'),
(15, 'MAT-13', 13, 1, 'Melissa', 'Gaona Domingo', '2026-12-09 01:15:31'),
(16, 'MAT-14', 14, 1, 'Evelin', 'Ramirez', '2026-12-09 01:15:31'),
(17, 'MAT-15', 15, 1, 'Brisa Arleth', 'Tapia Osorio', '2026-12-09 01:15:31'),
(18, 'MAT-16', 16, 1, 'Melissa', 'Gaona Domingo', '2026-12-09 01:15:31'),
(19, 'MAT-17', 17, 1, 'Zoe Uriel', 'Martinez Rosas', '2026-12-09 01:15:31'),
(20, 'MAT-18', 18, 1, 'Joseph', 'Hernandez Sanchez', '2026-12-09 01:15:31'),
(21, 'MAT-19', 19, 1, 'Karla Victoria', 'Cruz', '2026-12-09 01:15:31'),
(22, 'MAT-20', 20, 1, 'Franco', 'Rojas Lopez', '2026-12-09 01:15:31'),
(24, 'MAT-9-218', 9, 1, 'Jorge', 'Montiel Palacios', '2026-12-09 03:23:45'),
(25, 'BIO-2026-021', 21, 2, 'Camila', 'Navarro Soto', '2026-05-14 16:15:00'),
(26, 'BIO-2026-022', 22, 2, 'Diego', 'Mendoza Cruz', '2026-05-26 20:30:00'),
(27, 'BIO-2026-023', 23, 2, 'Valeria', 'Reyes Ortiz', '2026-06-10 15:20:00'),
(28, 'BIO-2026-024', 24, 2, 'Sebastián', 'Flores Luna', '2026-06-21 22:45:00'),
(29, 'BIO-2026-025', 25, 2, 'Renata', 'Castillo Vega', '2026-07-06 17:10:00'),
(30, 'BIO-2026-026', 26, 2, 'Emiliano', 'Domínguez Ríos', '2026-07-24 19:05:00'),
(31, 'BIO-2026-027', 27, 2, 'Ximena', 'Guerrero Díaz', '2026-08-13 21:50:00'),
(32, 'BIO-2026-028', 28, 2, 'Mateo', 'Herrera Silva', '2026-08-29 18:00:00'),
(33, 'BIO-2026-029', 29, 2, 'Sofía', 'Vargas Gómez', '2026-09-12 16:40:00'),
(34, 'BIO-2026-030', 30, 2, 'Leonardo', 'Ramos Morales', '2026-09-27 23:15:00'),
(35, 'LOG-2026-036', 36, 3, 'Santiago', 'Aguilar Ponce', '2026-05-11 14:45:00'),
(36, 'LOG-2026-037', 37, 3, 'Mariana', 'Delgado Cano', '2026-05-31 18:20:00'),
(37, 'LOG-2026-038', 38, 3, 'Carlos', 'Espinoza Gil', '2026-06-16 16:10:00'),
(38, 'LOG-2026-039', 39, 3, 'Fernanda', 'Peña Mendoza', '2026-06-28 21:35:00'),
(39, 'LOG-2026-040', 40, 3, 'Andrés', 'Cabrera Solís', '2026-07-11 15:50:00'),
(40, 'LOG-2026-041', 41, 3, 'Paola', 'Ibarra Campos', '2026-07-31 20:15:00'),
(41, 'LOG-2026-042', 42, 3, 'Daniel', 'Fuentes Lara', '2026-08-08 17:40:00'),
(42, 'LOG-2026-043', 43, 3, 'Andrea', 'Vega Paredes', '2026-08-23 22:10:00'),
(43, 'LOG-2026-044', 44, 3, 'Luis', 'Nieto Calderón', '2026-09-09 19:25:00'),
(44, 'LOG-2026-045', 45, 3, 'Daniela', 'Acosta Beltrán', '2026-10-01 16:00:00'),
(45, 'ADM-2026-051', 51, 4, 'Nicole', 'Trejo Robles', '2026-05-17 17:30:00'),
(46, 'ADM-2026-052', 52, 4, 'Axel', 'Serrano Tapia', '2026-06-02 22:00:00'),
(47, 'ADM-2026-053', 53, 4, 'Abril', 'Bautista León', '2026-06-13 14:55:00'),
(48, 'ADM-2026-054', 54, 4, 'Óscar', 'Maldonado Paz', '2026-06-30 19:40:00'),
(49, 'ADM-2026-055', 55, 4, 'Fátima', 'Rosales Marín', '2026-07-14 16:20:00'),
(50, 'ADM-2026-056', 56, 4, 'Alan', 'Figueroa Cisneros', '2026-08-01 21:05:00'),
(51, 'ADM-2026-057', 57, 4, 'Karla', 'Cárdenas Nava', '2026-08-11 15:40:00'),
(52, 'ADM-2026-058', 58, 4, 'Eduardo', 'Pineda Escobar', '2026-08-27 20:50:00'),
(53, 'ADM-2026-059', 59, 4, 'Montserrat', 'Villalobos Rey', '2026-09-16 18:15:00'),
(54, 'ADM-2026-060', 60, 4, 'Cristian', 'Alvarado Soto', '2026-09-29 22:30:00'),
(57, 'MAT-65-967', 65, 4, 'Mía', 'De la Cruz Solís', '2026-12-09 15:11:23'),
(58, 'MAT-50-476', 50, 3, 'Ian', 'Carrillo Mejía', '2026-12-09 15:11:24'),
(59, 'MAT-35-507', 35, 2, 'Isabella', 'Lara Torres', '2026-12-09 15:11:36'),
(60, 'MAT-64-699', 64, 4, 'Iker', 'Zúñiga Castellanos', '2026-12-09 15:11:38'),
(61, 'ISC-2026-202', 202, 1, 'Mauricio', 'Castañeda León', '2026-05-16 16:00:00'),
(62, 'ISC-2026-203', 203, 1, 'Fernanda', 'Roldán Cuevas', '2026-05-21 17:30:00'),
(63, 'ISC-2026-204', 204, 1, 'Héctor', 'Barrios Solano', '2026-06-05 15:15:00'),
(64, 'ISC-2026-205', 205, 1, 'Ariadna', 'Méndez Tejeda', '2026-06-19 20:20:00'),
(65, 'BIO-2026-206', 206, 2, 'Rodrigo', 'Paredes Domínguez', '2026-06-27 18:10:00'),
(66, 'BIO-2026-207', 207, 2, 'Paulina', 'Salgado Orozco', '2026-07-10 22:00:00'),
(67, 'LOG-2026-208', 208, 3, 'Gustavo', 'Alarcón Pérez', '2026-07-18 16:45:00'),
(68, 'ADM-2026-209', 209, 4, 'Monserrat', 'Téllez Ochoa', '2026-07-26 19:30:00'),
(69, 'ISC-2026-210', 210, 1, 'Jocelyn', 'Vázquez Hernández', '2026-06-11 15:40:00'),
(70, 'ISC-2026-211', 211, 1, 'Brayan', 'Lozano Morales', '2026-06-24 17:20:00'),
(71, 'BIO-2026-212', 212, 2, 'Estefanía', 'Cruz Romero', '2026-07-13 21:10:00'),
(72, 'ADM-2026-214', 214, 4, 'Yaretzi', 'Mejía Sánchez', '2026-08-20 18:50:00'),
(73, 'BIO-2026-216', 216, 2, 'René', 'Bolaños Fuentes', '2026-06-17 17:05:00'),
(74, 'LOG-2026-217', 217, 3, 'Karla', 'Peralta Domínguez', '2026-07-04 16:30:00'),
(75, 'ISC-2026-219', 219, 1, 'Tania', 'Olivares Campos', '2026-08-31 15:50:00'),
(76, 'ISC-2026-221', 221, 1, 'Citlalli', 'Hernández Xicohténcatl', '2026-06-14 16:20:00'),
(77, 'LOG-2026-222', 222, 3, 'Aldo', 'Nava Cuéllar', '2026-07-20 17:45:00'),
(78, 'ADM-2026-223', 223, 4, 'Dafne', 'Tapia Pluma', '2026-08-09 20:10:00'),
(79, 'ISC-2026-224', 224, 1, 'Patricio', 'Montiel Zúñiga', '2026-07-29 18:35:00'),
(80, 'ADM-2026-225', 225, 4, 'Regina', 'Ávila Benítez', '2026-08-21 21:20:00'),
(81, 'BIO-2026-226', 226, 2, 'Irving', 'Lira Mendoza', '2026-09-04 16:10:00'),
(82, 'BIO-2026-228', 228, 2, 'Gibrán', 'Téllez Islas', '2026-08-17 17:00:00'),
(83, 'BIO-2026-230', 230, 2, 'Oswaldo', 'Guzmán Mora', '2026-09-14 15:30:00'),
(84, 'ADM-2026-231', 231, 4, 'Miriam', 'Blanco Cabrera', '2026-10-13 18:15:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aspirantes`
--

CREATE TABLE `aspirantes` (
  `id` int(11) NOT NULL,
  `programa_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `telefono` varchar(25) DEFAULT NULL,
  `edad` tinyint(3) UNSIGNED NOT NULL DEFAULT 18,
  `municipio` varchar(100) NOT NULL DEFAULT 'Puebla',
  `estado_procedencia` varchar(80) NOT NULL DEFAULT 'Puebla',
  `promedio_bachillerato` decimal(4,2) NOT NULL DEFAULT 8.50,
  `ingreso_familiar_mensual` decimal(10,2) NOT NULL DEFAULT 12000.00,
  `estatus` enum('Pendiente','Aceptado','Rechazado') NOT NULL DEFAULT 'Pendiente',
  `observaciones_admin` varchar(255) DEFAULT NULL,
  `fecha_postulacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `aspirantes`
--

INSERT INTO `aspirantes` (`id`, `programa_id`, `nombre`, `apellidos`, `email`, `telefono`, `edad`, `municipio`, `estado_procedencia`, `promedio_bachillerato`, `ingreso_familiar_mensual`, `estatus`, `observaciones_admin`, `fecha_postulacion`) VALUES
(1, 1, 'Johann', 'Marquez Juarez', 'johanndiu23@gmail.com', '2211879998', 19, 'San Andrés Cholula', 'Puebla', 8.40, 16300.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-16 04:38:57'),
(9, 1, 'Jorge', 'Montiel Palacios', 'jorchupmp@gmail.com', '2223114567', 22, 'Apizaco', 'Tlaxcala', 9.20, 16300.00, 'Aceptado', 'Corregido: aspirante rechazado no debe figurar como alumno', '2026-07-16 07:57:10'),
(10, 1, 'jo', 'marq', 'sape@gmail.com', '222324252643', 18, 'Puebla', 'Puebla', 9.30, 19100.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-16 08:02:05'),
(11, 1, 'Jorge', 'Montiel Palacios', 'gitojor.23@gmail.com', '2223584765', 19, 'San Andrés Cholula', 'Puebla', 9.40, 21900.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-16 17:01:49'),
(12, 1, 'Brisa Arleth', 'Tapia Osorio', 'arlethTO@gmail.com', '2223409567', 20, 'San Pedro Cholula', 'Puebla', 9.50, 24700.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-16 18:10:46'),
(13, 1, 'Melissa', 'Gaona Domingo', 'melic@gmail.com', '2223457890', 21, 'Cuautlancingo', 'Puebla', 9.60, 27500.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-16 18:38:52'),
(14, 1, 'Evelin', 'Ramirez', 'evelin@gmail.com', '2211456798', 22, 'Atlixco', 'Puebla', 9.70, 30300.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-16 18:46:27'),
(15, 1, 'Brisa Arleth', 'Tapia Osorio', 'brisa.2023110011@metropoli.edu.mx', '464646874846', 18, 'San Martín Texmelucan', 'Puebla', 9.80, 33100.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-16 18:52:23'),
(16, 1, 'Melissa', 'Gaona Domingo', 'guera123@gmail.com', '2226568976', 19, 'Tehuacán', 'Puebla', 9.90, 13500.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-17 16:29:31'),
(17, 1, 'Zoe Uriel', 'Martinez Rosas', 'zoe.cito@gmail.com', '2223607983', 20, 'Santa Rita Tlahuapan', 'Puebla', 8.30, 16300.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-17 17:12:13'),
(18, 1, 'Joseph', 'Hernandez Sanchez', 'joseph@gmail.com', '2223455676', 21, 'Huejotzingo', 'Puebla', 8.40, 19100.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-17 17:31:04'),
(19, 1, 'Karla Victoria', 'Cruz', 'vico@gmail.com', '2222132321', 22, 'Apizaco', 'Tlaxcala', 8.50, 21900.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-17 17:40:37'),
(20, 1, 'Franco', 'Rojas Lopez', 'doctorfra@gmail.com', '2223607985', 18, 'Puebla', 'Puebla', 8.60, 24700.00, 'Aceptado', 'Dictamen histórico conservado', '2026-07-17 18:14:52'),
(21, 2, 'Camila', 'Navarro Soto', 'camila.navarro.bio@uni.edu.mx', '2224011001', 19, 'San Andrés Cholula', 'Puebla', 8.70, 27500.00, 'Aceptado', 'Expediente completo', '2026-05-12 16:15:00'),
(22, 2, 'Diego', 'Mendoza Cruz', 'diego.mendoza.bio@uni.edu.mx', '2224011002', 20, 'San Pedro Cholula', 'Puebla', 8.80, 30300.00, 'Aceptado', 'Cumple promedio', '2026-05-24 20:30:00'),
(23, 2, 'Valeria', 'Reyes Ortiz', 'valeria.reyes.bio@uni.edu.mx', '2224011003', 21, 'Cuautlancingo', 'Puebla', 8.90, 33100.00, 'Aceptado', 'Documentación aprobada', '2026-06-08 15:20:00'),
(24, 2, 'Sebastián', 'Flores Luna', 'sebastian.flores.bio@uni.edu.mx', '2224011004', 22, 'Atlixco', 'Puebla', 9.00, 13500.00, 'Aceptado', 'Aceptado en convocatoria', '2026-06-19 22:45:00'),
(25, 2, 'Renata', 'Castillo Vega', 'renata.castillo.bio@uni.edu.mx', '2224011005', 18, 'San Martín Texmelucan', 'Puebla', 9.10, 16300.00, 'Aceptado', 'Expediente validado', '2026-07-04 17:10:00'),
(26, 2, 'Emiliano', 'Domínguez Ríos', 'emiliano.dominguez.bio@uni.edu.mx', '2224011006', 19, 'Tehuacán', 'Puebla', 9.20, 19100.00, 'Aceptado', 'Aceptado', '2026-07-22 19:05:00'),
(27, 2, 'Ximena', 'Guerrero Díaz', 'ximena.guerrero.bio@uni.edu.mx', '2224011007', 20, 'Santa Rita Tlahuapan', 'Puebla', 9.30, 21900.00, 'Aceptado', 'Documentación correcta', '2026-08-11 21:50:00'),
(28, 2, 'Mateo', 'Herrera Silva', 'mateo.herrera.bio@uni.edu.mx', '2224011008', 21, 'Huejotzingo', 'Puebla', 9.40, 24700.00, 'Aceptado', 'Aceptado', '2026-08-27 18:00:00'),
(29, 2, 'Sofía', 'Vargas Gómez', 'sofia.vargas.bio@uni.edu.mx', '2224011009', 22, 'Apizaco', 'Tlaxcala', 9.50, 27500.00, 'Aceptado', 'Expediente aprobado', '2026-09-10 16:40:00'),
(30, 2, 'Leonardo', 'Ramos Morales', 'leonardo.ramos.bio@uni.edu.mx', '2224011010', 18, 'Puebla', 'Puebla', 9.60, 30300.00, 'Aceptado', 'Aceptado', '2026-09-25 23:15:00'),
(31, 2, 'Regina', 'Chávez Núñez', 'regina.chavez.bio@uni.edu.mx', '2224011011', 19, 'San Andrés Cholula', 'Puebla', 7.60, 7200.00, 'Rechazado', 'Cupo agotado en turno', '2026-10-05 15:30:00'),
(32, 2, 'Alejandro', 'Salazar Pérez', 'alejandro.salazar.bio@uni.edu.mx', '2224011012', 20, 'San Pedro Cholula', 'Puebla', 7.70, 8600.00, 'Rechazado', 'Certificado incompleto', '2026-10-18 17:25:00'),
(33, 2, 'Natalia', 'Medina Ruiz', 'natalia.medina.bio@uni.edu.mx', '2224011013', 21, 'Cuautlancingo', 'Puebla', 8.30, 15800.00, 'Pendiente', 'En revisión documental', '2026-11-03 20:10:00'),
(34, 2, 'Gael', 'Ortega Juárez', 'gael.ortega.bio@uni.edu.mx', '2224011014', 22, 'Atlixco', 'Puebla', 8.40, 17900.00, 'Pendiente', 'Pendiente de cotejo', '2026-11-14 22:00:00'),
(35, 2, 'Isabella', 'Lara Torres', 'isabella.lara.bio@uni.edu.mx', '2224011015', 18, 'San Martín Texmelucan', 'Puebla', 8.40, 21900.00, 'Aceptado', 'Solicitud reciente', '2026-11-28 16:05:00'),
(36, 3, 'Santiago', 'Aguilar Ponce', 'santiago.aguilar.log@uni.edu.mx', '2224022001', 19, 'Tehuacán', 'Puebla', 8.50, 24700.00, 'Aceptado', 'Expediente completo', '2026-05-09 14:45:00'),
(37, 3, 'Mariana', 'Delgado Cano', 'mariana.delgado.log@uni.edu.mx', '2224022002', 20, 'Santa Rita Tlahuapan', 'Puebla', 8.60, 27500.00, 'Aceptado', 'Aceptado', '2026-05-29 18:20:00'),
(38, 3, 'Carlos', 'Espinoza Gil', 'carlos.espinoza.log@uni.edu.mx', '2224022003', 21, 'Huejotzingo', 'Puebla', 8.70, 30300.00, 'Aceptado', 'Documentación aprobada', '2026-06-14 16:10:00'),
(39, 3, 'Fernanda', 'Peña Mendoza', 'fernanda.pena.log@uni.edu.mx', '2224022004', 22, 'Apizaco', 'Tlaxcala', 8.80, 33100.00, 'Aceptado', 'Aceptado', '2026-06-26 21:35:00'),
(40, 3, 'Andrés', 'Cabrera Solís', 'andres.cabrera.log@uni.edu.mx', '2224022005', 18, 'Puebla', 'Puebla', 8.90, 13500.00, 'Aceptado', 'Expediente validado', '2026-07-09 15:50:00'),
(41, 3, 'Paola', 'Ibarra Campos', 'paola.ibarra.log@uni.edu.mx', '2224022006', 19, 'San Andrés Cholula', 'Puebla', 9.00, 16300.00, 'Aceptado', 'Aceptado', '2026-07-29 20:15:00'),
(42, 3, 'Daniel', 'Fuentes Lara', 'daniel.fuentes.log@uni.edu.mx', '2224022007', 20, 'San Pedro Cholula', 'Puebla', 9.10, 19100.00, 'Aceptado', 'Documentación correcta', '2026-08-06 17:40:00'),
(43, 3, 'Andrea', 'Vega Paredes', 'andrea.vega.log@uni.edu.mx', '2224022008', 21, 'Cuautlancingo', 'Puebla', 9.20, 21900.00, 'Aceptado', 'Aceptado', '2026-08-21 22:10:00'),
(44, 3, 'Luis', 'Nieto Calderón', 'luis.nieto.log@uni.edu.mx', '2224022009', 22, 'Atlixco', 'Puebla', 9.30, 24700.00, 'Aceptado', 'Expediente aprobado', '2026-09-07 19:25:00'),
(45, 3, 'Daniela', 'Acosta Beltrán', 'daniela.acosta.log@uni.edu.mx', '2224022010', 18, 'San Martín Texmelucan', 'Puebla', 9.40, 27500.00, 'Aceptado', 'Aceptado', '2026-09-29 16:00:00'),
(46, 3, 'Kevin', 'Pacheco Mora', 'kevin.pacheco.log@uni.edu.mx', '2224022011', 19, 'Tehuacán', 'Puebla', 6.90, 7200.00, 'Rechazado', 'No entregó acta de nacimiento', '2026-10-09 18:50:00'),
(47, 3, 'Jimena', 'Cortés Valdés', 'jimena.cortes.log@uni.edu.mx', '2224022012', 20, 'Santa Rita Tlahuapan', 'Puebla', 7.00, 8600.00, 'Rechazado', 'Solicitud fuera de fecha', '2026-10-23 21:10:00'),
(48, 3, 'Bruno', 'Galván Ochoa', 'bruno.galvan.log@uni.edu.mx', '2224022013', 21, 'Huejotzingo', 'Puebla', 8.40, 9500.00, 'Pendiente', 'En revisión', '2026-11-06 15:15:00'),
(49, 3, 'Alison', 'Montes Luna', 'alison.montes.log@uni.edu.mx', '2224022014', 22, 'Apizaco', 'Tlaxcala', 8.50, 11600.00, 'Pendiente', 'Pendiente de validación', '2026-11-18 19:45:00'),
(50, 3, 'Ian', 'Carrillo Mejía', 'ian.carrillo.log@uni.edu.mx', '2224022015', 18, 'Puebla', 'Puebla', 9.90, 19100.00, 'Aceptado', 'En espera de dictamen', '2026-11-29 23:05:00'),
(51, 4, 'Nicole', 'Trejo Robles', 'nicole.trejo.adm@uni.edu.mx', '2224033001', 19, 'San Andrés Cholula', 'Puebla', 8.30, 21900.00, 'Aceptado', 'Expediente completo', '2026-05-15 17:30:00'),
(52, 4, 'Axel', 'Serrano Tapia', 'axel.serrano.adm@uni.edu.mx', '2224033002', 20, 'San Pedro Cholula', 'Puebla', 8.40, 24700.00, 'Aceptado', 'Aceptado', '2026-05-31 22:00:00'),
(53, 4, 'Abril', 'Bautista León', 'abril.bautista.adm@uni.edu.mx', '2224033003', 21, 'Cuautlancingo', 'Puebla', 8.50, 27500.00, 'Aceptado', 'Documentación aprobada', '2026-06-11 14:55:00'),
(54, 4, 'Óscar', 'Maldonado Paz', 'oscar.maldonado.adm@uni.edu.mx', '2224033004', 22, 'Atlixco', 'Puebla', 8.60, 30300.00, 'Aceptado', 'Aceptado', '2026-06-28 19:40:00'),
(55, 4, 'Fátima', 'Rosales Marín', 'fatima.rosales.adm@uni.edu.mx', '2224033005', 18, 'San Martín Texmelucan', 'Puebla', 8.70, 33100.00, 'Aceptado', 'Expediente validado', '2026-07-12 16:20:00'),
(56, 4, 'Alan', 'Figueroa Cisneros', 'alan.figueroa.adm@uni.edu.mx', '2224033006', 19, 'Tehuacán', 'Puebla', 8.80, 13500.00, 'Aceptado', 'Aceptado', '2026-07-30 21:05:00'),
(57, 4, 'Karla', 'Cárdenas Nava', 'karla.cardenas.adm@uni.edu.mx', '2224033007', 20, 'Santa Rita Tlahuapan', 'Puebla', 8.90, 16300.00, 'Aceptado', 'Documentación correcta', '2026-08-09 15:40:00'),
(58, 4, 'Eduardo', 'Pineda Escobar', 'eduardo.pineda.adm@uni.edu.mx', '2224033008', 21, 'Huejotzingo', 'Puebla', 9.00, 19100.00, 'Aceptado', 'Aceptado', '2026-08-25 20:50:00'),
(59, 4, 'Montserrat', 'Villalobos Rey', 'montserrat.villalobos.adm@uni.edu.mx', '2224033009', 22, 'Apizaco', 'Tlaxcala', 9.10, 21900.00, 'Aceptado', 'Expediente aprobado', '2026-09-14 18:15:00'),
(60, 4, 'Cristian', 'Alvarado Soto', 'cristian.alvarado.adm@uni.edu.mx', '2224033010', 18, 'Puebla', 'Puebla', 9.20, 24700.00, 'Aceptado', 'Aceptado', '2026-09-27 22:30:00'),
(61, 4, 'Leslie', 'Ríos Sandoval', 'leslie.rios.adm@uni.edu.mx', '2224033011', 19, 'San Andrés Cholula', 'Puebla', 7.30, 7200.00, 'Rechazado', 'Falta comprobante de estudios', '2026-10-12 16:05:00'),
(62, 4, 'Jorge', 'Bermúdez Cordero', 'jorge.bermudez.adm@uni.edu.mx', '2224033012', 20, 'San Pedro Cholula', 'Puebla', 7.40, 8600.00, 'Rechazado', 'Datos inconsistentes', '2026-10-26 20:20:00'),
(63, 4, 'Samantha', 'Ponce Herrera', 'samantha.ponce.adm@uni.edu.mx', '2224033013', 21, 'Cuautlancingo', 'Puebla', 8.50, 15800.00, 'Pendiente', 'En revisión', '2026-11-08 17:15:00'),
(64, 4, 'Iker', 'Zúñiga Castellanos', 'iker.zuniga.adm@uni.edu.mx', '2224033014', 22, 'Atlixco', 'Puebla', 9.60, 13500.00, 'Aceptado', 'Pendiente de revisión', '2026-11-19 21:40:00'),
(65, 4, 'Mía', 'De la Cruz Solís', 'mia.delacruz.adm@uni.edu.mx', '2224033015', 18, 'San Martín Texmelucan', 'Puebla', 9.70, 16300.00, 'Aceptado', 'Solicitud registrada', '2026-11-30 15:50:00'),
(202, 1, 'Mauricio', 'Castañeda León', 'mauricio.castaneda.ds@uni.edu.mx', '2225101001', 18, 'Puebla', 'Puebla', 9.40, 26500.00, 'Aceptado', 'Excelencia académica', '2026-05-14 16:00:00'),
(203, 1, 'Fernanda', 'Roldán Cuevas', 'fernanda.roldan.ds@uni.edu.mx', '2225101002', 18, 'San Andrés Cholula', 'Puebla', 9.60, 34000.00, 'Aceptado', 'Ingreso directo', '2026-05-19 17:30:00'),
(204, 1, 'Héctor', 'Barrios Solano', 'hector.barrios.ds@uni.edu.mx', '2225101003', 19, 'San Pedro Cholula', 'Puebla', 8.90, 22000.00, 'Aceptado', 'Expediente completo', '2026-06-03 15:15:00'),
(205, 1, 'Ariadna', 'Méndez Tejeda', 'ariadna.mendez.ds@uni.edu.mx', '2225101004', 18, 'Cuautlancingo', 'Puebla', 9.10, 18500.00, 'Aceptado', 'Aceptado', '2026-06-17 20:20:00'),
(206, 2, 'Rodrigo', 'Paredes Domínguez', 'rodrigo.paredes.ds@uni.edu.mx', '2225101005', 18, 'Puebla', 'Puebla', 9.50, 29000.00, 'Aceptado', 'Promedio sobresaliente', '2026-06-25 18:10:00'),
(207, 2, 'Paulina', 'Salgado Orozco', 'paulina.salgado.ds@uni.edu.mx', '2225101006', 19, 'San Andrés Cholula', 'Puebla', 9.20, 31500.00, 'Aceptado', 'Aceptado', '2026-07-08 22:00:00'),
(208, 3, 'Gustavo', 'Alarcón Pérez', 'gustavo.alarcon.ds@uni.edu.mx', '2225101007', 20, 'Amozoc', 'Puebla', 8.10, 11200.00, 'Aceptado', 'Aceptado con seguimiento', '2026-07-16 16:45:00'),
(209, 4, 'Monserrat', 'Téllez Ochoa', 'monserrat.tellez.ds@uni.edu.mx', '2225101008', 18, 'Puebla', 'Puebla', 8.80, 24000.00, 'Aceptado', 'Aceptado', '2026-07-24 19:30:00'),
(210, 1, 'Jocelyn', 'Vázquez Hernández', 'jocelyn.vazquez.ds@uni.edu.mx', '2485102001', 18, 'Santa Rita Tlahuapan', 'Puebla', 9.30, 9200.00, 'Aceptado', 'Candidata a beca socioeconómica', '2026-06-09 15:40:00'),
(211, 1, 'Brayan', 'Lozano Morales', 'brayan.lozano.ds@uni.edu.mx', '2485102002', 19, 'San Martín Texmelucan', 'Puebla', 8.70, 11800.00, 'Aceptado', 'Aceptado', '2026-06-22 17:20:00'),
(212, 2, 'Estefanía', 'Cruz Romero', 'estefania.cruz.ds@uni.edu.mx', '2485102003', 18, 'Huejotzingo', 'Puebla', 9.10, 10500.00, 'Aceptado', 'Buen promedio, apoyo sugerido', '2026-07-11 21:10:00'),
(213, 3, 'Cristopher', 'Reyes Bautista', 'cristopher.reyes.ds@uni.edu.mx', '2485102004', 21, 'San Martín Texmelucan', 'Puebla', 7.30, 7400.00, 'Rechazado', 'Promedio por debajo del mínimo', '2026-08-03 16:15:00'),
(214, 4, 'Yaretzi', 'Mejía Sánchez', 'yaretzi.mejia.ds@uni.edu.mx', '2485102005', 18, 'Santa Rita Tlahuapan', 'Puebla', 8.95, 8600.00, 'Aceptado', 'Mérito académico', '2026-08-18 18:50:00'),
(215, 1, 'Ulises', 'Ramírez Juárez', 'ulises.ramirez.ds@uni.edu.mx', '2485102006', 22, 'Huejotzingo', 'Puebla', 6.90, 6800.00, 'Rechazado', 'No acreditó evaluación diagnóstica', '2026-09-05 20:00:00'),
(216, 2, 'René', 'Bolaños Fuentes', 'rene.bolanos.ds@uni.edu.mx', '2385103001', 19, 'Tehuacán', 'Puebla', 8.85, 14500.00, 'Aceptado', 'Aceptado', '2026-06-15 17:05:00'),
(217, 3, 'Karla', 'Peralta Domínguez', 'karla.peralta.ds@uni.edu.mx', '2445103002', 18, 'Atlixco', 'Puebla', 9.00, 16200.00, 'Aceptado', 'Aceptado', '2026-07-02 16:30:00'),
(218, 4, 'Erick', 'Sosa Sandoval', 'erick.sosa.ds@uni.edu.mx', '2435103003', 20, 'Izúcar de Matamoros', 'Puebla', 7.20, 6900.00, 'Rechazado', 'Documentación y promedio insuficientes', '2026-08-14 22:25:00'),
(219, 1, 'Tania', 'Olivares Campos', 'tania.olivares.ds@uni.edu.mx', '2315103004', 18, 'Teziutlán', 'Puebla', 9.25, 13200.00, 'Aceptado', 'Foráneo con buen desempeño', '2026-08-29 15:50:00'),
(220, 2, 'Braulio', 'Espíndola Cruz', 'braulio.espindola.ds@uni.edu.mx', '7975103005', 21, 'Zacatlán', 'Puebla', 7.10, 6200.00, 'Rechazado', 'Bajo promedio bachillerato', '2026-09-19 19:15:00'),
(221, 1, 'Citlalli', 'Hernández Xicohténcatl', 'citlalli.hernandez.ds@uni.edu.mx', '2465104001', 18, 'Tlaxcala', 'Tlaxcala', 9.15, 15800.00, 'Aceptado', 'Aceptado', '2026-06-12 16:20:00'),
(222, 3, 'Aldo', 'Nava Cuéllar', 'aldo.nava.ds@uni.edu.mx', '2415104002', 19, 'Apizaco', 'Tlaxcala', 8.60, 14900.00, 'Aceptado', 'Aceptado', '2026-07-18 17:45:00'),
(223, 4, 'Dafne', 'Tapia Pluma', 'dafne.tapia.ds@uni.edu.mx', '2465104003', 18, 'Chiautempan', 'Tlaxcala', 8.75, 12400.00, 'Aceptado', 'Aceptado', '2026-08-07 20:10:00'),
(224, 1, 'Patricio', 'Montiel Zúñiga', 'patricio.montiel.ds@uni.edu.mx', '5555104004', 19, 'Iztapalapa', 'CDMX', 8.95, 27500.00, 'Aceptado', 'Aceptado', '2026-07-27 18:35:00'),
(225, 4, 'Regina', 'Ávila Benítez', 'regina.avila.ds@uni.edu.mx', '5555104005', 18, 'Coyoacán', 'CDMX', 9.35, 36000.00, 'Aceptado', 'Excelente perfil', '2026-08-19 21:20:00'),
(226, 2, 'Irving', 'Lira Mendoza', 'irving.lira.ds@uni.edu.mx', '7355104006', 20, 'Cuautla', 'Morelos', 8.20, 16800.00, 'Aceptado', 'Aceptado', '2026-09-02 16:10:00'),
(227, 3, 'Alondra', 'Ríos Salgado', 'alondra.rios.ds@uni.edu.mx', '7775104007', 22, 'Cuernavaca', 'Morelos', 7.05, 8100.00, 'Rechazado', 'Promedio insuficiente', '2026-09-24 22:40:00'),
(228, 2, 'Gibrán', 'Téllez Islas', 'gibran.tellez.ds@uni.edu.mx', '7715104008', 19, 'Pachuca de Soto', 'Hidalgo', 8.65, 19200.00, 'Aceptado', 'Aceptado', '2026-08-15 17:00:00'),
(229, 3, 'Nayeli', 'Quintero Vite', 'nayeli.quintero.ds@uni.edu.mx', '7755104009', 21, 'Tulancingo', 'Hidalgo', 7.25, 7900.00, 'Rechazado', 'No cumplió requisitos académicos', '2026-10-03 19:50:00'),
(230, 2, 'Oswaldo', 'Guzmán Mora', 'oswaldo.guzman.ds@uni.edu.mx', '2725104010', 18, 'Orizaba', 'Veracruz', 9.05, 17400.00, 'Aceptado', 'Aceptado', '2026-09-12 15:30:00'),
(231, 4, 'Miriam', 'Blanco Cabrera', 'miriam.blanco.ds@uni.edu.mx', '2715104011', 20, 'Córdoba', 'Veracruz', 8.40, 15600.00, 'Aceptado', 'Aceptado', '2026-10-11 18:15:00'),
(232, 1, 'Dante', 'Cisneros Velázquez', 'dante.cisneros.ds@uni.edu.mx', '2225105001', 18, 'Puebla', 'Puebla', 8.80, 19500.00, 'Pendiente', 'En validación documental', '2026-11-10 16:25:00'),
(233, 2, 'Salma', 'Peñaloza Rubio', 'salma.penaloza.ds@uni.edu.mx', '2225105002', 19, 'San Pedro Cholula', 'Puebla', 9.10, 23000.00, 'Pendiente', 'Pendiente de entrevista', '2026-11-16 20:40:00'),
(234, 3, 'Fabián', 'Arellano Soto', 'fabian.arellano.ds@uni.edu.mx', '2465105003', 18, 'Tlaxcala', 'Tlaxcala', 8.45, 13800.00, 'Pendiente', 'En revisión', '2026-11-22 17:10:00'),
(235, 4, 'Araceli', 'Montoya Domínguez', 'araceli.montoya.ds@uni.edu.mx', '2445105004', 20, 'Atlixco', 'Puebla', 7.90, 9800.00, 'Pendiente', 'Pendiente de dictamen', '2026-12-01 15:45:00'),
(236, 1, 'Kaleb', 'Villarreal Ponce', 'kaleb.villarreal.ds@uni.edu.mx', '2225105005', 23, 'Amozoc', 'Puebla', 6.65, 5900.00, 'Rechazado', 'Promedio menor a 7.0', '2026-10-28 21:30:00'),
(237, 2, 'Zoe', 'Escamilla Pardo', 'zoe.escamilla.ds@uni.edu.mx', '2385105006', 21, 'Tehuacán', 'Puebla', 6.85, 6500.00, 'Rechazado', 'Documentación incompleta', '2026-11-04 18:00:00'),
(238, 3, 'Noé', 'Calderón Rivas', 'noe.calderon.ds@uni.edu.mx', '2415105007', 22, 'Apizaco', 'Tlaxcala', 7.00, 7200.00, 'Rechazado', 'No presentó certificado', '2026-11-12 22:15:00'),
(239, 4, 'Melany', 'Santamaría Cruz', 'melany.santamaria.ds@uni.edu.mx', '2225105008', 19, 'Cuautlancingo', 'Puebla', 7.15, 7600.00, 'Rechazado', 'Cupo cerrado', '2026-11-25 16:50:00'),
(240, 1, 'Elías', 'Domínguez Cordero', 'elias.dominguez.ds@uni.edu.mx', '2225105009', 18, 'Puebla', 'Puebla', 9.45, 28000.00, 'Pendiente', 'Recién registrado', '2026-12-07 19:20:00'),
(241, 3, 'América', 'Pacheco Lugo', 'america.pacheco.ds@uni.edu.mx', '2485105010', 18, 'San Martín Texmelucan', 'Puebla', 8.60, 10900.00, 'Pendiente', 'Recién registrado', '2026-12-10 17:05:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documentos`
--

CREATE TABLE `documentos` (
  `id` int(11) NOT NULL,
  `aspirante_id` int(11) NOT NULL,
  `tipo_documento` varchar(60) NOT NULL,
  `ruta_archivo` varchar(255) NOT NULL,
  `mime_type` varchar(80) DEFAULT NULL,
  `tamano_bytes` int(11) DEFAULT NULL,
  `estatus` enum('En revisión','Aprobado','Rechazado') NOT NULL DEFAULT 'En revisión',
  `observacion` varchar(255) DEFAULT NULL,
  `fecha_carga` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `documentos`
--

INSERT INTO `documentos` (`id`, `aspirante_id`, `tipo_documento`, `ruta_archivo`, `mime_type`, `tamano_bytes`, `estatus`, `observacion`, `fecha_carga`) VALUES
(5, 9, 'Admisión', 'uploads/1784188630925.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(6, 10, 'Admisión', 'uploads/1784188924226.mp4', 'video/mp4', NULL, 'Rechazado', 'Formato MP4 no permitido en validación documental actual', '2026-12-09 01:15:31'),
(7, 11, 'Admisión', 'uploads/1784221308867.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(8, 12, 'Admisión', 'uploads/1784225445863.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(9, 13, 'Admisión', 'uploads/1784227132625.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(10, 14, 'Admisión', 'uploads/1784227587645.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(11, 15, 'Admisión', 'uploads/1784227943609.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(12, 16, 'Admisión', 'uploads/1784305771697.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(13, 17, 'Admisión', 'uploads/1784308333550.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(14, 18, 'Admisión', 'uploads/1784309463990.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(15, 19, 'Admisión', 'uploads/1784310037201.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31'),
(16, 20, 'Admisión', 'uploads/1784312092113.pdf', 'application/pdf', NULL, 'En revisión', NULL, '2026-12-09 01:15:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grupos`
--

CREATE TABLE `grupos` (
  `id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `nombre` varchar(25) NOT NULL,
  `cupo_maximo` int(11) NOT NULL DEFAULT 25
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `grupos`
--

INSERT INTO `grupos` (`id`, `materia_id`, `nombre`, `cupo_maximo`) VALUES
(1, 1, 'Grupo A', 20),
(2, 2, 'Grupo B', 20),
(3, 3, 'Grupo C', 20),
(4, 4, 'Grupo D', 20),
(5, 5, 'Grupo E', 20),
(6, 101, 'Grupo A', 25),
(7, 102, 'Grupo A', 25),
(8, 103, 'Grupo A', 25),
(9, 104, 'Grupo A', 25),
(10, 105, 'Grupo A', 25),
(11, 106, 'Grupo A', 25),
(12, 107, 'Grupo A', 25),
(13, 108, 'Grupo A', 25),
(14, 109, 'Grupo A', 25),
(15, 110, 'Grupo A', 25),
(16, 111, 'Grupo A', 25),
(17, 112, 'Grupo A', 25),
(18, 113, 'Grupo A', 25),
(19, 114, 'Grupo A', 25),
(20, 115, 'Grupo A', 25),
(21, 116, 'Grupo A', 25),
(22, 117, 'Grupo A', 25),
(23, 118, 'Grupo A', 25),
(24, 201, 'Grupo A', 25),
(25, 202, 'Grupo A', 25),
(26, 203, 'Grupo A', 25),
(27, 204, 'Grupo A', 25),
(28, 205, 'Grupo A', 25),
(29, 206, 'Grupo A', 25),
(30, 207, 'Grupo A', 25),
(31, 208, 'Grupo A', 25),
(32, 209, 'Grupo A', 25),
(33, 210, 'Grupo A', 25),
(34, 211, 'Grupo A', 25),
(35, 212, 'Grupo A', 25),
(36, 213, 'Grupo A', 25),
(37, 214, 'Grupo A', 25),
(38, 215, 'Grupo A', 25),
(39, 216, 'Grupo A', 25),
(40, 217, 'Grupo A', 25),
(41, 218, 'Grupo A', 25),
(42, 219, 'Grupo A', 25),
(43, 301, 'Grupo A', 25),
(44, 302, 'Grupo A', 25),
(45, 303, 'Grupo A', 25),
(46, 304, 'Grupo A', 25),
(47, 305, 'Grupo A', 25),
(48, 306, 'Grupo A', 25),
(49, 307, 'Grupo A', 25),
(50, 308, 'Grupo A', 25),
(51, 309, 'Grupo A', 25),
(52, 310, 'Grupo A', 25),
(53, 311, 'Grupo A', 25),
(54, 312, 'Grupo A', 25),
(55, 313, 'Grupo A', 25),
(56, 314, 'Grupo A', 25),
(57, 315, 'Grupo A', 25),
(58, 316, 'Grupo A', 25),
(59, 317, 'Grupo A', 25),
(60, 318, 'Grupo A', 25),
(61, 319, 'Grupo A', 25),
(62, 401, 'Grupo A', 25),
(63, 402, 'Grupo A', 25),
(64, 403, 'Grupo A', 25),
(65, 404, 'Grupo A', 25),
(66, 405, 'Grupo A', 25),
(67, 406, 'Grupo A', 25),
(68, 407, 'Grupo A', 25),
(69, 408, 'Grupo A', 25),
(70, 409, 'Grupo A', 25),
(71, 410, 'Grupo A', 25),
(72, 411, 'Grupo A', 25),
(73, 412, 'Grupo A', 25),
(74, 413, 'Grupo A', 25),
(75, 414, 'Grupo A', 25),
(76, 415, 'Grupo A', 25),
(77, 416, 'Grupo A', 25),
(78, 417, 'Grupo A', 25),
(79, 418, 'Grupo A', 25),
(80, 419, 'Grupo A', 25);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `historial_estatus_admision`
--

CREATE TABLE `historial_estatus_admision` (
  `id` int(11) NOT NULL,
  `aspirante_id` int(11) NOT NULL,
  `estatus_anterior` enum('Pendiente','Aceptado','Rechazado') DEFAULT NULL,
  `estatus_nuevo` enum('Pendiente','Aceptado','Rechazado') NOT NULL,
  `motivo` varchar(255) DEFAULT NULL,
  `cambiado_por_usuario_id` int(11) DEFAULT NULL,
  `cambiado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `historial_estatus_admision`
--

INSERT INTO `historial_estatus_admision` (`id`, `aspirante_id`, `estatus_anterior`, `estatus_nuevo`, `motivo`, `cambiado_por_usuario_id`, `cambiado_en`) VALUES
(1, 1, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(2, 10, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(3, 11, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(4, 12, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(5, 13, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(6, 14, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(7, 15, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(8, 16, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(9, 17, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(10, 18, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(11, 19, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(12, 20, NULL, 'Aceptado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(13, 9, NULL, 'Rechazado', 'Registro inicial importado desde respaldo histórico', NULL, '2026-12-09 01:15:31'),
(16, 20, 'Aceptado', 'Aceptado', 'Dictamen histórico conservado', 1, '2026-12-09 03:23:35'),
(17, 20, 'Aceptado', 'Aceptado', 'Dictamen histórico conservado', 1, '2026-12-09 03:23:37'),
(18, 20, 'Aceptado', 'Aceptado', 'Dictamen histórico conservado', 1, '2026-12-09 03:23:38'),
(19, 19, 'Aceptado', 'Aceptado', 'Dictamen histórico conservado', 1, '2026-12-09 03:23:41'),
(20, 9, 'Rechazado', 'Aceptado', 'Corregido: aspirante rechazado no debe figurar como alumno', 1, '2026-12-09 03:23:45'),
(21, 20, 'Aceptado', 'Aceptado', 'Dictamen histórico conservado', 1, '2026-12-09 03:26:36'),
(22, 20, 'Aceptado', 'Aceptado', 'Dictamen histórico conservado', 1, '2026-12-09 04:05:30'),
(23, 21, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-05-12 16:15:00'),
(24, 22, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-05-24 20:30:00'),
(25, 23, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-06-08 15:20:00'),
(26, 24, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-06-19 22:45:00'),
(27, 25, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-07-04 17:10:00'),
(28, 26, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-07-22 19:05:00'),
(29, 27, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-08-11 21:50:00'),
(30, 28, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-08-27 18:00:00'),
(31, 29, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-09-10 16:40:00'),
(32, 30, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-09-25 23:15:00'),
(33, 31, NULL, 'Rechazado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-10-05 15:30:00'),
(34, 32, NULL, 'Rechazado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-10-18 17:25:00'),
(35, 33, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-03 20:10:00'),
(36, 34, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-14 22:00:00'),
(37, 35, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-28 16:05:00'),
(38, 36, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-05-09 14:45:00'),
(39, 37, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-05-29 18:20:00'),
(40, 38, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-06-14 16:10:00'),
(41, 39, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-06-26 21:35:00'),
(42, 40, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-07-09 15:50:00'),
(43, 41, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-07-29 20:15:00'),
(44, 42, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-08-06 17:40:00'),
(45, 43, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-08-21 22:10:00'),
(46, 44, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-09-07 19:25:00'),
(47, 45, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-09-29 16:00:00'),
(48, 46, NULL, 'Rechazado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-10-09 18:50:00'),
(49, 47, NULL, 'Rechazado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-10-23 21:10:00'),
(50, 48, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-06 15:15:00'),
(51, 49, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-18 19:45:00'),
(52, 50, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-29 23:05:00'),
(53, 51, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-05-15 17:30:00'),
(54, 52, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-05-31 22:00:00'),
(55, 53, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-06-11 14:55:00'),
(56, 54, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-06-28 19:40:00'),
(57, 55, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-07-12 16:20:00'),
(58, 56, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-07-30 21:05:00'),
(59, 57, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-08-09 15:40:00'),
(60, 58, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-08-25 20:50:00'),
(61, 59, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-09-14 18:15:00'),
(62, 60, NULL, 'Aceptado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-09-27 22:30:00'),
(63, 61, NULL, 'Rechazado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-10-12 16:05:00'),
(64, 62, NULL, 'Rechazado', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-10-26 20:20:00'),
(65, 63, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-08 17:15:00'),
(66, 64, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-19 21:40:00'),
(67, 65, NULL, 'Pendiente', 'Carga de datos de prueba para BI y control escolar', NULL, '2026-11-30 15:50:00'),
(86, 65, 'Pendiente', 'Aceptado', 'Solicitud registrada', 1, '2026-12-09 15:11:23'),
(87, 50, 'Pendiente', 'Aceptado', 'En espera de dictamen', 1, '2026-12-09 15:11:24'),
(88, 35, 'Pendiente', 'Aceptado', 'Solicitud reciente', 1, '2026-12-09 15:11:36'),
(89, 64, 'Pendiente', 'Aceptado', 'Pendiente de revisión', 1, '2026-12-09 15:11:38');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarios`
--

CREATE TABLE `horarios` (
  `id` int(11) NOT NULL,
  `grupo_id` int(11) NOT NULL,
  `dia_semana` enum('Lunes','Martes','Miércoles','Jueves','Viernes','Sábado') NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `aula` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `horarios`
--

INSERT INTO `horarios` (`id`, `grupo_id`, `dia_semana`, `hora_inicio`, `hora_fin`, `aula`) VALUES
(2, 1, 'Lunes', '10:00:00', '11:00:00', 'Salon 3'),
(3, 2, 'Martes', '09:00:00', '10:00:00', 'Salon 3'),
(4, 3, 'Martes', '13:00:00', '14:00:00', 'Salon 7'),
(5, 4, 'Viernes', '10:00:00', '11:00:00', 'Salon 2'),
(6, 5, 'Jueves', '09:00:00', '11:00:00', 'Salon 2'),
(7, 6, 'Martes', '09:00:00', '10:00:00', 'Edificio C-106'),
(8, 7, 'Miércoles', '11:00:00', '12:00:00', 'Edificio D-107'),
(9, 8, 'Jueves', '13:00:00', '14:00:00', 'Edificio A-108'),
(10, 9, 'Viernes', '15:00:00', '16:00:00', 'Edificio B-109'),
(11, 10, 'Lunes', '07:00:00', '08:00:00', 'Edificio C-110'),
(12, 11, 'Martes', '09:00:00', '10:00:00', 'Edificio D-111'),
(13, 12, 'Miércoles', '11:00:00', '12:00:00', 'Edificio A-112'),
(14, 13, 'Jueves', '13:00:00', '14:00:00', 'Edificio B-113'),
(15, 14, 'Viernes', '15:00:00', '16:00:00', 'Edificio C-114'),
(16, 15, 'Lunes', '07:00:00', '08:00:00', 'Edificio D-115'),
(17, 16, 'Martes', '09:00:00', '10:00:00', 'Edificio A-116'),
(18, 17, 'Miércoles', '11:00:00', '12:00:00', 'Edificio B-117'),
(19, 18, 'Jueves', '13:00:00', '14:00:00', 'Edificio C-118'),
(20, 19, 'Viernes', '15:00:00', '16:00:00', 'Edificio D-119'),
(21, 20, 'Lunes', '07:00:00', '08:00:00', 'Edificio A-120'),
(22, 21, 'Martes', '09:00:00', '10:00:00', 'Edificio B-121'),
(23, 22, 'Miércoles', '11:00:00', '12:00:00', 'Edificio C-122'),
(24, 23, 'Jueves', '13:00:00', '14:00:00', 'Edificio D-123'),
(25, 24, 'Viernes', '15:00:00', '16:00:00', 'Edificio A-124'),
(26, 25, 'Lunes', '07:00:00', '08:00:00', 'Edificio B-100'),
(27, 26, 'Martes', '09:00:00', '10:00:00', 'Edificio C-101'),
(28, 27, 'Miércoles', '11:00:00', '12:00:00', 'Edificio D-102'),
(29, 28, 'Jueves', '13:00:00', '14:00:00', 'Edificio A-103'),
(30, 29, 'Viernes', '15:00:00', '16:00:00', 'Edificio B-104'),
(31, 30, 'Lunes', '07:00:00', '08:00:00', 'Edificio C-105'),
(32, 31, 'Martes', '09:00:00', '10:00:00', 'Edificio D-106'),
(33, 32, 'Miércoles', '11:00:00', '12:00:00', 'Edificio A-107'),
(34, 33, 'Jueves', '13:00:00', '14:00:00', 'Edificio B-108'),
(35, 34, 'Viernes', '15:00:00', '16:00:00', 'Edificio C-109'),
(36, 35, 'Lunes', '07:00:00', '08:00:00', 'Edificio D-110'),
(37, 36, 'Martes', '09:00:00', '10:00:00', 'Edificio A-111'),
(38, 37, 'Miércoles', '11:00:00', '12:00:00', 'Edificio B-112'),
(39, 38, 'Jueves', '13:00:00', '14:00:00', 'Edificio C-113'),
(40, 39, 'Viernes', '15:00:00', '16:00:00', 'Edificio D-114'),
(41, 40, 'Lunes', '07:00:00', '08:00:00', 'Edificio A-115'),
(42, 41, 'Martes', '09:00:00', '10:00:00', 'Edificio B-116'),
(43, 42, 'Miércoles', '11:00:00', '12:00:00', 'Edificio C-117'),
(44, 43, 'Jueves', '13:00:00', '14:00:00', 'Edificio D-118'),
(45, 44, 'Viernes', '15:00:00', '16:00:00', 'Edificio A-119'),
(46, 45, 'Lunes', '07:00:00', '08:00:00', 'Edificio B-120'),
(47, 46, 'Martes', '09:00:00', '10:00:00', 'Edificio C-121'),
(48, 47, 'Miércoles', '11:00:00', '12:00:00', 'Edificio D-122'),
(49, 48, 'Jueves', '13:00:00', '14:00:00', 'Edificio A-123'),
(50, 49, 'Viernes', '15:00:00', '16:00:00', 'Edificio B-124'),
(51, 50, 'Lunes', '07:00:00', '08:00:00', 'Edificio C-100'),
(52, 51, 'Martes', '09:00:00', '10:00:00', 'Edificio D-101'),
(53, 52, 'Miércoles', '11:00:00', '12:00:00', 'Edificio A-102'),
(54, 53, 'Jueves', '13:00:00', '14:00:00', 'Edificio B-103'),
(55, 54, 'Viernes', '15:00:00', '16:00:00', 'Edificio C-104'),
(56, 55, 'Lunes', '07:00:00', '08:00:00', 'Edificio D-105'),
(57, 56, 'Martes', '09:00:00', '10:00:00', 'Edificio A-106'),
(58, 57, 'Miércoles', '11:00:00', '12:00:00', 'Edificio B-107'),
(59, 58, 'Jueves', '13:00:00', '14:00:00', 'Edificio C-108'),
(60, 59, 'Viernes', '15:00:00', '16:00:00', 'Edificio D-109'),
(61, 60, 'Lunes', '07:00:00', '08:00:00', 'Edificio A-110'),
(62, 61, 'Martes', '09:00:00', '10:00:00', 'Edificio B-111'),
(63, 62, 'Miércoles', '11:00:00', '12:00:00', 'Edificio C-112'),
(64, 63, 'Jueves', '13:00:00', '14:00:00', 'Edificio D-113'),
(65, 64, 'Viernes', '15:00:00', '16:00:00', 'Edificio A-114'),
(66, 65, 'Lunes', '07:00:00', '08:00:00', 'Edificio B-115'),
(67, 66, 'Martes', '09:00:00', '10:00:00', 'Edificio C-116'),
(68, 67, 'Miércoles', '11:00:00', '12:00:00', 'Edificio D-117'),
(69, 68, 'Jueves', '13:00:00', '14:00:00', 'Edificio A-118'),
(70, 69, 'Viernes', '15:00:00', '16:00:00', 'Edificio B-119'),
(71, 70, 'Lunes', '07:00:00', '08:00:00', 'Edificio C-120'),
(72, 71, 'Martes', '09:00:00', '10:00:00', 'Edificio D-121'),
(73, 72, 'Miércoles', '11:00:00', '12:00:00', 'Edificio A-122'),
(74, 73, 'Jueves', '13:00:00', '14:00:00', 'Edificio B-123'),
(75, 74, 'Viernes', '15:00:00', '16:00:00', 'Edificio C-124'),
(76, 75, 'Lunes', '07:00:00', '08:00:00', 'Edificio D-100'),
(77, 76, 'Martes', '09:00:00', '10:00:00', 'Edificio A-101'),
(78, 77, 'Miércoles', '11:00:00', '12:00:00', 'Edificio B-102'),
(79, 78, 'Jueves', '13:00:00', '14:00:00', 'Edificio C-103'),
(80, 79, 'Viernes', '15:00:00', '16:00:00', 'Edificio D-104'),
(81, 80, 'Lunes', '07:00:00', '08:00:00', 'Edificio A-105');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materias`
--

CREATE TABLE `materias` (
  `id` int(11) NOT NULL,
  `programa_id` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `semestre` int(11) NOT NULL,
  `creditos` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `materias`
--

INSERT INTO `materias` (`id`, `programa_id`, `nombre`, `semestre`, `creditos`) VALUES
(1, 1, 'Programación', 1, 8),
(2, 1, 'Bases de Datos', 1, 8),
(3, 2, 'Química General', 1, 6),
(4, 3, 'Fundamentos de Logística y Cadena de Suministro', 1, 8),
(5, 4, 'Cálculo Diferencial', 1, 10),
(101, 1, 'Matemáticas Discretas', 2, 7),
(102, 1, 'Arquitectura de Computadoras', 2, 8),
(103, 1, 'Estructura de Datos', 3, 8),
(104, 1, 'Programación Orientada a Objetos', 3, 8),
(105, 1, 'Sistemas Operativos', 4, 8),
(106, 1, 'Redes de Computadoras', 4, 8),
(107, 1, 'Ingeniería de Software', 5, 7),
(108, 1, 'Análisis y Diseño de Algoritmos', 5, 8),
(109, 1, 'Programación Web', 6, 8),
(110, 1, 'Administración de Bases de Datos', 6, 7),
(111, 1, 'Desarrollo de Aplicaciones Móviles', 7, 8),
(112, 1, 'Sistemas Distribuidos', 7, 7),
(113, 1, 'Seguridad Informática', 8, 7),
(114, 1, 'Inteligencia Artificial', 8, 8),
(115, 1, 'Virtualización y Computación en la Nube', 9, 8),
(116, 1, 'Minería de Datos e Inteligencia de Negocios', 9, 7),
(117, 1, 'Gestión de Proyectos de TI', 10, 6),
(118, 1, 'Seminario de Titulación en Sistemas', 10, 6),
(201, 2, 'Biología Celular', 1, 7),
(202, 2, 'Química Orgánica', 2, 7),
(203, 2, 'Matemáticas Aplicadas a la Biotecnología', 2, 7),
(204, 2, 'Bioquímica Estructural', 3, 8),
(205, 2, 'Microbiología General', 3, 8),
(206, 2, 'Termodinámica Aplicada', 4, 7),
(207, 2, 'Genética Molecular', 4, 8),
(208, 2, 'Bioquímica Metabólica', 5, 8),
(209, 2, 'Fisiología Microbiana', 5, 7),
(210, 2, 'Biología Molecular', 6, 8),
(211, 2, 'Cinética Química y Enzimática', 6, 7),
(212, 2, 'Ingeniería de Bioprocesos', 7, 8),
(213, 2, 'Cultivo Celular y de Tejidos', 7, 7),
(214, 2, 'Biotecnología Ambiental', 8, 7),
(215, 2, 'Biotecnología Alimentaria', 8, 7),
(216, 2, 'Biotecnología Industrial y Farmacéutica', 9, 8),
(217, 2, 'Bioética y Legislación Biotecnológica', 9, 6),
(218, 2, 'Formulación y Evaluación de Bioproyectos', 10, 6),
(219, 2, 'Estadía y Proyecto Biotecnológico', 10, 6),
(301, 3, 'Álgebra y Cálculo Aplicado', 1, 7),
(302, 3, 'Geografía Económica y Rutas de Transporte', 2, 6),
(303, 3, 'Contabilidad y Costos Logísticos', 2, 7),
(304, 3, 'Estadística Aplicada a la Logística', 3, 7),
(305, 3, 'Administración de Almacenes e Inventarios', 3, 8),
(306, 3, 'Transporte Terrestre de Carga', 4, 8),
(307, 3, 'Investigación de Operaciones', 4, 8),
(308, 3, 'Transporte Marítimo y Aéreo', 5, 7),
(309, 3, 'Diseño de Redes de Distribución', 5, 8),
(310, 3, 'Comercio Internacional y Legislación Aduanera', 6, 8),
(311, 3, 'Modelado y Simulación de Sistemas Logísticos', 6, 7),
(312, 3, 'Logística Inversa y Sustentabilidad', 7, 7),
(313, 3, 'Seguridad en el Transporte y Gestión de Riesgos', 7, 7),
(314, 3, 'Tecnologías de Información en la Cadena de Suministro', 8, 7),
(315, 3, 'Planeación Maestra de la Producción y Operaciones', 8, 8),
(316, 3, 'Gestión de Centros de Distribución', 9, 7),
(317, 3, 'Evaluación Económica de Proyectos Logísticos', 9, 6),
(318, 3, 'Estrategia Global de Cadena de Suministro', 10, 6),
(319, 3, 'Proyecto Integrador de Logística y Transporte', 10, 6),
(401, 4, 'Fundamentos de Administración', 1, 7),
(402, 4, 'Contabilidad Financiera', 2, 8),
(403, 4, 'Microeconomía', 2, 7),
(404, 4, 'Macroeconomía', 3, 7),
(405, 4, 'Derecho Corporativo y Laboral', 3, 6),
(406, 4, 'Estadística Empresarial', 4, 7),
(407, 4, 'Contabilidad Administrativa y de Costos', 4, 7),
(408, 4, 'Mercadotecnia Estratégica', 5, 8),
(409, 4, 'Comportamiento Organizacional', 5, 7),
(410, 4, 'Gestión del Capital Humano', 6, 7),
(411, 4, 'Finanzas Corporativas', 6, 8),
(412, 4, 'Investigación de Mercados', 7, 7),
(413, 4, 'Administración de Operaciones y Calidad', 7, 7),
(414, 4, 'Presupuestos y Control Financiero', 8, 7),
(415, 4, 'Emprendimiento e Innovación Empresarial', 8, 7),
(416, 4, 'Planeación Estratégica', 9, 7),
(417, 4, 'Ética Empresarial y Responsabilidad Social', 9, 6),
(418, 4, 'Consultoría y Diagnóstico Organizacional', 10, 6),
(419, 4, 'Proyecto de Gestión Empresarial', 10, 6);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `matriculas`
--

CREATE TABLE `matriculas` (
  `id` int(11) NOT NULL,
  `alumno_id` int(11) NOT NULL,
  `periodo_id` int(11) NOT NULL,
  `periodo` varchar(25) NOT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `matriculas`
--

INSERT INTO `matriculas` (`id`, `alumno_id`, `periodo_id`, `periodo`, `fecha_registro`) VALUES
(9, 13, 2, '2026-2', '2026-07-16 17:01:55'),
(10, 14, 2, '2026-2', '2026-07-16 18:10:51'),
(11, 15, 2, '2026-2', '2026-07-16 18:38:57'),
(12, 16, 2, '2026-2', '2026-07-16 18:46:32'),
(13, 17, 2, '2026-2', '2026-07-16 18:52:33'),
(14, 18, 2, '2026-2', '2026-07-17 16:29:46'),
(15, 19, 2, '2026-2', '2026-07-17 17:12:33'),
(16, 20, 2, '2026-2', '2026-07-17 17:31:09'),
(17, 21, 2, '2026-2', '2026-07-17 17:40:42'),
(18, 22, 2, '2026-2', '2026-07-17 18:15:20'),
(19, 24, 2, '2026-2', '2026-12-09 03:25:51'),
(20, 25, 2, '2026-2', '2026-05-17 16:15:00'),
(21, 26, 3, '2026-3', '2026-05-29 20:30:00'),
(22, 27, 1, '2026-1', '2026-06-13 15:20:00'),
(23, 28, 2, '2026-2', '2026-06-24 22:45:00'),
(24, 29, 3, '2026-3', '2026-07-09 17:10:00'),
(25, 30, 1, '2026-1', '2026-07-27 19:05:00'),
(26, 31, 2, '2026-2', '2026-08-16 21:50:00'),
(27, 32, 3, '2026-3', '2026-09-01 18:00:00'),
(28, 33, 1, '2026-1', '2026-09-15 16:40:00'),
(29, 34, 2, '2026-2', '2026-09-30 23:15:00'),
(30, 35, 3, '2026-3', '2026-05-14 14:45:00'),
(31, 36, 1, '2026-1', '2026-06-03 18:20:00'),
(32, 37, 2, '2026-2', '2026-06-19 16:10:00'),
(33, 38, 3, '2026-3', '2026-07-01 21:35:00'),
(34, 39, 1, '2026-1', '2026-07-14 15:50:00'),
(35, 40, 2, '2026-2', '2026-08-03 20:15:00'),
(36, 41, 3, '2026-3', '2026-08-11 17:40:00'),
(37, 42, 1, '2026-1', '2026-08-26 22:10:00'),
(38, 43, 2, '2026-2', '2026-09-12 19:25:00'),
(39, 44, 3, '2026-3', '2026-10-04 16:00:00'),
(40, 45, 1, '2026-1', '2026-05-20 17:30:00'),
(41, 46, 2, '2026-2', '2026-06-05 22:00:00'),
(42, 47, 3, '2026-3', '2026-06-16 14:55:00'),
(43, 48, 1, '2026-1', '2026-07-03 19:40:00'),
(44, 49, 2, '2026-2', '2026-07-17 16:20:00'),
(45, 50, 3, '2026-3', '2026-08-04 21:05:00'),
(46, 51, 1, '2026-1', '2026-08-14 15:40:00'),
(47, 52, 2, '2026-2', '2026-08-30 20:50:00'),
(48, 53, 3, '2026-3', '2026-09-19 18:15:00'),
(49, 54, 1, '2026-1', '2026-10-02 22:30:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `matricula_detalle`
--

CREATE TABLE `matricula_detalle` (
  `id` int(11) NOT NULL,
  `matricula_id` int(11) NOT NULL,
  `grupo_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `matricula_detalle`
--

INSERT INTO `matricula_detalle` (`id`, `matricula_id`, `grupo_id`) VALUES
(5, 9, 2),
(6, 10, 1),
(7, 11, 1),
(8, 12, 2),
(9, 13, 2),
(10, 14, 1),
(11, 15, 2),
(12, 16, 2),
(13, 17, 2),
(14, 18, 1),
(16, 19, 1),
(15, 19, 2),
(17, 20, 3),
(48, 20, 24),
(18, 21, 3),
(49, 21, 24),
(19, 22, 3),
(50, 22, 24),
(20, 23, 3),
(51, 23, 24),
(21, 24, 3),
(52, 24, 24),
(22, 25, 3),
(53, 25, 24),
(23, 26, 3),
(54, 26, 24),
(24, 27, 3),
(55, 27, 24),
(25, 28, 3),
(56, 28, 24),
(26, 29, 3),
(57, 29, 24),
(27, 30, 4),
(58, 30, 43),
(28, 31, 4),
(59, 31, 43),
(29, 32, 4),
(60, 32, 43),
(30, 33, 4),
(61, 33, 43),
(31, 34, 4),
(62, 34, 43),
(32, 35, 4),
(63, 35, 43),
(33, 36, 4),
(64, 36, 43),
(34, 37, 4),
(65, 37, 43),
(35, 38, 4),
(66, 38, 43),
(36, 39, 4),
(67, 39, 43),
(37, 40, 5),
(68, 40, 62),
(38, 41, 5),
(69, 41, 62),
(39, 42, 5),
(70, 42, 62),
(40, 43, 5),
(71, 43, 62),
(41, 44, 5),
(72, 44, 62),
(42, 45, 5),
(73, 45, 62),
(43, 46, 5),
(74, 46, 62),
(44, 47, 5),
(75, 47, 62),
(45, 48, 5),
(76, 48, 62),
(46, 49, 5),
(77, 49, 62);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `periodos_academicos`
--

CREATE TABLE `periodos_academicos` (
  `id` int(11) NOT NULL,
  `clave` varchar(25) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 0,
  `inscripciones_abiertas` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `periodos_academicos`
--

INSERT INTO `periodos_academicos` (`id`, `clave`, `nombre`, `fecha_inicio`, `fecha_fin`, `activo`, `inscripciones_abiertas`) VALUES
(1, '2026-1', 'Cuatrimestre Enero - Abril 2026', '2026-01-05', '2026-04-24', 0, 0),
(2, '2026-2', 'Cuatrimestre Mayo - Agosto 2026', '2026-05-04', '2026-08-28', 1, 1),
(3, '2026-3', 'Cuatrimestre Septiembre - Diciembre 2026', '2026-09-07', '2026-12-18', 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `prerrequisitos`
--

CREATE TABLE `prerrequisitos` (
  `id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `prerrequisito_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `programas`
--

CREATE TABLE `programas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `duracion_cuatrimestres` int(11) NOT NULL DEFAULT 10,
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `programas`
--

INSERT INTO `programas` (`id`, `nombre`, `duracion_cuatrimestres`, `activo`) VALUES
(1, 'Ingeniería en Sistemas Computacionales', 10, 1),
(2, 'Ingeniería en Biotecnología', 10, 1),
(3, 'Ingeniería en Logística y Transporte', 10, 1),
(4, 'Administración y Gestión Empresarial', 10, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `email` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` enum('admin','alumno') NOT NULL DEFAULT 'alumno',
  `alumno_id` int(11) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `ultimo_acceso` timestamp NULL DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `email`, `password_hash`, `rol`, `alumno_id`, `activo`, `ultimo_acceso`, `creado_en`) VALUES
(1, 'johann.2023110069@metropoli.edu.mx', '$2b$12$QWAx5OMTRZ6mH1ugQnUTB.3gzFBRIK9aJsfJfzJtq/ECf5vSugmeS', 'admin', NULL, 1, '2026-12-14 02:17:46', '2026-12-09 01:16:31'),
(2, 'jorchupmp@gmail.com', '$2b$12$qSTGuWzAXVWss3sY3l1x6uS6DOK7lze0CaAABJzpqYZwqb8wmeM2S', 'alumno', 24, 1, '2026-12-09 03:25:27', '2026-12-09 03:25:22');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_alumnos_matricula` (`matricula`),
  ADD UNIQUE KEY `uq_alumnos_aspirante` (`aspirante_id`),
  ADD KEY `idx_alumnos_programa` (`programa_id`);

--
-- Indices de la tabla `aspirantes`
--
ALTER TABLE `aspirantes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_aspirantes_email` (`email`),
  ADD KEY `idx_aspirantes_programa` (`programa_id`),
  ADD KEY `idx_aspirantes_estatus` (`estatus`),
  ADD KEY `idx_aspirantes_fecha` (`fecha_postulacion`);

--
-- Indices de la tabla `documentos`
--
ALTER TABLE `documentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_documentos_aspirante` (`aspirante_id`),
  ADD KEY `idx_documentos_estatus` (`estatus`);

--
-- Indices de la tabla `grupos`
--
ALTER TABLE `grupos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_grupos_materia_nombre` (`materia_id`,`nombre`),
  ADD KEY `idx_grupos_materia` (`materia_id`);

--
-- Indices de la tabla `historial_estatus_admision`
--
ALTER TABLE `historial_estatus_admision`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_historial_aspirante` (`aspirante_id`),
  ADD KEY `fk_historial_usuario` (`cambiado_por_usuario_id`);

--
-- Indices de la tabla `horarios`
--
ALTER TABLE `horarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_horarios_grupo` (`grupo_id`),
  ADD KEY `idx_horarios_dia_hora` (`dia_semana`,`hora_inicio`,`hora_fin`);

--
-- Indices de la tabla `materias`
--
ALTER TABLE `materias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_materias_programa_nombre` (`programa_id`,`nombre`),
  ADD KEY `idx_materias_programa_cuatri` (`programa_id`,`semestre`);

--
-- Indices de la tabla `matriculas`
--
ALTER TABLE `matriculas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_matriculas_alumno_periodo` (`alumno_id`,`periodo_id`),
  ADD KEY `idx_matriculas_alumno` (`alumno_id`),
  ADD KEY `idx_matriculas_periodo_id` (`periodo_id`);

--
-- Indices de la tabla `matricula_detalle`
--
ALTER TABLE `matricula_detalle`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_matricula_grupo` (`matricula_id`,`grupo_id`),
  ADD KEY `idx_detalle_matricula` (`matricula_id`),
  ADD KEY `idx_detalle_grupo` (`grupo_id`);

--
-- Indices de la tabla `periodos_academicos`
--
ALTER TABLE `periodos_academicos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_periodos_clave` (`clave`),
  ADD KEY `idx_periodos_activo` (`activo`,`inscripciones_abiertas`);

--
-- Indices de la tabla `prerrequisitos`
--
ALTER TABLE `prerrequisitos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_prerrequisito_par` (`materia_id`,`prerrequisito_id`),
  ADD KEY `idx_prerreq_materia` (`materia_id`),
  ADD KEY `idx_prerreq_padre` (`prerrequisito_id`);

--
-- Indices de la tabla `programas`
--
ALTER TABLE `programas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_programas_nombre` (`nombre`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_usuarios_email` (`email`),
  ADD UNIQUE KEY `uq_usuarios_alumno` (`alumno_id`),
  ADD KEY `idx_usuarios_rol` (`rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT de la tabla `aspirantes`
--
ALTER TABLE `aspirantes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=242;

--
-- AUTO_INCREMENT de la tabla `documentos`
--
ALTER TABLE `documentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `grupos`
--
ALTER TABLE `grupos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT de la tabla `historial_estatus_admision`
--
ALTER TABLE `historial_estatus_admision`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT de la tabla `horarios`
--
ALTER TABLE `horarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT de la tabla `materias`
--
ALTER TABLE `materias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=500;

--
-- AUTO_INCREMENT de la tabla `matriculas`
--
ALTER TABLE `matriculas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT de la tabla `matricula_detalle`
--
ALTER TABLE `matricula_detalle`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT de la tabla `periodos_academicos`
--
ALTER TABLE `periodos_academicos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `prerrequisitos`
--
ALTER TABLE `prerrequisitos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `programas`
--
ALTER TABLE `programas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alumnos`
--
ALTER TABLE `alumnos`
  ADD CONSTRAINT `fk_alumnos_aspirante` FOREIGN KEY (`aspirante_id`) REFERENCES `aspirantes` (`id`),
  ADD CONSTRAINT `fk_alumnos_programa` FOREIGN KEY (`programa_id`) REFERENCES `programas` (`id`);

--
-- Filtros para la tabla `aspirantes`
--
ALTER TABLE `aspirantes`
  ADD CONSTRAINT `fk_aspirantes_programa` FOREIGN KEY (`programa_id`) REFERENCES `programas` (`id`);

--
-- Filtros para la tabla `documentos`
--
ALTER TABLE `documentos`
  ADD CONSTRAINT `fk_documentos_aspirante` FOREIGN KEY (`aspirante_id`) REFERENCES `aspirantes` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `grupos`
--
ALTER TABLE `grupos`
  ADD CONSTRAINT `fk_grupos_materia` FOREIGN KEY (`materia_id`) REFERENCES `materias` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `historial_estatus_admision`
--
ALTER TABLE `historial_estatus_admision`
  ADD CONSTRAINT `fk_historial_aspirante` FOREIGN KEY (`aspirante_id`) REFERENCES `aspirantes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_historial_usuario` FOREIGN KEY (`cambiado_por_usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL;

--
-- Filtros para la tabla `horarios`
--
ALTER TABLE `horarios`
  ADD CONSTRAINT `fk_horarios_grupo` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `materias`
--
ALTER TABLE `materias`
  ADD CONSTRAINT `fk_materias_programa` FOREIGN KEY (`programa_id`) REFERENCES `programas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `matriculas`
--
ALTER TABLE `matriculas`
  ADD CONSTRAINT `fk_matriculas_alumno` FOREIGN KEY (`alumno_id`) REFERENCES `alumnos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_matriculas_periodo` FOREIGN KEY (`periodo_id`) REFERENCES `periodos_academicos` (`id`);

--
-- Filtros para la tabla `matricula_detalle`
--
ALTER TABLE `matricula_detalle`
  ADD CONSTRAINT `fk_detalle_grupo` FOREIGN KEY (`grupo_id`) REFERENCES `grupos` (`id`),
  ADD CONSTRAINT `fk_detalle_matricula` FOREIGN KEY (`matricula_id`) REFERENCES `matriculas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `prerrequisitos`
--
ALTER TABLE `prerrequisitos`
  ADD CONSTRAINT `fk_prerreq_materia` FOREIGN KEY (`materia_id`) REFERENCES `materias` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_prerreq_padre` FOREIGN KEY (`prerrequisito_id`) REFERENCES `materias` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `fk_usuarios_alumno_id` FOREIGN KEY (`alumno_id`) REFERENCES `alumnos` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
