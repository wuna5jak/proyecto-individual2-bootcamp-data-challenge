# Resumen del trabajo

## Tema
**Google Trends "Trending now" – España, últimas 24 horas (29–30/11/2026).** Datos abiertos, gratuitos y actuales, exportados como CSV con **431 tendencias**. Entre las principales tendencias estaban "pedro sanchez dimite", las elecciones y partidos de fútbol.

## Qué hice
1. Exporté el CSV desde Google Trends.
2. Lo cargué en un **notebook de Jupyter en VS Code** con pandas y lo mostré como tabla.
3. Limpié los datos: renombré las columnas y eliminé un carácter invisible de las fechas.
4. Cargué los datos en **MySQL**.
5. Escribí una **consulta SQL** que reconstruye la vista de Google Trends (volumen, hora de inicio, activa/duración, búsquedas relacionadas) y la convertí en una tabla Markdown.
6. Respondí las preguntas del reto en un **archivo .md**: unidad de observación, población y muestra, granularidad y limitaciones.

## Mis retos y errores
- **Ruta de archivo incorrecta:** usé en `read_csv` la ruta del notebook (`.ipynb`) en lugar de la del CSV, lo que provocó un `ParserError`.
- **`print(df.head())`** solo mostraba texto plano y 5 filas. Para ver una tabla de verdad, tuve que dejar `df` solo en la última línea de la celda.
- **Codificación:** "españa" aparecía como "espaÃ±a" en la vista previa de la importación en MySQL (un problema de UTF-8).
- **Filas perdidas:** el asistente de importación de MySQL Workbench solo importó 309 de las 431 filas, sin mostrar ningún error. Lo resolví enviando los datos directamente desde Python a MySQL (`to_sql` con SQLAlchemy).
- **Sintaxis de Python:** pegué el SQL en Python sin las comillas `"""` alrededor, lo que dio un `SyntaxError`.
- **Tipos de datos:** "Search volume" es texto (`500K+`), no un número, así que no se ordena bien. En el SQL hubo que convertirlo primero a número.

## En qué me ayudó la IA
Buscar la fuente de datos, explicar los errores, escribir el código de limpieza y la consulta SQL, dar los pasos en MySQL Workbench y redactar las respuestas del .md. Yo ejecuté todo, detecté los problemas y comprobé los resultados (por ejemplo, comparando el número de filas entre pandas y MySQL).

## Aprendizajes clave
- Comprobar siempre el número de filas después de cada importación. Las herramientas pueden perder datos sin avisar.
- Fijarse en cómo se guardan los datos, no solo en cómo se ven: texto o números, fechas, codificación.


## Resultado

| Tendencia                                      | Volumen   | Inicio      | Estado    | Búsquedas relacionadas                                                                                                         |
|:-----------------------------------------------|:----------|:------------|:----------|:-------------------------------------------------------------------------------------------------------------------------------|
| deportivo - barcelona                          | 500K+     | 29/11 15:30 | Duró 17 h | posiciones de deportivo la coruña contra fc barcelona, depor barca, deportivo vs barcelona + 59 más                            |
| pedro sanchez dimite                           | 500K+     | 30/11 06:20 | Activa    | pedro sanchez, sanchez dimite, dimite pedro sanchez + 177 más                                                                  |
| quien gano las elecciones en españa            | 200K+     | 29/11 17:10 | Activa    | scaños elecciones 2026, noticias españa, quien gano las elecciones + 154 más                                                   |
| quien ha ganado las elecciones                 | 200K+     | 29/11 18:20 | Activa    | quien ha ganado las elecciones en españa, resultados elecciones generales 2026, quien es el presidente de españa + 123 más     |
| copa davis                                     | 100K+     | 29/11 18:50 | Duró 5 h  | tenis copa davis carlos alcaraz, la septima directo, copa davis 2026 + 37 más                                                  |
| real sociedad - sevilla                        | 100K+     | 29/11 20:10 | Duró 14 h | sevilla fc, real sociedad, real sociedad sevilla + 14 más                                                                      |
| arsenal - manchester city                      | 50K+      | 29/11 16:50 | Duró 8 h  | arsenal vs man city, arsenal, arsenal vs manchester city + 7 más                                                               |
| celta de vigo - villarreal                     | 50K+      | 29/11 17:40 | Duró 18 h | celta, celta hoy, celta de vigo + 6 más                                                                                        |
| upn                                            | 50K+      | 29/11 19:10 | Activa    | upn partido, upn pp, eh bildu + 6 más                                                                                          |
| antena 3                                       | 50K+      | 29/11 19:50 | Duró 17 h | la 1, la septima tv, antena3 + 2 más                                                                                           |
| irene montero                                  | 50K+      | 29/11 20:10 | Activa    | podemos, ione belarra, podemos elecciones + 20 más                                                                             |
| cope directo                                   | 50K+      | 29/11 20:20 | Duró 13 h | frente amplio quienes son, cuando empieza el escrutinio, como va el recuento de votos + 51 más                                 |
| mapa electoral españa 2026                     | 50K+      | 29/11 21:30 | Activa    | otos por municipios 2026, resultados elecciones por municipios, mapa elecciones + 47 más                                       |
| senado elecciones 2026                         | 50K+      | 29/11 22:10 | Activa    | resultados senado 2026, resultados senado, elecciones senado + 28 más                                                          |
| pilar garcía de la granja                      | 50K+      | 30/11 11:20 | Activa    | ubida pensiones 2027 última hora, hacienda                                                                                     |
| r.c.d. mallorca - castellón                    | 20K+      | 29/11 15:30 | Duró 6 h  | osiciones de r.c.d. mallorca contra club deportivo castellón, mallorca fc, rcd mallorca + 5 más                                |
| cádiz - córdoba                                | 20K+      | 29/11 17:40 | Duró 6 h  | siciones de cádiz club de fútbol contra córdoba club de fútbol, cadiz cf, cordoba cf + 1 más                                   |
| cuantos escaños son mayoría absoluta en españa | 20K+      | 29/11 19:50 | Duró 5 h  | ntos votos son un escaño, cuanto es la mayoria absoluta en españa, cuantos votos necesita cada partido para un escaño + 18 más |
| rtve                                           | 20K+      | 29/11 20:00 | Duró 4 h  | —                                                                                                                              |
| adelante andalucía                             | 20K+      | 29/11 20:10 | Duró 5 h  | delante andalucía es de izquierdas o derechas, cuatro, jose ignacio garcia + 4 más                                             |