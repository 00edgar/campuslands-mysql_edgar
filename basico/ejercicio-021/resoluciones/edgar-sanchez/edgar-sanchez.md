## Analisis

**Datos del Desarrollador**
*   **Nombre:** Edgar SÃ¡nchez
*   **SGBD:** MySQL

**DescripciÃ³n del MÃ³dulo**
Este mÃ³dulo aplica el uso exhaustivo y riguroso de la clÃ¡usula **WHERE** en MySQL dentro del contexto de proyectos de IlustraciÃ³n y Dibujo Digital. La soluciÃ³n modela la gestiÃ³n de artistas digitales y sus proyectos de arte por comisiÃ³n, aplicando filtros condicionales complejos sobre estados operativos, horas trabajadas, precios y formatos de archivo.

**OrganizaciÃ³n y Decisiones TÃ©cnicas**
*   **Filtrado Condicional con ClÃ¡usula (WHERE):**
    - Filtrado de obras finalizadas y entregadas (estado_proyecto IN ('Terminado', 'Entregado')) para reportes de liquidaciÃ³n a clientes.
    - Filtros multicriterio combinando operadores lÃ³gicos (AND, OR, BETWEEN) para identificar proyectos de alta complejidad tÃ©cnica basados en capas y horas trabajadas.
    - Filtrado sobre atributos categÃ³ricos (software de creaciÃ³n y estilo artÃ­stico) vinculados mediante INNER JOIN.
*   **Integridad Referencial y Validaciones:**
    - Claves forÃ¡neas entre proyectos_dibujo y rtistas_digitales con polÃ­ticas ON DELETE RESTRICT y ON UPDATE CASCADE.
    - Restricciones CHECK para garantizar valores estrictamente positivos en capas (> 0), horas trabajadas (> 0.00), precios (>= 0.00) y formatos vÃ¡lidos (PNG, PSD, TIFF, JPEG).
*   **Ausencia de Comentarios Internos:** Todas las sentencias DDL, DML y DQL se presentan totalmente limpias de comentarios en lÃ­nea para dar cumplimiento estricto a los estÃ¡ndares tÃ©cnicos establecidos.