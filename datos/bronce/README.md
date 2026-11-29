# Capa bronce: datos crudos

Esta carpeta contiene los archivos **tal como se descargan** de cada fuente, sin modificaciones. Su contenido
**no se sube a GitHub** porque pesa unos 4,5 GB (y algunos archivos superan el límite de 100 MB de GitHub).
Se llena ejecutando `notebooks/00_bronce_descarga.ipynb`, que además verifica con SHA-256 que cada archivo sea
idéntico al usado en el TFM (columna `sha256_tfm` de `datos/catalogo_datos.csv`).

Contenido después de ejecutar el notebook 00:

| Carpeta | Archivo | Fuente | Tamaño aprox. |
|---|---|---|---|
| `inec/censo2022/` | `BDD_CPV2022_SECTOR_SAV.zip` y su carpeta descomprimida (bases SPSS de personas, hogares y viviendas) | INEC | 0,9 GB (zip) |
| `inec/censo2022/` | `DICCIONARIO_BDD_SECTOR.xlsx` | INEC | 0,2 MB |
| `inec/cartografia/` | `CapaSectores.zip` y su carpeta (`sectores_anonimizados.gpkg`) | INEC | 0,4 GB (zip) |
| `inec/cartografia/` | `GEODATABASE_NACIONAL_2021.zip` y su carpeta (Marco Geoestadístico 2021) | INEC | 2,9 GB (zip) |
| `dem/` | Dos teselas `Copernicus_DSM_COG_10_*_DEM.tif` | Agencia Espacial Europea | 85 MB |
| `osm/` | `ecuador-latest.osm.pbf` (solo si faltan las capas congeladas de OSM en plata) | Geofabrik / OpenStreetMap | 0,2 GB |

Las capas del Geoportal Metropolitano se consultan por servicio web y se guardan directamente en
`datos/plata/geoquito/`, porque no existen como archivo descargable.
