# Gobernanza de datos

Este documento define cómo se obtienen, guardan, transforman, protegen y publican los datos del proyecto. Se aplica a todos los notebooks y a todos los archivos de la carpeta `datos/`.

## 1. Principios

1. **Fuentes públicas y verificables.** Solo se usan datos de instituciones públicas o de bases abiertas con licencia conocida.
2. **Trazabilidad.** Cada archivo tiene una fuente, una fecha de descarga y una suma de verificación (SHA-256).
3. **Inmutabilidad de lo crudo.** La capa bronce nunca se modifica; si hay un error, se corrige en el paso siguiente y se vuelve a procesar.
4. **Privacidad por diseño.** No se publica ningún dato que permita identificar a una persona.
5. **Reproducibilidad.** Con este repositorio y las fuentes públicas, cualquier persona obtiene las mismas cifras del documento.

## 2. Roles

| Rol | Persona | Responsabilidad |
|---|---|---|
| Responsable del repositorio | Kevin Santiago Iza Quillupangui | Mantiene el repositorio, ejecuta el flujo completo y aprueba los cambios |
| Revisión y reproducción | Esteban Javier Guachamín Sánchez | Reproduce el análisis en un entorno limpio y verifica las cifras |
| Revisión y reproducción | Brayan Alexis Morales Chulde | Revisa la documentación, la gobernanza y la coherencia con el documento |
| Tutora | Mgs. María del Carmen Salazar Torres | Supervisión académica |

Las decisiones metodológicas se toman en grupo y se registran en `DECISIONES.md`.

## 3. Arquitectura de los datos (medallón)

| Capa | Carpeta | Contenido | Reglas |
|---|---|---|---|
| Bronce | `datos/bronce/` | Archivos tal como se descargan | No se modifican. No se suben a GitHub por su tamaño; se descargan con el notebook 00. |
| Plata | `datos/plata/` | Datos filtrados al cantón, con código de sector, tipos corregidos y reproyectados a EPSG:32717 | Un archivo por fuente. Se suben si pesan menos de 100 MB. |
| Oro | `datos/oro/` | Indicadores por sector, base territorial y resultados del modelo | Un registro por sector, identificado por el código de 12 dígitos. Se suben. |

Formatos: Parquet para tablas, GeoPackage para capas geográficas y CSV para tablas pequeñas o de consulta.

## 4. Inventario de fuentes

El inventario está en `datos/catalogo_datos.csv`. Para cada fuente registra el identificador, nombre, institución, URL, formato, licencia, capa, uso en el modelo, fecha de descarga, tamaño y SHA-256. El notebook 00 completa la fecha, el tamaño y la suma de verificación al descargar.

## 5. Licencias y atribución

| Fuente | Licencia o condición de uso | Obligación |
|---|---|---|
| INEC: Censo 2022, CapaSectores, Marco Geoestadístico, clasificador | Datos públicos de uso libre | Citar al INEC |
| Municipio del DMQ: Geoportal Metropolitano | Datos públicos | Citar al Municipio del DMQ |
| OpenStreetMap | Open Database License (ODbL) 1.0 | Atribuir: "© colaboradores de OpenStreetMap". Las bases derivadas de OSM se comparten bajo ODbL. |
| Copernicus DEM GLO-30 | Licencia Copernicus DEM, uso libre | Atribuir a DLR, Airbus y Copernicus (ver README) |
| Ramos et al. (2025) | Publicación institucional | Citar la fuente de los valores de su Tabla 6 |
| Cuestionario AHP | Datos primarios del grupo, con consentimiento | Publicar solo de forma anonimizada |
| Código de este repositorio | MIT | Conservar el aviso de licencia |

Las capas de plata y oro que contienen datos de OpenStreetMap (servicios de salud, educación, paradas y las distancias calculadas con ellos) quedan bajo ODbL.

## 6. Privacidad y datos personales

| Dato | Riesgo | Tratamiento |
|---|---|---|
| Microdatos del censo | Bajo: el INEC los publica anonimizados | Solo se publican agregados por sector, nunca registros individuales |
| Sectores con pocos casos | Valores inestables o identificables | Un indicador se calcula solo si su universo tiene al menos 5 casos |
| Respuestas del cuestionario AHP | Contienen nombre, institución y cargo | Las respuestas originales **no se suben** (carpeta `datos/privado/`, excluida en `.gitignore`). Se publican solo los pesos de cada experto con un código (E1 a E8). |

Los participantes del cuestionario aceptaron un consentimiento que autoriza el uso agregado de sus respuestas con fines académicos.

## 7. Calidad de los datos

Cada notebook termina con una celda de controles que detiene la ejecución si alguno falla.

| Control | Criterio | Capa |
|---|---|---|
| Registros del cantón | Personas = 2 679 722; hogares = 874 131; viviendas = 1 094 930 | Plata |
| Sectores en la capa cartográfica | 7 179, sin códigos duplicados | Plata |
| Unión censo y cartografía | ≥ 95 % de los sectores del censo | Plata |
| Sistema de coordenadas | EPSG:32717 en todas las capas | Plata |
| Universo mínimo por indicador | ≥ 5 casos en el sector | Oro |
| Cobertura de cada indicador | ≥ 95 % de los sectores | Oro |
| Rangos válidos | Porcentajes entre 0 y 100; distancias y densidades ≥ 0 | Oro |
| Sectores completos para el modelo | 7 175 | Oro |

Las exclusiones quedan registradas: 27 sectores del censo sin polígono en la capa anonimizada (323 personas) y 4 sectores sin los 16 indicadores (18 personas).

## 8. Linaje

Cada tabla y figura del documento se genera en un notebook identificado. El notebook 11 produce `resultados/tablas_tfm.xlsx` con una hoja por tabla, en la que constan su número, título, nota de fuente y notebook de origen.

## 9. Versionado y reproducibilidad

- Dependencias con versiones fijas en `requirements.txt` y entorno definido en `.devcontainer/`.
- Semilla aleatoria fija (42) en todos los procesos con azar: K-means, bootstrap y permutaciones.
- Sumas de verificación de las fuentes en `datos/catalogo_datos.csv`.
- La versión entregada se marca con la etiqueta `v1.0`.
- Las fuentes vivas (OpenStreetMap y Geoportal) cambian después de la fecha de descarga. Por eso se descargan una sola vez y sus capas se conservan en `datos/plata/`, con la fecha registrada en el catálogo; el notebook 02 las usa si existen y solo las descarga de nuevo si se eliminan.

## 10. Ficha de las fuentes

Basada en la propuesta de fichas de datos de Gebru et al. (2021).

### Censo de Población y Vivienda 2022 (INEC)
- **Motivo de uso:** única fuente con cobertura completa de las condiciones de la población por sector.
- **Composición:** bases de personas, hogares y viviendas a nivel de sector; en Quito, 2 679 722 personas, 874 131 hogares y 1 094 930 viviendas.
- **Recolección:** operativo censal de octubre a diciembre de 2022.
- **Sesgos conocidos:** omisión censal no corregida a nivel de sector; la anonimización de la cartografía deja 27 sectores sin polígono.
- **Uso permitido:** estadístico y académico, citando la fuente.

### Capa de sectores y Marco Geoestadístico (INEC)
- **Motivo de uso:** geometría de los sectores y viviendas por manzana para el centroide ponderado.
- **Sesgos conocidos:** el Marco es de 2021 y la capa de sectores de 2022; los límites urbanos siguen el eje de las calles.

### Geoportal Metropolitano de Quito
- **Motivo de uso:** fuente oficial de vialidad, suelo de equipamiento, Metro, BRT y parroquias.
- **Sesgos conocidos:** no publica capas completas de salud ni de educación; 260 sectores no tienen tramos en la capa vial oficial.

### OpenStreetMap
- **Motivo de uso:** ubicación de servicios de salud, educación y paradas de bus que el Municipio no publica.
- **Sesgos conocidos:** la cobertura depende de los voluntarios y suele ser menor en zonas rurales; no informa la capacidad ni la calidad del servicio.

### Copernicus DEM GLO-30
- **Motivo de uso:** pendiente del terreno con cobertura completa y resolución de 30 m.
- **Sesgos conocidos:** es un modelo de superficie, por lo que incluye edificios y vegetación.

### Cuestionario AHP
- **Motivo de uso:** contraste de los pesos del modelo con el juicio de expertos.
- **Composición:** 8 participantes; 3 con juicios consistentes (razón de consistencia menor que 0,10).
- **Sesgos conocidos:** panel pequeño y por conveniencia.

## 11. Uso responsable de los resultados

El índice mide la **necesidad relativa** de cada sector y sirve para orientar la planificación. No debe usarse para estigmatizar a la población de los sectores priorizados, ni como único criterio de asignación presupuestaria. Su uso previsto y sus limitaciones se detallan en `FICHA_MODELO.md`.

## Referencias

Gebru, T., Morgenstern, J., Vecchione, B., Vaughan, J. W., Wallach, H., Daumé III, H., y Crawford, K. (2021). Datasheets for datasets. *Communications of the ACM, 64*(12), 86-92. https://doi.org/10.1145/3458723
