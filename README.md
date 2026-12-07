# Modelo territorial para priorizar inversiones públicas en Quito

Integración de información geoespacial y socioeconómica en los sectores censales del cantón Quito.

Trabajo de Fin de Máster · Maestría en Ciencia de Datos y Máquinas de Aprendizaje con mención en Inteligencia Artificial · Universidad Internacional del Ecuador (UIDE) · 2026

**Autores (Grupo 1):** Esteban Javier Guachamín Sánchez ([@esteban-guachamin](https://github.com/esteban-guachamin)), Kevin Santiago Iza Quillupangui ([@Kevinsiq](https://github.com/Kevinsiq)) y Brayan Alexis Morales Chulde ([@BrayanMorales26](https://github.com/BrayanMorales26))
**Tutora:** Mgs. María del Carmen Salazar Torres

---

## Resumen ejecutivo

**Problema.** Para planificar la inversión pública hay que saber dónde se concentran las necesidades de la población. En Quito esa información está repartida entre el censo y varias capas geoespaciales, y las priorizaciones disponibles trabajan por parroquia, una escala que oculta las diferencias internas.

**Solución.** Un modelo que integra 16 indicadores socioeconómicos y territoriales en los 7,179 sectores censales del cantón, obtiene sus pesos de los propios datos con análisis de componentes principales (PCA) y agrupa los sectores en tres niveles de prioridad con K-means.

**Resultados principales.**

| Resultado | Valor |
|---|---|
| Sectores analizados | 7,175 de 7,179 (99.9%) |
| Registros del censo procesados | 4,648,783 (personas, hogares y viviendas) |
| Varianza explicada por 3 componentes | 61.3% |
| Correlación del índice con el NBI (ρ de Spearman) | .760 |
| Silueta de los tres niveles | .383 |
| Estabilidad de los niveles (ARI bootstrap) | .949 |
| Coincidencia con el índice ponderado por expertos (AHP) | ρ = .979 |
| Sectores en prioridad alta | 313 (61,688 personas) |
| Sectores en prioridad media | 2,111 (760,343 personas) |

La hipótesis del trabajo se acepta: el índice se asocia con el NBI con ρ ≥ .50 y los niveles están diferenciados (silueta ≥ .25).

## Estructura del repositorio

```
├── README.md                 este archivo
├── GOBERNANZA_DATOS.md       reglas de datos, licencias, privacidad, calidad y fichas de las fuentes
├── FICHA_MODELO.md           propósito, uso, métricas y limitaciones del modelo
├── DECISIONES.md             registro de decisiones metodológicas
├── CITATION.cff              cómo citar este repositorio
├── LICENSE                   licencia MIT del código
├── requirements.txt          dependencias con versiones fijas (Python 3.11)
├── ejecutar.sh               ejecuta los notebooks en orden: ./ejecutar.sh 00 01 02
├── .devcontainer/            entorno listo para GitHub Codespaces
├── datos/
│   ├── catalogo_datos.csv    inventario de fuentes (URL, licencia, fecha, SHA-256)
│   ├── bronce/               datos crudos tal como se descargan (no se suben; ver su README)
│   ├── plata/                datos limpios y estandarizados
│   ├── oro/                  indicadores, base territorial y resultados
│   └── diccionario/          descripción de cada tabla de plata y oro
├── notebooks/                análisis completo, en orden de ejecución
└── resultados/
    ├── tablas/               tablas del documento (CSV, numeradas como en el TFM)
    ├── figuras/              figuras del documento (PNG, 300 dpi)
    ├── experimentos.csv      variantes evaluadas y sus métricas
    ├── mapa_interactivo.html consulta del índice y el nivel de cada sector
    └── tablas_tfm.xlsx       todas las tablas del documento en un libro
```

Los datos siguen la **arquitectura de medallón**: bronce (crudo), plata (limpio y estandarizado) y oro (listo para el análisis). Cada notebook lee de una capa y escribe en la siguiente.

## Orden de ejecución

| Notebook | Fase CRISP-DM | Qué hace | Lee | Escribe |
|---|---|---|---|---|
| `00_bronce_descarga` | Comprensión de los datos | Descarga las fuentes y registra fecha y SHA-256 | Internet | bronce |
| `01_plata_censo` | Preparación | Filtra Quito y construye el código de sector | bronce | plata |
| `02_plata_cartografia_y_capas` | Preparación | Sectores, manzanas, capas del Geoportal, OSM y relieve en EPSG:32717 | bronce | plata |
| `03_oro_indicadores_censales` | Preparación | 8 indicadores censales y NBI por sector | plata | oro |
| `04_oro_indicadores_espaciales` | Preparación | 8 indicadores geoespaciales por sector | plata | oro |
| `05_oro_base_territorial_y_seleccion` | Preparación | Integración, cobertura, varianza y colinealidad | oro | oro |
| `06_exploracion` | Comprensión de los datos | Descriptivos, distribuciones y correlaciones | oro | resultados |
| `07_modelo_pca_clustering` | Modelado | PCA, varimax, pesos, índice, K-means y Ward | oro | oro |
| `08_evaluacion` | Evaluación | Hipótesis, circularidad, estabilidad, estratos, robustez y equidad | oro | resultados |
| `09_contraste_ramos_y_ahp` | Evaluación | Contraste parroquial y con el panel de expertos | oro, plata | resultados |
| `10_analisis_espacial_y_mapas` | Evaluación y despliegue | I de Moran, LISA, mapas y mapa interactivo | oro | resultados |
| `11_tablas_documento_y_verificacion` | Despliegue | Libro de tablas y verificación de las cifras del documento | resultados | resultados |

## Cómo reproducir el análisis

**Opción 1: GitHub Codespaces (recomendada).** En este repositorio: **Code → Codespaces → Create codespace on main**. El entorno se instala solo. Luego se ejecutan los notebooks en orden.

**Opción 2: en un equipo propio** (macOS, Linux o Windows con WSL), con [uv](https://docs.astral.sh/uv/):

```bash
git clone https://github.com/Kevinsiq/tfm-priorizacion-territorial-quito.git
cd tfm-priorizacion-territorial-quito
uv venv --python 3.11 .venv && source .venv/bin/activate
uv pip install -r requirements.txt
```

Para ejecutar todos los notebooks en orden y guardar sus resultados dentro de cada archivo:

```bash
./ejecutar.sh 00 01 02 03 04 05 06 07 08 09 10 11
```

O uno por uno:

```bash
jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=-1 notebooks/00_bronce_descarga.ipynb
```

También se pueden abrir y ejecutar celda por celda con `jupyter lab` o con VS Code.

Cada notebook termina con una celda de controles de calidad que se detiene si un resultado no coincide con lo esperado. El notebook 11 compara todas las cifras clave con las del documento.

## Requisitos de ejecución

| Recurso | Valor |
|---|---|
| Python | 3.11 |
| Memoria | 8 GB o más |
| Espacio en disco | unos 12 GB (la capa bronce ocupa la mayor parte) |
| Descarga inicial | unos 4.5 GB |
| Fecha de la corrida de referencia | 29 de noviembre de 2026 |
| Tiempo de la corrida completa | unos 25 minutos en un MacBook Pro M1 de 8 GB; la mayor parte es la descarga del notebook 00 |

## Datos y licencias

Todas las fuentes son públicas. El inventario completo, con URL, fecha de descarga, licencia y SHA-256, está en `datos/catalogo_datos.csv`. Las reglas de uso, privacidad y calidad están en `GOBERNANZA_DATOS.md`.

- Censo 2022 y cartografía: Instituto Nacional de Estadística y Censos (INEC).
- Vialidad, equipamientos, Metro, BRT y parroquias: Geoportal Metropolitano de Quito.
- Servicios de salud, educación y paradas de bus: © colaboradores de OpenStreetMap, disponible bajo la licencia ODbL.
- Relieve: Copernicus DEM GLO-30, © DLR e.V. 2010-2014 y © Airbus Defence and Space GmbH 2014-2018, provisto bajo COPERNICUS por la Unión Europea y la ESA.

## Desarrollo

El análisis se desarrolló en noviembre de 2026 en un repositorio de trabajo del grupo, con
scripts y pruebas sucesivas. Este repositorio es la versión ordenada para la entrega: reúne el mismo cálculo en
notebooks secuenciales, con la documentación y los controles de calidad. Las decisiones tomadas durante el
desarrollo están en `DECISIONES.md`.

## Uso de inteligencia artificial

En el desarrollo de este trabajo se utilizó Claude (Anthropic), un modelo de inteligencia artificial generativa,
como herramienta de apoyo para escribir y depurar el código de los notebooks, preparar borradores iniciales de la
documentación y revisar el formato y la coherencia de las cifras. Las decisiones metodológicas, la interpretación de
los resultados y las conclusiones son responsabilidad de los autores. Todas las cifras se obtienen al ejecutar los
notebooks de este repositorio con las fuentes públicas indicadas. La declaración completa está en el documento del TFM.

## Cómo citar

Ver `CITATION.cff` o usar el botón **Cite this repository** de GitHub.

## Licencia

El código se publica bajo la licencia MIT. Los datos conservan la licencia de su fuente.
