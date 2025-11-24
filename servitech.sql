-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-11-2025 a las 15:02:14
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
-- Base de datos: `servitech`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `administrador`
--

CREATE TABLE `administrador` (
  `id` varchar(36) NOT NULL,
  `nivelAcceso` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `administrador`
--

INSERT INTO `administrador` (`id`, `nivelAcceso`) VALUES
('U009', 2),
('U010', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `id` varchar(36) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`id`, `direccion`) VALUES
('U001', 'Cra 10 #45-23, Bogotá'),
('U002', 'Cl 56 #12-80, Medellín'),
('U003', 'Av 30 #20-15, Cali'),
('U004', 'Cl 72 #8-33, Barranquilla'),
('U005', 'Cra 15 #45-60, Bucaramanga');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `id` varchar(36) NOT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `estadoPago` varchar(50) DEFAULT NULL,
  `idInforme` varchar(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`id`, `total`, `estadoPago`, `idInforme`) VALUES
('F001', 250000.00, 'Pagado', 'IT001'),
('F002', 120000.00, 'Pendiente', 'IT002'),
('F003', 180000.00, 'Pagado', 'IT003'),
('F004', 200000.00, 'Pagado', 'IT004'),
('F005', 95000.00, 'Pendiente', 'IT005'),
('F006', 160000.00, 'Pagado', 'IT006'),
('F007', 130000.00, 'Pendiente', 'IT007'),
('F008', 210000.00, 'Pagado', 'IT008'),
('F009', 140000.00, 'Pendiente', 'IT009'),
('F010', 300000.00, 'Pagado', 'IT010');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informetecnico`
--

CREATE TABLE `informetecnico` (
  `id` varchar(36) NOT NULL,
  `diagnostico` text DEFAULT NULL,
  `solucion` text DEFAULT NULL,
  `repuestos` text DEFAULT NULL,
  `idServicio` varchar(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informetecnico`
--

INSERT INTO `informetecnico` (`id`, `diagnostico`, `solucion`, `repuestos`, `idServicio`) VALUES
('IT001', 'Compresor dañado', 'Cambio de compresor', 'Compresor LG 220V', 'ST001'),
('IT002', 'Cables sueltos', 'Reajuste de conexiones', 'Cableado eléctrico', 'ST002'),
('IT003', 'Fuga en codo PVC', 'Cambio de tubo', 'Codo PVC ½\"', 'ST003'),
('IT004', 'Falta gas refrigerante', 'Recarga de gas R410', 'Gas R410', 'ST004'),
('IT005', 'Interruptor dañado', 'Reemplazo por nuevo', 'Interruptor 10A', 'ST005'),
('IT006', 'Correa desgastada', 'Cambio de correa', 'Correa Whirlpool', 'ST006'),
('IT007', 'Toma sin tierra física', 'Instalación de toma a tierra', 'Cable cobre 12AWG', 'ST007'),
('IT008', 'Fuga en unión flexible', 'Sellado con teflón', 'Teflón industrial', 'ST008'),
('IT009', 'Ducha obstruida', 'Cambio de ducha', 'Ducha Corona', 'ST009'),
('IT010', 'Cortocircuito en tablero', 'Reemplazo de breaker', 'Breaker Siemens 20A', 'ST010');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `serviciotecnico`
--

CREATE TABLE `serviciotecnico` (
  `id` varchar(36) NOT NULL,
  `costo` decimal(10,2) DEFAULT NULL,
  `calificacion` int(11) DEFAULT NULL,
  `idSolicitud` varchar(36) NOT NULL,
  `fechaInicio` datetime DEFAULT current_timestamp(),
  `fechaFin` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `serviciotecnico`
--

INSERT INTO `serviciotecnico` (`id`, `costo`, `calificacion`, `idSolicitud`, `fechaInicio`, `fechaFin`) VALUES
('ST001', 250000.00, 5, 'S001', '2025-10-10 09:00:00', '2025-10-10 13:00:00'),
('ST002', 120000.00, 4, 'S002', '2025-10-12 10:00:00', '2025-10-12 11:30:00'),
('ST003', 180000.00, 5, 'S003', '2025-10-13 14:00:00', '2025-10-13 16:00:00'),
('ST004', 200000.00, 5, 'S004', '2025-10-14 09:30:00', '2025-10-14 13:00:00'),
('ST005', 95000.00, 4, 'S005', '2025-10-15 10:00:00', '2025-10-15 12:00:00'),
('ST006', 160000.00, 5, 'S006', '2025-10-16 08:30:00', '2025-10-16 11:30:00'),
('ST007', 130000.00, 3, 'S007', '2025-10-17 10:00:00', '2025-10-17 12:00:00'),
('ST008', 210000.00, 5, 'S008', '2025-10-18 14:00:00', '2025-10-18 16:00:00'),
('ST009', 140000.00, 4, 'S009', '2025-10-19 09:00:00', '2025-10-19 11:00:00'),
('ST010', 300000.00, 5, 'S010', '2025-10-20 08:00:00', '2025-10-20 12:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitudservicio`
--

CREATE TABLE `solicitudservicio` (
  `id` varchar(36) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `prioridad` varchar(50) DEFAULT NULL,
  `estado` varchar(50) DEFAULT NULL,
  `idCliente` varchar(36) NOT NULL,
  `idTecnico` varchar(36) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `solicitudservicio`
--

INSERT INTO `solicitudservicio` (`id`, `descripcion`, `prioridad`, `estado`, `idCliente`, `idTecnico`) VALUES
('S001', 'Reparación de nevera LG', 'Alta', 'Pendiente', 'U001', 'U006'),
('S002', 'Instalación de lámpara LED', 'Media', 'En proceso', 'U002', 'U007'),
('S003', 'Fuga en tubería de baño', 'Alta', 'Pendiente', 'U003', 'U008'),
('S004', 'Revisión de aire acondicionado', 'Baja', 'Finalizado', 'U001', 'U006'),
('S005', 'Cambio de interruptor', 'Media', 'Pendiente', 'U004', 'U007'),
('S006', 'Mantenimiento de lavadora', 'Media', 'En proceso', 'U002', 'U006'),
('S007', 'Instalación de toma eléctrica', 'Alta', 'Pendiente', 'U005', 'U007'),
('S008', 'Reparación de fuga en cocina', 'Alta', 'Pendiente', 'U004', 'U008'),
('S009', 'Cambio de ducha', 'Media', 'Pendiente', 'U003', 'U008'),
('S010', 'Revisión de cortocircuito', 'Urgente', 'Finalizado', 'U005', 'U007');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tecnico`
--

CREATE TABLE `tecnico` (
  `id` varchar(36) NOT NULL,
  `especialidad` varchar(100) DEFAULT NULL,
  `disponibilidad` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tecnico`
--

INSERT INTO `tecnico` (`id`, `especialidad`, `disponibilidad`) VALUES
('U006', 'Refrigeración', 1),
('U007', 'Electricidad', 1),
('U008', 'Fontanería', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` varchar(36) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `tipo` enum('Cliente','Tecnico','Administrador') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `nombre`, `email`, `telefono`, `tipo`) VALUES
('U001', 'Carlos Gómez', 'carlosgomez@mail.com', '3110000001', 'Cliente'),
('U002', 'María Torres', 'mariatorres@mail.com', '3110000002', 'Cliente'),
('U003', 'Luis Herrera', 'luisherrera@mail.com', '3110000003', 'Cliente'),
('U004', 'Sofía Díaz', 'sofiadiaz@mail.com', '3110000004', 'Cliente'),
('U005', 'Javier Rojas', 'javierrojas@mail.com', '3110000005', 'Cliente'),
('U006', 'Pedro Sánchez', 'pedrosanchez@mail.com', '3200000001', 'Tecnico'),
('U007', 'Ana Morales', 'anamorales@mail.com', '3200000002', 'Tecnico'),
('U008', 'José López', 'joselopez@mail.com', '3200000003', 'Tecnico'),
('U009', 'Laura Ruiz', 'lauraruiz@mail.com', '3200000004', 'Administrador'),
('U010', 'Andrés Peña', 'andrespena@mail.com', '3200000005', 'Administrador');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `administrador`
--
ALTER TABLE `administrador`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idInforme` (`idInforme`);

--
-- Indices de la tabla `informetecnico`
--
ALTER TABLE `informetecnico`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idServicio` (`idServicio`);

--
-- Indices de la tabla `serviciotecnico`
--
ALTER TABLE `serviciotecnico`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idSolicitud` (`idSolicitud`);

--
-- Indices de la tabla `solicitudservicio`
--
ALTER TABLE `solicitudservicio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idCliente` (`idCliente`),
  ADD KEY `idTecnico` (`idTecnico`);

--
-- Indices de la tabla `tecnico`
--
ALTER TABLE `tecnico`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `administrador`
--
ALTER TABLE `administrador`
  ADD CONSTRAINT `administrador_ibfk_1` FOREIGN KEY (`id`) REFERENCES `usuario` (`id`);

--
-- Filtros para la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD CONSTRAINT `cliente_ibfk_1` FOREIGN KEY (`id`) REFERENCES `usuario` (`id`);

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`idInforme`) REFERENCES `informetecnico` (`id`);

--
-- Filtros para la tabla `informetecnico`
--
ALTER TABLE `informetecnico`
  ADD CONSTRAINT `informetecnico_ibfk_1` FOREIGN KEY (`idServicio`) REFERENCES `serviciotecnico` (`id`);

--
-- Filtros para la tabla `serviciotecnico`
--
ALTER TABLE `serviciotecnico`
  ADD CONSTRAINT `serviciotecnico_ibfk_1` FOREIGN KEY (`idSolicitud`) REFERENCES `solicitudservicio` (`id`);

--
-- Filtros para la tabla `solicitudservicio`
--
ALTER TABLE `solicitudservicio`
  ADD CONSTRAINT `solicitudservicio_ibfk_1` FOREIGN KEY (`idCliente`) REFERENCES `cliente` (`id`),
  ADD CONSTRAINT `solicitudservicio_ibfk_2` FOREIGN KEY (`idTecnico`) REFERENCES `tecnico` (`id`);

--
-- Filtros para la tabla `tecnico`
--
ALTER TABLE `tecnico`
  ADD CONSTRAINT `tecnico_ibfk_1` FOREIGN KEY (`id`) REFERENCES `usuario` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
