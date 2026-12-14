USE aprovecha;

-- 1. RF.01: listar los establecimientos.

SELECT id,
       nombreComercio,
       direccion,
       telefono,
       descripcion
FROM Establecimiento
ORDER BY nombreComercio, id;


-- 2. RF.02: listar las ofertas con stock y plazo de reserva abierto.

SELECT p.id,
       p.nombre,
       e.nombreComercio,
       p.fechaRecogida,
       p.tipo,
       p.precioConDescuento,
       p.unidadesDisponibles
FROM Pack p
JOIN Establecimiento e ON e.id = p.establecimientoId
WHERE p.unidadesDisponibles > 0
  AND NOW() < TIMESTAMP(p.fechaRecogida, p.horaInicioRecogida)
ORDER BY p.fechaRecogida, p.precioConDescuento, p.id;


-- 3. RF.03: consultar el detalle del pack 2 y sus alérgenos.

SELECT p.*,
       e.nombreComercio,
       e.direccion,
       (
           SELECT GROUP_CONCAT(a.nombre ORDER BY a.nombre SEPARATOR ', ')
           FROM PackAlergeno pa
           JOIN Alergeno a ON a.id = pa.alergenoId
           WHERE pa.packId = p.id
       ) AS alergenos
FROM Pack p
JOIN Establecimiento e ON e.id = p.establecimientoId
WHERE p.id = 2;


-- 4. RF.04: consultar el historial de reservas del cliente 1.

SELECT r.id AS reservaId,
       e.nombreComercio AS establecimiento,
       r.`fechaRealización`,
       r.estado,
       fn_importe_total(r.id) AS importeTotal
FROM Reserva r
JOIN Establecimiento e ON e.id = r.establecimientoId
WHERE r.clienteId = 1
ORDER BY r.`fechaRealización` DESC, r.id DESC;


-- 5. RF.05: consultar el detalle de la reserva 1 del cliente 1.

SELECT r.id,
       r.estado,
       p.nombre,
       l.cantidadPack,
       ROUND(l.importeLinea / l.cantidadPack, 2) AS precioUnitarioAplicado,
       l.importeLinea,
       fn_importe_total(r.id) AS importeTotal
FROM Reserva r
JOIN LineaReserva l ON l.reservaId = r.id
JOIN Pack p ON p.id = l.packId
WHERE r.id = 1
  AND r.clienteId = 1
ORDER BY p.id;


-- 6. RF.06: listar las reservas pendientes del establecimiento
-- del empleado 2, desglosadas por pack.

SELECT r.id AS reservaId,
       CONCAT(c.nombre, ' ', c.apellidos) AS cliente,
       p.nombre AS pack,
       l.cantidadPack,
       p.fechaRecogida,
       p.horaInicioRecogida,
       p.horaFinRecogida
FROM Usuario e
JOIN Reserva r ON r.establecimientoId = e.establecimientoId
JOIN Usuario c ON c.id = r.clienteId
JOIN LineaReserva l ON l.reservaId = r.id
JOIN Pack p ON p.id = l.packId
WHERE e.id = 2
  AND e.rol = 'EMPLEADO'
  AND r.estado = 'PENDIENTE'
ORDER BY p.fechaRecogida, p.horaInicioRecogida, r.id, p.id;


-- 7. RF.07: consultar las unidades y el rango de precios por tipo de pack
-- para mañana, incluyendo los packs agotados.

SELECT p.tipo,
       SUM(p.unidadesDisponibles) AS unidades,
       MIN(p.precioConDescuento) AS precioMinimo,
       MAX(p.precioConDescuento) AS precioMaximo
FROM Usuario e
JOIN Pack p ON p.establecimientoId = e.establecimientoId
WHERE e.id = 2
  AND e.rol = 'EMPLEADO'
  AND p.fechaRecogida = DATE_ADD(CURDATE(), INTERVAL 1 DAY)
GROUP BY p.tipo
ORDER BY p.tipo;

-- 8. RF.08: resumir la actividad del establecimiento del empleado 2
-- por fecha de recogida, desde hoy hasta pasado mañana.

SELECT p.fechaRecogida,
       COUNT(DISTINCT r.id) AS reservasRecogidas,
       SUM(l.cantidadPack) AS unidadesEntregadas,
       SUM(l.importeLinea) AS importe
FROM Usuario e
JOIN Reserva r ON r.establecimientoId = e.establecimientoId
JOIN LineaReserva l ON l.reservaId = r.id
JOIN Pack p ON p.id = l.packId
WHERE e.id = 2
  AND e.rol = 'EMPLEADO'
  AND r.estado = 'RECOGIDA'
  AND p.fechaRecogida BETWEEN CURDATE()
                          AND DATE_ADD(CURDATE(), INTERVAL 2 DAY)
GROUP BY p.fechaRecogida
ORDER BY p.fechaRecogida;

-- 9. RF.09: consultar las reseñas y la puntuación media
-- del establecimiento 1.

SELECT s.puntuacion,
       s.comentario,
       s.fechaPublicacion,
       (
           SELECT ROUND(AVG(s2.puntuacion), 2)
           FROM `Reseña` s2
           JOIN Reserva r2 ON r2.id = s2.reservaId
           WHERE r2.establecimientoId = 1
       ) AS puntuacionMedia
FROM `Reseña` s
JOIN Reserva r ON r.id = s.reservaId
WHERE r.establecimientoId = 1
ORDER BY s.fechaPublicacion DESC, s.id DESC;


-- 10. RF.10: listar los usuarios por rol y mostrar
-- el establecimiento de los empleados.

SELECT u.id,
       u.nombre,
       u.apellidos,
       u.correo,
       u.rol,
       e.nombreComercio AS establecimiento
FROM Usuario u
LEFT JOIN Establecimiento e ON e.id = u.establecimientoId
WHERE EXISTS (
    SELECT 1
    FROM Usuario a
    WHERE a.id = 3
      AND a.rol = 'ADMINISTRADOR'
)
ORDER BY u.rol, u.apellidos, u.nombre, u.id;


-- 11. Listar los packs cuyo precio con descuento supera
-- la media de su establecimiento.

SELECT p.nombre,
       e.nombreComercio,
       p.precioConDescuento
FROM Pack p
JOIN Establecimiento e ON e.id = p.establecimientoId
WHERE p.precioConDescuento > (
    SELECT AVG(p2.precioConDescuento)
    FROM Pack p2
    WHERE p2.establecimientoId = p.establecimientoId
)
ORDER BY p.precioConDescuento DESC, p.id;


-- 12. Listar los establecimientos sin packs disponibles para mañana.

SELECT e.nombreComercio
FROM Establecimiento e
LEFT JOIN Pack p ON p.establecimientoId = e.id
    AND p.fechaRecogida = DATE_ADD(CURDATE(), INTERVAL 1 DAY)
    AND p.unidadesDisponibles > 0
    AND NOW() < TIMESTAMP(p.fechaRecogida, p.horaInicioRecogida)
WHERE p.id IS NULL
ORDER BY e.nombreComercio, e.id;


-- 13. Obtener la primera hora de recogida de cada reserva
-- pendiente del establecimiento 1 para mañana.

SELECT r.id AS reservaId,
       MIN(p.horaInicioRecogida) AS primeraHora
FROM Reserva r
JOIN LineaReserva l ON l.reservaId = r.id
JOIN Pack p ON p.id = l.packId
WHERE r.establecimientoId = 1
  AND r.estado = 'PENDIENTE'
  AND p.fechaRecogida = DATE_ADD(CURDATE(), INTERVAL 1 DAY)
GROUP BY r.id
ORDER BY primeraHora, r.id;
