SELECT 
    p.proyecto_id,
    p.titulo_obra,
    a.nombre_usuario AS artista,
    a.software_principal,
    p.horas_trabajadas,
    p.precio_comision_usd,
    p.estado_proyecto
FROM proyectos_dibujo p
INNER JOIN artistas_digitales a ON p.artista_id = a.artista_id
WHERE p.estado_proyecto IN ('Terminado', 'Entregado')
ORDER BY p.precio_comision_usd DESC;

SELECT 
    p.proyecto_id,
    p.titulo_obra,
    p.resolucion_lienzo,
    p.capas_utilizadas,
    p.horas_trabajadas,
    p.formato_exportacion,
    p.precio_comision_usd
FROM proyectos_dibujo p
WHERE p.capas_utilizadas > 30 
  AND p.horas_trabajadas >= 15.00 
  AND p.formato_exportacion IN ('PNG', 'PSD', 'TIFF');

SELECT 
    a.nombre_usuario AS artista,
    a.software_principal,
    COUNT(p.proyecto_id) AS total_proyectos,
    SUM(p.horas_trabajadas) AS total_horas_invertidas,
    SUM(p.precio_comision_usd) AS total_ingresos_usd,
    ROUND(AVG(p.precio_comision_usd), 2) AS tarifa_promedio_usd
FROM artistas_digitales a
INNER JOIN proyectos_dibujo p ON a.artista_id = p.artista_id
WHERE a.es_activo = TRUE
GROUP BY a.artista_id, a.nombre_usuario, a.software_principal
ORDER BY total_ingresos_usd DESC;

SELECT 
    a.estilo_dibujo,
    COUNT(p.proyecto_id) AS cantidad_obras,
    MIN(p.precio_comision_usd) AS precio_minimo,
    MAX(p.precio_comision_usd) AS precio_maximo,
    ROUND(AVG(p.precio_comision_usd), 2) AS precio_promedio
FROM proyectos_dibujo p
INNER JOIN artistas_digitales a ON p.artista_id = a.artista_id
WHERE p.precio_comision_usd > 100.00
GROUP BY a.estilo_dibujo
ORDER BY precio_promedio DESC;

SELECT 
    p.proyecto_id,
    p.titulo_obra,
    a.nombre_usuario AS artista,
    p.fecha_creacion,
    p.formato_exportacion,
    p.estado_proyecto
FROM proyectos_dibujo p
INNER JOIN artistas_digitales a ON p.artista_id = a.artista_id
WHERE p.fecha_creacion BETWEEN '2026-08-01' AND '2026-08-10'
  AND p.estado_proyecto <> 'Cancelado'
ORDER BY p.fecha_creacion ASC;