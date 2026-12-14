DROP TABLE IF EXISTS `Reseña`;
DROP TABLE IF EXISTS LineaReserva;
DROP TABLE IF EXISTS PackAlergeno;
DROP TABLE IF EXISTS Reserva;
DROP TABLE IF EXISTS Alergeno;
DROP TABLE IF EXISTS Pack;
DROP TABLE IF EXISTS Usuario;
DROP TABLE IF EXISTS Establecimiento;

CREATE TABLE Establecimiento (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombreComercio VARCHAR(150) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    telefono VARCHAR(30) NOT NULL,
    descripcion TEXT NOT NULL
);

CREATE TABLE Usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    correo VARCHAR(254) UNIQUE NOT NULL,
    `contraseña` VARCHAR(255) NOT NULL,
    rol VARCHAR(15) NOT NULL,
    establecimientoId INT,
    FOREIGN KEY (establecimientoId) REFERENCES Establecimiento(id),
    CONSTRAINT ck_usuario_rol
        CHECK (rol IN ('CLIENTE', 'EMPLEADO', 'ADMINISTRADOR')),
    CONSTRAINT ck_usuario_negocio
        CHECK (
            (rol = 'EMPLEADO' AND establecimientoId IS NOT NULL)
            OR (rol <> 'EMPLEADO' AND establecimientoId IS NULL)
        )
);

CREATE TABLE Pack (
    id INT PRIMARY KEY AUTO_INCREMENT,
    establecimientoId INT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    precioReferencia DECIMAL(10, 2) NOT NULL,
    precioConDescuento DECIMAL(10, 2) NOT NULL,
    fechaRecogida DATE NOT NULL,
    horaInicioRecogida TIME NOT NULL,
    horaFinRecogida TIME NOT NULL,
    unidadesDisponibles INT NOT NULL,
    FOREIGN KEY (establecimientoId) REFERENCES Establecimiento(id),
    CONSTRAINT ck_pack_precio
        CHECK (precioConDescuento > 0 AND precioConDescuento < precioReferencia),
    CONSTRAINT ck_pack_stock
        CHECK (unidadesDisponibles >= 0),
    CONSTRAINT ck_pack_horario
        CHECK (
            horaInicioRecogida >= '00:00:00'
            AND horaFinRecogida <= '23:59:59'
            AND horaFinRecogida > horaInicioRecogida
        )
);

CREATE TABLE Alergeno (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE PackAlergeno (
    packId INT NOT NULL,
    alergenoId INT NOT NULL,
    PRIMARY KEY (packId, alergenoId),
    FOREIGN KEY (packId) REFERENCES Pack(id),
    FOREIGN KEY (alergenoId) REFERENCES Alergeno(id)
);

CREATE TABLE Reserva (
    id INT PRIMARY KEY AUTO_INCREMENT,
    clienteId INT NOT NULL,
    establecimientoId INT NOT NULL,
    `fechaRealización` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(10) NOT NULL DEFAULT 'PENDIENTE',
    FOREIGN KEY (clienteId) REFERENCES Usuario(id),
    FOREIGN KEY (establecimientoId) REFERENCES Establecimiento(id),
    CONSTRAINT ck_reserva_estado
        CHECK (estado IN ('PENDIENTE', 'RECOGIDA', 'CANCELADA'))
);

CREATE TABLE LineaReserva (
    reservaId INT NOT NULL,
    packId INT NOT NULL,
    cantidadPack INT NOT NULL,
    importeLinea DECIMAL(20, 2) NOT NULL,
    PRIMARY KEY (reservaId, packId),
    FOREIGN KEY (reservaId) REFERENCES Reserva(id),
    FOREIGN KEY (packId) REFERENCES Pack(id),
    CONSTRAINT ck_linea_cantidad
        CHECK (cantidadPack > 0),
    CONSTRAINT ck_linea_importe
        CHECK (importeLinea > 0)
);

CREATE TABLE `Reseña` (
    id INT PRIMARY KEY AUTO_INCREMENT,
    reservaId INT UNIQUE NOT NULL,
    puntuacion INT NOT NULL,
    comentario TEXT,
    fechaPublicacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reservaId) REFERENCES Reserva(id),
    CONSTRAINT ck_resena_puntuacion
        CHECK (puntuacion BETWEEN 1 AND 5)
);
