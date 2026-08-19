CREATE TABLE artistas_digitales (
    artista_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario VARCHAR(100) NOT NULL UNIQUE,
    software_principal VARCHAR(50) NOT NULL,
    estilo_dibujo VARCHAR(50) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    es_activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE proyectos_dibujo (
    proyecto_id INT AUTO_INCREMENT PRIMARY KEY,
    artista_id INT NOT NULL,
    titulo_obra VARCHAR(120) NOT NULL,
    resolucion_lienzo VARCHAR(20) NOT NULL,
    capas_utilizadas INT NOT NULL CHECK (capas_utilizadas > 0),
    horas_trabajadas DECIMAL(6,2) NOT NULL CHECK (horas_trabajadas > 0.00),
    precio_comision_usd DECIMAL(8,2) NOT NULL CHECK (precio_comision_usd >= 0.00),
    formato_exportacion VARCHAR(10) NOT NULL CHECK (formato_exportacion IN ('PNG', 'PSD', 'TIFF', 'JPEG')),
    estado_proyecto VARCHAR(20) NOT NULL DEFAULT 'En proceso' CHECK (estado_proyecto IN ('En proceso', 'Terminado', 'Entregado', 'Cancelado')),
    fecha_creacion DATE NOT NULL,
    CONSTRAINT fk_proyectos_artistas 
        FOREIGN KEY (artista_id) REFERENCES artistas_digitales(artista_id) 
        ON DELETE RESTRICT ON UPDATE CASCADE
);