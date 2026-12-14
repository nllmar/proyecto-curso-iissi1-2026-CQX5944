USE aprovecha;

-- 1. Función: calcular el importe total de una reserva.

DELIMITER //

CREATE OR REPLACE FUNCTION fn_importe_total(p_reserva INT)
RETURNS DECIMAL(38,2)
BEGIN
    DECLARE v_total DECIMAL(38,2);

    SELECT COALESCE(SUM(importeLinea), 0)
    INTO v_total
    FROM LineaReserva
    WHERE reservaId = p_reserva;

    RETURN v_total;
END //

DELIMITER ;

-- 2. Función: contar las reservas pendientes de un establecimiento.

DELIMITER //

CREATE OR REPLACE FUNCTION fn_total_reservas_pendientes(
    p_establecimiento INT
)
RETURNS INT
BEGIN
    DECLARE v_total INT;

    SELECT COUNT(*)
    INTO v_total
    FROM Reserva
    WHERE establecimientoId = p_establecimiento
      AND estado = 'PENDIENTE';

    RETURN v_total;
END //

DELIMITER ;

-- 3. Función: calcular el gasto total de un cliente en reservas recogidas.

DELIMITER //

CREATE OR REPLACE FUNCTION fn_gasto_total_cliente(p_cliente INT)
RETURNS DECIMAL(38,2)
BEGIN
    DECLARE v_total DECIMAL(38,2);

    SELECT COALESCE(SUM(l.importeLinea), 0)
    INTO v_total
    FROM Reserva r
    JOIN LineaReserva l ON l.reservaId = r.id
    WHERE r.clienteId = p_cliente
      AND r.estado = 'RECOGIDA';

    RETURN v_total;
END //

DELIMITER ;

-- 4. Función: calcular la valoración media de un establecimiento.

DELIMITER //

CREATE OR REPLACE FUNCTION fn_valoracion_media_establecimiento(
    p_establecimiento INT
)
RETURNS DECIMAL(4,2)
BEGIN
    DECLARE v_media DECIMAL(4,2);

    SELECT AVG(s.puntuacion)
    INTO v_media
    FROM `Reseña` s
    JOIN Reserva r ON r.id = s.reservaId
    WHERE r.establecimientoId = p_establecimiento;

    RETURN v_media;
END //

DELIMITER ;

-- 5. Función: comprobar si un pack se puede reservar.

DELIMITER //

CREATE OR REPLACE FUNCTION fn_pack_disponible(p_pack INT)
RETURNS BOOLEAN
BEGIN
    DECLARE v_disponible BOOLEAN;

    SELECT COUNT(*) > 0
    INTO v_disponible
    FROM Pack
    WHERE id = p_pack
      AND unidadesDisponibles > 0
      AND NOW() < TIMESTAMP(fechaRecogida, horaInicioRecogida);

    RETURN v_disponible;
END //

DELIMITER ;

-- 6. Función: calcular el ahorro por unidad de un pack.

DELIMITER //

CREATE OR REPLACE FUNCTION fn_ahorro_pack(p_pack INT)
RETURNS DECIMAL(10,2)
BEGIN
    DECLARE v_ahorro DECIMAL(10,2);

    SELECT precioReferencia - precioConDescuento
    INTO v_ahorro
    FROM Pack
    WHERE id = p_pack;

    RETURN v_ahorro;
END //

DELIMITER ;

-- 7. Función: contar las unidades de pack incluidas en una reserva.

DELIMITER //

CREATE OR REPLACE FUNCTION fn_total_unidades_reserva(p_reserva INT)
RETURNS BIGINT
BEGIN
    DECLARE v_total BIGINT;

    SELECT COALESCE(SUM(cantidadPack), 0)
    INTO v_total
    FROM LineaReserva
    WHERE reservaId = p_reserva;

    RETURN v_total;
END //

DELIMITER ;


USE aprovecha;

-- 1. Procedimiento: confirmar una reserva.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_confirmar_reserva(
    IN p_cliente INT,
    OUT p_reserva INT
)
BEGIN
    DECLARE v_validos INT;
    DECLARE v_tienda INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_reserva = NULL;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*), MIN(p.establecimientoId)
    INTO v_validos, v_tienda
    FROM LineasPendientes l
    JOIN Pack p ON p.id = l.packId
    WHERE l.cantidad > 0
      AND l.cantidad % 1 = 0
      AND p.unidadesDisponibles >= l.cantidad
      AND SYSDATE() < TIMESTAMP(p.fechaRecogida, p.horaInicioRecogida)
    HAVING COUNT(DISTINCT p.establecimientoId) = 1
       AND COUNT(DISTINCT p.fechaRecogida) = 1
    FOR UPDATE;

    IF v_validos IS NULL
       OR v_validos <> (SELECT COUNT(*) FROM LineasPendientes) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Comprueba los packs, las cantidades, el stock y la fecha';
    END IF;

    INSERT INTO Reserva (clienteId, establecimientoId)
    VALUES (p_cliente, v_tienda);

    SET p_reserva = LAST_INSERT_ID();

    INSERT INTO LineaReserva (reservaId, packId, cantidadPack, importeLinea)
    SELECT p_reserva, p.id, l.cantidad, l.cantidad * p.precioConDescuento
    FROM LineasPendientes l
    JOIN Pack p ON p.id = l.packId;

    UPDATE Pack p
    JOIN LineasPendientes l ON l.packId = p.id
    SET p.unidadesDisponibles = p.unidadesDisponibles - l.cantidad;

    DELETE FROM LineasPendientes;

    COMMIT;
END //

DELIMITER ;

-- 2. Procedimiento: cancelar una reserva pendiente y devolver el stock.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_cancelar_reserva(
    IN p_cliente INT,
    IN p_reserva INT
)
BEGIN
    DECLARE v_titular INT;
    DECLARE v_estado VARCHAR(10);
    DECLARE v_limite DATETIME;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT clienteId, estado
    INTO v_titular, v_estado
    FROM Reserva
    WHERE id = p_reserva
    FOR UPDATE;

    IF p_cliente IS NULL
       OR v_titular IS NULL
       OR v_titular <> p_cliente
       OR v_estado <> 'PENDIENTE' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Solo el titular puede cancelar una reserva pendiente';
    END IF;

    SELECT MIN(TIMESTAMP(p.fechaRecogida, p.horaInicioRecogida))
    INTO v_limite
    FROM LineaReserva l
    JOIN Pack p ON p.id = l.packId
    WHERE l.reservaId = p_reserva;

    IF v_limite IS NULL OR NOW(6) >= v_limite THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Plazo de cancelación cerrado';
    END IF;

    UPDATE Pack p
    JOIN LineaReserva l ON l.packId = p.id
    SET p.unidadesDisponibles = p.unidadesDisponibles + l.cantidadPack
    WHERE l.reservaId = p_reserva;

    IF SYSDATE(6) >= v_limite THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Plazo de cancelación cerrado';
    END IF;

    UPDATE Reserva
    SET estado = 'CANCELADA'
    WHERE id = p_reserva;

    COMMIT;
END //

DELIMITER ;

-- 3. Procedimiento: registrar la recogida de una reserva.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_registrar_recogida(
    IN p_empleado INT,
    IN p_reserva INT,
    IN p_entrega INT,
    IN p_cobro INT
)
BEGIN
    DECLARE v_negocio INT;
    DECLARE v_estado VARCHAR(10);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT establecimientoId, estado
    INTO v_negocio, v_estado
    FROM Reserva
    WHERE id = p_reserva
    FOR UPDATE;

    IF v_negocio IS NULL
       OR v_estado <> 'PENDIENTE'
       OR NOT (p_entrega <=> 1)
       OR NOT (p_cobro <=> 1)
       OR NOT EXISTS (
           SELECT 1
           FROM Usuario
           WHERE id = p_empleado
             AND rol = 'EMPLEADO'
             AND establecimientoId = v_negocio
       ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Recogida no autorizada o sin entrega y cobro';
    END IF;

    UPDATE Reserva
    SET estado = 'RECOGIDA'
    WHERE id = p_reserva;

    COMMIT;
END //

DELIMITER ;

-- 4. Procedimiento: publicar una reseña de una reserva recogida.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_publicar_resena(
    IN p_cliente INT,
    IN p_reserva INT,
    IN p_puntuacion DECIMAL(30,10),
    IN p_comentario TEXT
)
BEGIN
    DECLARE v_titular INT;
    DECLARE v_estado VARCHAR(10);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT clienteId, estado
    INTO v_titular, v_estado
    FROM Reserva
    WHERE id = p_reserva
    FOR UPDATE;

    IF p_cliente IS NULL
       OR v_titular IS NULL
       OR v_titular <> p_cliente
       OR v_estado <> 'RECOGIDA' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Solo el titular de una reserva recogida puede valorarla';
    END IF;

    IF p_puntuacion IS NULL
       OR p_puntuacion <> FLOOR(p_puntuacion)
       OR p_puntuacion NOT BETWEEN 1 AND 5 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La puntuación debe ser entera y estar entre 1 y 5';
    END IF;

    INSERT INTO `Reseña` (reservaId, puntuacion, comentario)
    VALUES (p_reserva, p_puntuacion, p_comentario);

    COMMIT;
END //

DELIMITER ;

-- 5. Procedimiento: listar las reservas de un cliente.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_reservas_cliente(
    IN p_cliente INT
)
BEGIN
    SELECT r.id AS reservaId,
           e.nombreComercio AS establecimiento,
           r.`fechaRealización`,
           r.estado,
           fn_importe_total(r.id) AS importeTotal
    FROM Reserva r
    JOIN Establecimiento e ON e.id = r.establecimientoId
    WHERE r.clienteId = p_cliente
    ORDER BY r.`fechaRealización` DESC, r.id DESC;
END //

DELIMITER ;

-- 6. Procedimiento: listar los clientes que superan un importe de gasto.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_clientes_gasto_superior(
    IN p_importe DECIMAL(10,2)
)
BEGIN
    SELECT u.id AS clienteId,
           u.nombre,
           u.apellidos,
           SUM(l.importeLinea) AS gastoTotal,
           COUNT(DISTINCT r.id) AS reservasRecogidas
    FROM Usuario u
    JOIN Reserva r ON r.clienteId = u.id
    JOIN LineaReserva l ON l.reservaId = r.id
    WHERE u.rol = 'CLIENTE'
      AND r.estado = 'RECOGIDA'
    GROUP BY u.id, u.nombre, u.apellidos
    HAVING SUM(l.importeLinea) > p_importe
    ORDER BY gastoTotal DESC, u.id;
END //

DELIMITER ;

-- 7. Procedimiento: listar los packs disponibles de un establecimiento.

DELIMITER //

CREATE OR REPLACE PROCEDURE sp_packs_disponibles_establecimiento(
    IN p_establecimiento INT
)
BEGIN
    SELECT id AS packId,
           nombre,
           tipo,
           precioConDescuento,
           unidadesDisponibles,
           fechaRecogida,
           horaInicioRecogida,
           horaFinRecogida
    FROM Pack
    WHERE establecimientoId = p_establecimiento
      AND unidadesDisponibles > 0
      AND NOW() < TIMESTAMP(fechaRecogida, horaInicioRecogida)
    ORDER BY fechaRecogida, horaInicioRecogida, precioConDescuento, id;
END //

DELIMITER ;
