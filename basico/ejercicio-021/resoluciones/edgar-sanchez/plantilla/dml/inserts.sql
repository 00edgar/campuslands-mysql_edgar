INSERT INTO artistas_digitales (nombre_usuario, software_principal, estilo_dibujo, correo, es_activo) VALUES
('KuroArt', 'Clip Studio Paint', 'Anime / Manga', 'kuro@artstudio.io', TRUE),
('PixelValkyrie', 'Aseprite', 'Pixel Art', 'valk@pixelrealm.com', TRUE),
('NeoConcept', 'Adobe Photoshop', 'Concept Art', 'neo@conceptlab.net', TRUE),
('VectorQueen', 'Adobe Illustrator', 'Flat Vector', 'queen@vectorcraft.org', TRUE),
('SketchMaster', 'Procreate', 'BoceterÃ­a e IlustraciÃ³n', 'sketch@procreators.com', FALSE);

INSERT INTO proyectos_dibujo (artista_id, titulo_obra, resolucion_lienzo, capas_utilizadas, horas_trabajadas, precio_comision_usd, formato_exportacion, estado_proyecto, fecha_creacion) VALUES
(1, 'Cyberpunk Samurai 2099', '3840x2160', 45, 18.50, 220.00, 'PNG', 'Entregado', '2026-08-01'),
(1, 'Guerrera del Bosque MÃ­stico', '4000x3000', 32, 12.00, 150.00, 'PSD', 'Terminado', '2026-08-05'),
(2, 'RPG Dungeon Boss Sprite Sheet', '1920x1080', 12, 8.00, 95.00, 'PNG', 'Entregado', '2026-08-07'),
(2, 'Isometric Cyber Room', '2560x1440', 28, 14.50, 180.00, 'PNG', 'En proceso', '2026-08-10'),
(3, 'Fortaleza Flotante al Atardecer', '5120x2880', 68, 35.00, 450.00, 'TIFF', 'Entregado', '2026-08-02'),
(3, 'Criatura Abisal AlienÃ­gena', '4096x2160', 50, 22.00, 310.00, 'PSD', 'Terminado', '2026-08-09'),
(4, 'Pack Iconos TecnolÃ³gicos Minimalistas', '2000x2000', 15, 6.50, 85.00, 'PNG', 'Entregado', '2026-08-11'),
(4, 'Banner Publicitario Fintech', '3000x1200', 18, 9.00, 120.00, 'JPEG', 'Cancelado', '2026-08-12'),
(5, 'Estudio de AnatomÃ­a y Retrato', '2048x2048', 8, 4.00, 50.00, 'JPEG', 'Terminado', '2026-08-03'),
(1, 'Portada de Novela Ligera Vol. 1', '4500x3200', 55, 25.00, 320.00, 'PSD', 'En proceso', '2026-08-14');