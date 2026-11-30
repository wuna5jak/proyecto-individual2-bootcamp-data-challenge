# proyecto-individual2-bootcamp-data-challenge

# EN What are we observing? – Google search trends (Spain, 29–30 Nov 2026)

Data Analyst bootcamp challenge: find an open-access dataset and analyse its **unit of observation**, **population and sample**, and **granularity**.

## Dataset
- **Source:** [Google Trends – Trending now](https://trends.google.com/trending?geo=ES), Spain, past 24 hours
- **Records:** 431 search trends
- **Columns:** trend, search volume, started, ended, related searches (trend breakdown), explore link
- **Access:** open and free (CSV export)

## What was done
1. Exported the CSV from Google Trends.
2. Loaded, explored and cleaned the data with **Python (pandas)** in a Jupyter notebook.
3. Loaded the data into **MySQL** from Python (SQLAlchemy).
4. Wrote an **SQL** query that rebuilds the Google Trends view (top 20 by volume, status, duration, related searches).
5. Wrote an analysis of the dataset: unit of observation, population and sample, granularity and limitations.

## Files
| File | Content |
|---|---|
| `trending_ES_1d_20261130-1421.csv` | Original data exported from Google Trends |
| `trends_clean.csv` | Cleaned data (renamed columns, fixed dates) |
| `Busqueda google 24 h 29.11-30.11 data notebook.ipynb` | Notebook with loading, cleaning, MySQL export and SQL query |
| `Reto dataset google trends ES.md` | Challenge answers in Spanish (unit of observation, population/sample, granularity) |
| `proceso_resultado.md` | Summary of the process, challenges and lessons learned (Spanish) |

## Tools
Python (pandas, SQLAlchemy, PyMySQL, tabulate) · Jupyter · VS Code · MySQL / MySQL Workbench

## Main takeaway
The dataset shows **which topics trigger sudden spikes of attention** in Spain, but it is **not representative of the whole population**: it only covers Google users, and only the searches Google's algorithm classifies as "trending". Search volume is given in approximate ranges (e.g. `500K+`).



# ES ¿Qué estamos observando? – Tendencias de búsqueda en Google (España, 29–30/11/2026)

Reto del bootcamp de Data Analyst: encontrar un dataset de acceso abierto y analizar su **unidad de observación**, **población y muestra**, y **granularidad**.

## Dataset
- **Fuente:** [Google Trends – Trending now](https://trends.google.com/trending?geo=ES), España, últimas 24 horas
- **Registros:** 431 tendencias de búsqueda
- **Columnas:** tendencia, volumen de búsqueda, inicio, fin, búsquedas relacionadas, enlace
- **Acceso:** abierto y gratuito (exportación CSV)

## Qué se hizo
1. Exportación del CSV desde Google Trends.
2. Carga, exploración y limpieza de datos con **Python (pandas)** en un notebook de Jupyter.
3. Carga de los datos en **MySQL** desde Python (SQLAlchemy).
4. Consulta **SQL** que reconstruye la vista de Google Trends (top 20 por volumen, estado, duración, búsquedas relacionadas).
5. Análisis escrito del dataset: unidad de observación, población y muestra, granularidad y limitaciones.

## Archivos
| Archivo | Contenido |
|---|---|
| `trending_ES_1d_20261130-1421.csv` | Datos originales exportados de Google Trends |
| `trends_clean.csv` | Datos limpios (columnas renombradas, fechas corregidas) |
| `Busqueda google 24 h 29.11-30.11 data notebook.ipynb` | Notebook con la carga, limpieza, exportación a MySQL y consulta SQL |
| `Reto dataset google trends ES.md` | Respuestas del reto (unidad de observación, población/muestra, granularidad) |
| `proceso_resultado.md` | Resumen del proceso, retos y aprendizajes |

## Herramientas
Python (pandas, SQLAlchemy, PyMySQL, tabulate) · Jupyter · VS Code · MySQL / MySQL Workbench

## Conclusión principal
El dataset muestra **qué temas generan picos repentinos de atención** en España, pero **no es representativo de toda la población**: solo incluye usuarios de Google y las búsquedas que el algoritmo de Google considera "tendencia". El volumen se da en rangos aproximados (p. ej. `500K+`).
