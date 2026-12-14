USE aprovecha;

-- 1. Insertar los establecimientos.

INSERT INTO Establecimiento (
    id, nombreComercio, direccion, telefono, descripcion
)
VALUES
    (1, 'Panadería Centro', 'Calle Ejemplo 10', '900000001', 'Pan y bollería'),
    (2, 'Cocina Barrio', 'Calle Ejemplo 20', '900000002', 'Comida preparada'),
    (3, 'Horno San Lorenzo', 'Calle Ejemplo 30', '900000003', 'Pan artesanal y bollería'),
    (4, 'Mercado Verde', 'Calle Ejemplo 40', '900000004', 'Fruta y productos variados'),
    (5, 'La Olla de Triana', 'Calle Ejemplo 50', '900000005', 'Platos caseros para llevar'),
    (6, 'Café Alameda', 'Calle Ejemplo 60', '900000006', 'Cafetería y repostería');


-- 2. Insertar los usuarios 

INSERT INTO Usuario (
    id, nombre, apellidos, correo, `contraseña`, rol, establecimientoId
)
VALUES
    (1, 'Carlos', 'Pérez', 'carlos@example.com', 'Brisa!47Olivo', 'CLIENTE', NULL),
    (2, 'Pablo', 'Martín', 'pablo@example.com', 'Trigo!82Nube', 'EMPLEADO', 1),
    (3, 'Eva', 'Ruiz', 'eva@example.com', 'Faro!36Canela', 'ADMINISTRADOR', NULL),
    (4, 'Ana', 'López', 'ana@example.com', 'Luna!59Menta', 'CLIENTE', NULL),
    (5, 'Marta', 'Gil', 'marta@example.com', 'Roble!24Arena', 'EMPLEADO', 2),
    (6, 'Lucía', 'Romero', 'lucia@example.com', 'Azahar!73Rio', 'CLIENTE', NULL),
    (7, 'Diego', 'Santos', 'diego@example.com', 'Naranjo!28Sol', 'CLIENTE', NULL),
    (8, 'Elena', 'Ruiz', 'elena@example.com', 'Monte!65Lirio', 'CLIENTE', NULL),
    (9, 'Hugo', 'Navarro', 'hugo@example.com', 'Cobre!41Rosa', 'CLIENTE', NULL),
    (10, 'Sara', 'Medina', 'sara@example.com', 'Cerezo!96Mar', 'CLIENTE', NULL),
    (11, 'Marcos', 'Díaz', 'marcos@example.com', 'Cedro!53Viento', 'CLIENTE', NULL),
    (12, 'Carmen', 'Vega', 'carmen@example.com', 'Duna!87Lavanda', 'CLIENTE', NULL),
    (13, 'Javier', 'Ortega', 'javier@example.com', 'Pino!32Jazmin', 'CLIENTE', NULL),
    (14, 'Nuria', 'Molina', 'nuria@example.com', 'Perla!74Sauce', 'EMPLEADO', 3),
    (15, 'Álvaro', 'Torres', 'alvaro@example.com', 'Olas!19Laurel', 'EMPLEADO', 4),
    (16, 'Paula', 'Castro', 'paula@example.com', 'Nieve!68Hiedra', 'EMPLEADO', 5),
    (17, 'Miguel', 'Ramos', 'miguel@example.com', 'Coral!42Abeto', 'EMPLEADO', 6),
    (18, 'Laura', 'Moreno', 'laura@example.com', 'Vega!57Ciruela', 'EMPLEADO', 1),
    (19, 'David', 'Iglesias', 'david@example.com', 'Marea!84Nogal', 'ADMINISTRADOR', NULL);


-- 3. Insertar los packs.

INSERT INTO Pack (
    id, establecimientoId, nombre, descripcion, tipo,
    precioReferencia, precioConDescuento, fechaRecogida,
    horaInicioRecogida, horaFinRecogida, unidadesDisponibles
)
VALUES
    (1, 1, 'Pan', 'Dos barras de pan', 'Pan',
     6.00, 3.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '19:00', '20:00', 8),
    (2, 1, 'Bollería', 'Cuatro piezas', 'Bollería',
     8.00, 4.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '19:00', '20:00', 5),
    (3, 2, 'Comida', 'Ración de comida preparada', 'Plato del día',
     10.00, 5.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '20:00', '21:00', 1),
    (4, 1, 'Variado', 'Surtido de productos', 'Surtido',
     8.00, 4.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '19:00', '20:00', 0),
    (5, 1, 'Molletes', 'Cuatro molletes', 'Pan',
     7.00, 3.50, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '20:00', '21:00', 7),
    (6, 2, 'Arroz con verduras', 'Dos raciones de arroz', 'Arroces',
     12.00, 5.50, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '19:30', '20:30', 8),
    (7, 2, 'Crema de calabaza', 'Dos raciones de crema', 'Cremas',
     10.00, 4.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '20:00', '21:00', 5),
    (8, 3, 'Pan de semillas', 'Dos panes y un bollo', 'Pan',
     9.00, 4.50, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '18:30', '19:30', 10),
    (9, 3, 'Pack de repostería', 'Bizcocho y magdalenas', 'Repostería',
     11.00, 5.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '19:00', '20:00', 6),
    (10, 4, 'Cesta de fruta', 'Manzanas, peras y plátanos', 'Fruta',
     8.00, 3.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '18:00', '19:00', 8),
    (11, 4, 'Surtido vegetal', 'Verduras y un tarro de hummus', 'Verduras',
     12.00, 5.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '18:30', '19:30', 4),
    (12, 5, 'Pollo al horno', 'Pollo con patatas', 'Platos al horno',
     14.00, 6.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '20:00', '21:00', 7),
    (13, 5, 'Pasta al pesto', 'Dos raciones de pasta', 'Pasta',
     12.00, 5.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '20:30', '21:30', 5),
    (14, 6, 'Merienda dulce', 'Dos porciones de tarta', 'Tartas',
     9.00, 4.00, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '18:00', '19:00', 0),
    (15, 6, 'Desayuno para llevar', 'Tostadas y yogur', 'Desayunos',
     8.00, 3.50, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '19:00', '20:00', 0),
    (16, 6, 'Bizcocho y fruta', 'Dos porciones de bizcocho y fruta', 'Meriendas',
     10.00, 4.50, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '19:00', '20:00', 4);


-- 4. Insertar los alérgenos y asociarlos con los packs.

INSERT INTO Alergeno (id, nombre)
VALUES
    (1, 'Gluten'),
    (2, 'Leche'),
    (3, 'Huevo'),
    (4, 'Sésamo'),
    (5, 'Soja'),
    (6, 'Frutos de cáscara'),
    (7, 'Apio'),
    (8, 'Mostaza'),
    (9, 'Cacahuetes');

INSERT INTO PackAlergeno (packId, alergenoId)
VALUES
    (1, 1),
    (2, 1), (2, 2), (2, 3),
    (5, 1),
    (6, 5), (6, 7),
    (7, 2), (7, 7),
    (8, 1), (8, 4),
    (9, 1), (9, 2), (9, 3), (9, 6),
    (11, 4),
    (12, 8),
    (13, 1), (13, 2), (13, 6),
    (14, 1), (14, 2), (14, 3), (14, 9),
    (15, 1), (15, 2),
    (16, 1), (16, 2), (16, 3);


-- 5. Crear la tabla temporal para preparar las líneas de cada reserva.

CREATE TEMPORARY TABLE LineasPendientes (
    packId INT PRIMARY KEY,
    cantidad DECIMAL(20,8) NOT NULL
);


-- 6. Crear las reservas de prueba.


-- Carlos reserva pan y bollería. La reserva queda pendiente.
INSERT INTO LineasPendientes (packId, cantidad)
VALUES (1, 2), (2, 1);

CALL sp_confirmar_reserva(1, @r1);

-- Carlos hace otra reserva y la cancela.
INSERT INTO LineasPendientes (packId, cantidad)
VALUES (1, 1);

CALL sp_confirmar_reserva(1, @r2);
CALL sp_cancelar_reserva(1, @r2);

-- Ana recoge su reserva y publica una reseña.
INSERT INTO LineasPendientes (packId, cantidad)
VALUES (2, 1);

CALL sp_confirmar_reserva(4, @r3);
CALL sp_registrar_recogida(2, @r3, 1, 1);
CALL sp_publicar_resena(4, @r3, 5, 'Recogida rápida');

-- Reservas pendientes de Lucía, Diego y Elena.
INSERT INTO LineasPendientes (packId, cantidad)
VALUES (5, 2);

CALL sp_confirmar_reserva(6, @r6);

INSERT INTO LineasPendientes (packId, cantidad)
VALUES (6, 1), (7, 2);

CALL sp_confirmar_reserva(7, @r7);

INSERT INTO LineasPendientes (packId, cantidad)
VALUES (8, 2), (9, 1);

CALL sp_confirmar_reserva(8, @r8);

-- Reservas canceladas de Hugo y Sara.
INSERT INTO LineasPendientes (packId, cantidad)
VALUES (10, 2), (11, 1);

CALL sp_confirmar_reserva(9, @r9);
CALL sp_cancelar_reserva(9, @r9);

INSERT INTO LineasPendientes (packId, cantidad)
VALUES (12, 2);

CALL sp_confirmar_reserva(10, @r10);
CALL sp_cancelar_reserva(10, @r10);

-- Reservas recogidas y reseñadas por Marcos, Carmen y Javier.
INSERT INTO LineasPendientes (packId, cantidad)
VALUES (5, 1);

CALL sp_confirmar_reserva(11, @r11);
CALL sp_registrar_recogida(18, @r11, 1, 1);
CALL sp_publicar_resena(11, @r11, 4, 'Buen pan y recogida puntual');

INSERT INTO LineasPendientes (packId, cantidad)
VALUES (8, 1), (9, 2);

CALL sp_confirmar_reserva(12, @r12);
CALL sp_registrar_recogida(14, @r12, 1, 1);
CALL sp_publicar_resena(12, @r12, 5, 'El surtido estaba muy bien');

INSERT INTO LineasPendientes (packId, cantidad)
VALUES (12, 1), (13, 1);

CALL sp_confirmar_reserva(13, @r13);
CALL sp_registrar_recogida(16, @r13, 1, 1);
CALL sp_publicar_resena(
    13, @r13, 3, 'La comida estaba bien, pero tuve que esperar'
);
