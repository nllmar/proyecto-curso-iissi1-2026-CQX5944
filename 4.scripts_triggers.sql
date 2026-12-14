USE aprovecha;

-- 1. Trigger: comprobar que la reserva sea de un cliente y empiece pendiente.

DELIMITER //

CREATE OR REPLACE TRIGGER bi_reserva
BEFORE INSERT ON Reserva
FOR EACH ROW
BEGIN
    IF NEW.estado <> 'PENDIENTE'
       OR NOT EXISTS (
           SELECT 1
           FROM Usuario
           WHERE id = NEW.clienteId
             AND rol = 'CLIENTE'
       ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La reserva debe pertenecer a un cliente y empezar pendiente';
    END IF;
END //

DELIMITER ;

-- 2. Trigger: controlar los cambios de estado y proteger los datos originales.

DELIMITER //

CREATE OR REPLACE TRIGGER bu_reserva
BEFORE UPDATE ON Reserva
FOR EACH ROW
BEGIN
    IF NEW.clienteId <> OLD.clienteId
       OR NEW.establecimientoId <> OLD.establecimientoId
       OR NEW.`fechaRealización` <> OLD.`fechaRealización` THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se pueden cambiar los datos originales de la reserva';
    END IF;

    IF NEW.estado <> OLD.estado
       AND (
           OLD.estado <> 'PENDIENTE'
           OR NEW.estado NOT IN ('RECOGIDA', 'CANCELADA')
       ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Cambio de estado no permitido';
    END IF;
END //

DELIMITER ;

-- 3. Trigger: impedir que se modifique una línea confirmada.

DELIMITER //

CREATE OR REPLACE TRIGGER bu_linea
BEFORE UPDATE ON LineaReserva
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Una línea confirmada no se puede modificar';
END //

DELIMITER ;

-- 4. Trigger: impedir que se elimine una línea confirmada.

DELIMITER //

CREATE OR REPLACE TRIGGER bd_linea
BEFORE DELETE ON LineaReserva
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Una línea confirmada no se puede eliminar';
END //

DELIMITER ;

-- 5. Trigger: proteger el establecimiento y la franja de un pack reservado.

DELIMITER //

CREATE OR REPLACE TRIGGER bu_pack
BEFORE UPDATE ON Pack
FOR EACH ROW
BEGIN
    IF (
           NEW.establecimientoId <> OLD.establecimientoId
           OR NEW.fechaRecogida <> OLD.fechaRecogida
           OR NEW.horaInicioRecogida <> OLD.horaInicioRecogida
           OR NEW.horaFinRecogida <> OLD.horaFinRecogida
       )
       AND EXISTS (
           SELECT 1
           FROM LineaReserva
           WHERE packId = OLD.id
       ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar el establecimiento ni la franja de un pack reservado';
    END IF;
END //

DELIMITER ;

-- 6. Trigger: aceptar reseñas de reservas recogidas.

DELIMITER //

CREATE OR REPLACE TRIGGER bi_resena
BEFORE INSERT ON `Reseña`
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM Reserva
        WHERE id = NEW.reservaId
          AND estado = 'RECOGIDA'
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Solo se pueden publicar reseñas de reservas recogidas';
    END IF;
END //

DELIMITER ;

-- 7. Trigger: conservar la reserva original de una reseña.

DELIMITER //

CREATE OR REPLACE TRIGGER bu_resena
BEFORE UPDATE ON `Reseña`
FOR EACH ROW
BEGIN
    IF NEW.reservaId <> OLD.reservaId THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No se puede cambiar la reserva de una reseña';
    END IF;
END //

DELIMITER ;
