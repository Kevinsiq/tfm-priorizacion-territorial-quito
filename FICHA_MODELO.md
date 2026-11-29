# Ficha del modelo

Formato basado en las fichas de modelos de Mitchell et al. (2019).

## 1. Datos generales

| Campo | Valor |
|---|---|
| Nombre | Modelo territorial de priorización de la inversión pública para Quito |
| Versión | 1.0 (diciembre de 2026) |
| Autores | Esteban Javier Guachamín Sánchez, Kevin Santiago Iza Quillupangui y Brayan Alexis Morales Chulde |
| Tutora | Mgs. María del Carmen Salazar Torres |
| Institución | Universidad Internacional del Ecuador (UIDE) |
| Tipo | Índice compuesto con pesos de análisis de componentes principales y niveles por agrupamiento (aprendizaje no supervisado) |
| Unidad | Sector censal del cantón Quito (7 179 sectores) |
| Año de referencia | 2022 (Censo de Población y Vivienda), con capas geoespaciales de 2026 |
| Licencia | MIT (código) |

## 2. Uso previsto

**Usos previstos**
- Identificar los sectores censales con mayor necesidad relativa de inversión pública.
- Apoyar la planificación municipal y los presupuestos participativos con una base técnica común.
- Orientar el tipo de intervención según el perfil de cada nivel: infraestructura en el nivel alto y programas sociales y de vivienda en el nivel medio.

**Usuarios previstos:** equipos de planificación del Municipio del DMQ, investigadores y organizaciones sociales.

**Usos no previstos**
- Seleccionar proyectos concretos: el modelo prioriza territorios, no proyectos.
- Asignar presupuesto de forma automática, sin participación ciudadana ni evaluación técnica.
- Evaluar hogares o personas: los resultados son agregados por sector.
- Aplicarlo a otros cantones o a otros años sin recalcularlo.

## 3. Datos

| Conjunto | Descripción |
|---|---|
| Entrada | 16 indicadores en cuatro dimensiones: condiciones socioeconómicas y educativas (D1), vivienda y servicios básicos (D2), acceso a servicios y equipamientos (D3), y accesibilidad y entorno físico (D4) |
| Fuentes | Censo 2022 (INEC), cartografía del INEC, Geoportal Metropolitano de Quito, OpenStreetMap y Copernicus GLO-30 |
| Registros | 7 175 sectores con los 16 indicadores, construidos a partir de 4 648 783 registros de personas, hogares y viviendas |
| Referencia externa | Porcentaje de población con Necesidades Básicas Insatisfechas (NBI). **No entra al modelo**; se usa solo para evaluarlo. |

El detalle de las fuentes está en `GOBERNANZA_DATOS.md` y en `datos/catalogo_datos.csv`.

## 4. Procedimiento

1. Orientar los indicadores para que un valor alto signifique mayor necesidad.
2. Estandarizarlos (puntaje z).
3. Verificar la adecuación de los datos: KMO = 0,906 y prueba de Bartlett con p < 0,001.
4. Aplicar el PCA y retener los componentes con valor propio > 1: tres componentes, 61,3 % de la varianza.
5. Rotar con varimax y calcular los pesos con el procedimiento de la OCDE (Nardo et al., 2005).
6. Calcular el índice de prioridad (de 0 a 100).
7. Agrupar los sectores con K-means sobre los componentes, con k de 3 a 6 y 20 inicializaciones; se eligió k = 3 por la mayor silueta.

## 5. Métricas de evaluación

| Métrica | Criterio | Resultado |
|---|---|---|
| ρ de Spearman del índice con el NBI | ≥ 0,50 | 0,760 (IC 95 %: 0,747 a 0,771) |
| Silueta media de los niveles | ≥ 0,25 | 0,383 |
| ρ con el NBI sin los indicadores comunes (10 indicadores) | Informativo | 0,502 |
| Estabilidad de K-means: ARI medio en 100 remuestreos bootstrap | Informativo | 0,950 |
| Estabilidad por nivel: Jaccard medio | > 0,75 | Alta 0,945; Media 0,950; Baja 0,982 |
| Coincidencia con Ward (ARI) | Informativo | 0,506 |
| Correlación con el índice ponderado por expertos (AHP) | Informativo | 0,979 |
| Sectores en el mismo nivel con los pesos AHP | Informativo | 95,0 % |
| I de Moran del índice | Informativo | 0,875 (p = 0,001) |

Decisión: se rechaza H0 porque se cumplen los dos umbrales.

## 6. Resultados por grupo (equidad)

| Estrato | Sectores | ρ con el NBI | Prioridad alta | Prioridad media |
|---|---|---|---|---|
| Urbano | 4 754 | 0,694 | 32 sectores (7 340 personas) | 1 062 sectores (396 190 personas) |
| Rural | 2 421 | 0,842 | 282 sectores (54 524 personas) | 1 048 sectores (363 977 personas) |

El índice es consistente con el NBI dentro de cada estrato, no solo entre lo urbano y lo rural. La prioridad alta es sobre todo rural porque allí se concentran el aislamiento y la falta de servicios básicos; la prioridad media se reparte casi por igual en población urbana y rural.

## 7. Limitaciones

- Las distancias se miden en línea recta y subestiman la dificultad de acceso en zonas de montaña.
- Los servicios de salud y educación provienen de OpenStreetMap, cuya cobertura puede ser menor en zonas rurales.
- El censo es de 2022 y las capas geoespaciales de 2026.
- El NBI comparte componentes con el modelo; la evaluación sin los indicadores comunes reduce, pero no elimina, este efecto.
- La orientación de la densidad de población supone que una densidad baja encarece los servicios; en sectores urbanos de baja densidad y altos ingresos puede elevar el índice sin que exista carencia.
- El contraste AHP se basa en 3 expertos con juicios consistentes.
- Los dos grupos fueron estadísticamente más nítidos (silueta 0,661); se eligieron tres porque la priorización necesita distinguir una prioridad media.

## 8. Consideraciones éticas

- **Estigmatización:** un mapa de "sectores prioritarios" puede leerse como un mapa de "sectores problemáticos". Los resultados deben presentarse como necesidad de inversión, no como una calificación de la población.
- **Exclusión:** los 27 sectores sin polígono y los 4 sin datos completos no reciben índice; su población (341 personas) debe considerarse por otros medios.
- **Transparencia:** las fuentes, el código y las decisiones son públicos para que cualquier actor pueda revisar el modelo.
- **Decisión humana:** el modelo informa la decisión; no la reemplaza.

## 9. Mantenimiento

Para actualizar el modelo se vuelven a ejecutar los notebooks 00 a 11 con las fuentes nuevas. Con un nuevo censo hay que revisar los códigos de sector y las variables.

## Referencias

Mitchell, M., Wu, S., Zaldivar, A., Barnes, P., Vasserman, L., Hutchinson, B., Spitzer, E., Raji, I. D., y Gebru, T. (2019). Model cards for model reporting. En *Proceedings of the Conference on Fairness, Accountability, and Transparency* (pp. 220-229). ACM. https://doi.org/10.1145/3287560.3287596

Nardo, M., Saisana, M., Saltelli, A., Tarantola, S., Hoffmann, A., y Giovannini, E. (2005). *Handbook on constructing composite indicators: Methodology and user guide* (OECD Statistics Working Papers, 2005/3). OECD Publishing. https://doi.org/10.1787/533411815016
