# Registro de decisiones

Cada decisión indica el contexto, lo que se decidió, las alternativas descartadas y la sección del TFM donde se desarrolla. Las decisiones D01 a D05 responden a las observaciones de la revisión del anteproyecto (noviembre de 2026).

| # | Tema | Decisión | Alternativas descartadas | Motivo | TFM |
|---|---|---|---|---|---|
| D01 | Volumen de registros (observación 1) | Construir los indicadores a partir de los microdatos de personas, hogares y viviendas (4,648,783 registros) y agregarlos por sector | Usar tabulados ya procesados por sector | El cantón tiene 7,179 sectores; los microdatos dan el volumen y el control sobre cada cálculo | 3.5 |
| D02 | Construcción del índice (observación 2) | Orientar los indicadores, retener los componentes con valor propio > 1, rotar con varimax y ponderar con el procedimiento de la OCDE | Usar solo el primer componente | Un solo componente resume solo una parte de la información; con varios, cada componente aporta según su varianza | 3.8.1 |
| D03 | Regla de decisión (observación 3) | Rechazar H0 solo si ρ ≥ .50 y silueta ≥ .25; el valor p no decide | Decidir por el valor p | Con más de 7,000 sectores, casi cualquier correlación resulta significativa | 1.5 |
| D04 | Relieve y distancias (observación 4) | Pendiente con Copernicus GLO-30; distancias en línea recta desde el centroide ponderado por viviendas | Centroide geométrico; distancia por red vial | El centroide ponderado representa dónde vive la población; la red vial completa no está disponible para todo el cantón | 3.7 |
| D05 | Formato (observación 5) | Documento en Word | — | Pedido por la revisión | — |
| D06 | Unidad de análisis | Sector censal | Parroquia; manzana | Es la menor unidad con microdatos públicos y permite ver la variación dentro de cada parroquia | 3.3 |
| D07 | NBI | No entra al modelo; se usa como referencia externa | Incluirlo como indicador | Si entrara, la evaluación sería circular | 1.5 |
| D08 | Universo mínimo | Un indicador es válido en un sector si su universo tiene ≥ 5 casos | Sin mínimo | Evita porcentajes inestables en sectores con muy pocos hogares | 3.6.1 |
| D09 | Densidad de población | Se invierte: la baja densidad aumenta la necesidad | Mantenerla sin invertir | La baja densidad encarece la provisión de servicios por habitante | 3.6.2 |
| D10 | Fuente de servicios | Fuente oficial cuando existe y cubre el cantón; si no, OpenStreetMap | Solo fuentes oficiales | El Municipio no publica capas completas de salud ni de educación | 3.4 |
| D11 | Densidad vial | Calcular en el sector ampliado 20 m | Sector sin ampliar | Los límites urbanos siguen el eje de las calles; sin el margen, las vías del borde no se contaban (317 sectores sin vías frente a 260) | 3.7 |
| D12 | Número de niveles | Buscar *k* entre 3 y 6, definido antes del análisis; se obtuvo *k* = 3 | *k* = 2, que tuvo la mayor silueta (.661) | Para priorizar hacen falta al menos tres niveles: alta, media y baja | 3.8.2 |
| D13 | Método principal de agrupamiento | K-means como solución principal; Ward como contraste | Ward como principal | K-means fue estable (ARI .949) y Ward no (ARI .372) | 4.6.3 |
| D14 | AHP | Contraste con un panel externo; solo juicios con razón de consistencia < 0.10, agregados por media geométrica | AHP como método principal; incluir juicios inconsistentes | Los pesos del AHP dependen de quién responde; el PCA los obtiene de los datos | 3.8.3 |
| D15 | Presupuesto previo | Excluido del modelo | Incluirlo, como Ramos et al. (2025) | Medir la necesidad sin penalizar los recursos ya recibidos | 2.8 |
| D16 | Fuentes vivas | Descargar una sola vez las capas de OSM y del Geoportal y conservarlas en plata con su fecha | Volver a descargar en cada corrida | Las fuentes vivas cambian a diario; conservarlas garantiza que cualquier persona reproduzca las mismas cifras | Gobernanza |
| D17 | Datos del AHP | Publicar solo los pesos por experto con un código (E1 a E9) | Publicar las respuestas completas | Protección de los datos personales de los participantes | Gobernanza |
