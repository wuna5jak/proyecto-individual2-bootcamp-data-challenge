# Reto: Análisis de un dataset Open Access

## Paso 1. Dataset seleccionado

**Nombre:** Google Trends – *Trending now* (Tendencias de búsqueda), España, últimas 24 horas
**Fuente:** Google Trends – https://trends.google.com/trending?geo=ES
**Archivo:** `trending_ES_1d_20261130-1421.csv` (exportado el 30/11/2026 a las 14:21)
**Acceso:** abierto y gratuito; se descarga directamente desde la web con *Export → CSV*, sin registro ni pago.
**Documentación:** página de ayuda de Google Trends sobre "Trending now", que explica cómo se detectan las tendencias y cómo se calcula el volumen de búsqueda.
**Número de registros:** [N] filas *(comprobar con `len(df)`)*

**Columnas:**

| Columna | Descripción |
|---|---|
| `Trends` | Búsqueda principal que da nombre a la tendencia |
| `Search volume` | Volumen aproximado de búsquedas, en rangos (p. ej. `500K+`, `200K+`) |
| `Started` | Fecha y hora en que empezó la tendencia |
| `Ended` | Fecha y hora en que terminó (vacío si sigue activa) |
| `Trend breakdown` | Búsquedas relacionadas que Google agrupa dentro de la misma tendencia |
| `Explore link` | Enlace a la exploración detallada en Google Trends |

---

## Paso 2. Investigación del dataset

### A. Unidad de observación

**¿Qué representa cada fila?**
Cada fila representa una **tendencia de búsqueda**: un tema o una consulta cuyas búsquedas en Google aumentaron de forma notable en España durante un periodo concreto. Algunos ejemplos son "pedro sanchez dimite", "deportivo - barcelona" y "quien ha ganado las elecciones".

**¿Cuál es la unidad de observación?**
La unidad de observación es un **evento de interés colectivo**: un pico de búsquedas sobre un tema, en un territorio (España) y en una ventana de tiempo, con inicio y, en su caso, fin. La fila no representa a una persona ni una búsqueda individual. Representa un fenómeno agregado: muchas personas buscando lo mismo a la vez.

**¿Existe un identificador único?**
El dataset no tiene una columna de ID formal. En la práctica, el campo `Trends` (el texto de la búsqueda principal) funciona como identificador, porque cada tendencia aparece una sola vez. El `Explore link` también es único por fila.
Aun así, hay un matiz importante: **el mismo acontecimiento puede aparecer en varias filas**. Por ejemplo, "quien ha ganado las elecciones" y "quien gano las elecciones en españa" son filas distintas, pero hablan del mismo hecho. El identificador distingue búsquedas, no acontecimientos.

---

### B. Población y muestra

**¿Qué población nos gustaría estudiar?**
Los **intereses y preocupaciones de la población residente en España** entre el 29 y el 30 de noviembre de 2026, es decir, qué temas captaron la atención de la gente en esas fechas.

**¿Qué población representan realmente los datos?**
- **Quién:** personas que hicieron búsquedas en **Google** (web y app) desde España. No incluye a toda la población.
- **Dónde:** España en su conjunto (nivel nacional, sin desglose por comunidad autónoma).
- **Cuándo:** las tendencias activas en las últimas 24 horas antes de la descarga (29/11 – 30/11/2026). Algunas empezaron el día anterior.
- **Qué:** solo las búsquedas que el algoritmo de Google clasificó como **"tendencia"**, es decir, las que crecieron rápidamente respecto a su nivel habitual. No son las búsquedas más frecuentes en términos absolutos: consultas como "tiempo", "YouTube" o "traductor" son enormes pero constantes, así que no aparecen.

**¿Toda la población o una muestra?**
Es una **muestra**, y además una muestra filtrada en dos niveles:
1. De la población española, solo se observan los usuarios de Google.
2. De todas sus búsquedas, solo aparecen las que Google detecta como tendencia.

**¿Cómo se seleccionaron los elementos?**
No hay un muestreo aleatorio. La selección la hace un **algoritmo de Google** que detecta subidas bruscas en el volumen de búsquedas, las agrupa en temas y aplica sus propios filtros (por ejemplo, de contenido sensible o spam). No conocemos los criterios exactos: es una "caja negra".

**¿Qué parte de la población podría no estar representada?**
- Personas que **no usan internet** o lo usan poco (especialmente personas mayores y zonas rurales con peor conexión).
- Quienes buscan en **otros buscadores o plataformas** (Bing, DuckDuckGo, TikTok, YouTube, Instagram, asistentes de IA como ChatGPT).
- Las **personas jóvenes**, cada vez más presentes en redes sociales que en Google para informarse.
- Los **temas de interés estable o minoritario**, que nunca generan un "pico".
- Los **temas locales o regionales**, que quedan diluidos a nivel nacional.
- Las búsquedas **filtradas por Google** (contenido adulto, sensible, etc.).

**¿Es representativa?**
**No del todo.** Sirve para saber **qué acontecimientos generaron más atención repentina** en España, pero no representa los intereses del conjunto de la población:
- Sobrerrepresenta a quienes usan mucho Google y a los temas "de última hora" (política, deporte, noticias).
- Infrarrepresenta las preocupaciones de fondo (vivienda, salud, empleo), que se buscan de forma constante y no generan picos.
- No sabemos quién busca: no hay datos de edad, género ni ubicación.

**Limitaciones para sacar conclusiones**
- **Volumen aproximado y en rangos** (`500K+`, `200K+`): no se pueden hacer cálculos exactos y las tendencias del mismo rango no se pueden ordenar entre sí.
- **Buscar no es lo mismo que opinar ni apoyar:** que mucha gente busque un tema indica interés o curiosidad, no la postura de la gente.
- **Duplicados de un mismo hecho:** varias filas sobre el mismo acontecimiento pueden inflar su peso si se cuentan por separado.
- **Ventana temporal muy corta (24 h):** es una "foto" de un momento concreto y no permite ver tendencias a largo plazo.
- **Algoritmo opaco:** no sabemos exactamente qué entra y qué queda fuera.
- **Datos que cambian:** la misma exportación hecha otro día da resultados distintos, así que es difícil de reproducir.

---

### C. Granularidad

**¿Cuál es la granularidad del dataset?**
**Una fila = una tendencia de búsqueda, a nivel nacional (España), dentro de una ventana temporal**, con:
- el **tiempo** registrado como hora de inicio y de fin, en intervalos de unos 10 minutos;
- el **espacio** a nivel de país;
- el **volumen** en rangos aproximados, no en cifras exactas;
- el **contenido** agrupado: cada tendencia reúne varias búsquedas relacionadas (`Trend breakdown`).

**¿Qué representa cada registro?**
**Un evento agregado en el tiempo.** No es una entidad única (como una persona) ni una búsqueda individual. Es un tema que tuvo un pico de interés en un intervalo de tiempo determinado y que agrupa miles de búsquedas individuales.

**¿Qué perderíamos con una granularidad más agregada?**
Si los datos se resumieran, por ejemplo, por categoría (política, deporte, entretenimiento) o por día:
- No sabríamos **qué temas concretos** se buscaron.
- Perderíamos el **momento exacto** de inicio y fin, y con él la posibilidad de relacionar un pico con un hecho (un partido, un discurso, un resultado electoral).
- No podríamos ver **qué tema empezó antes** o cuánto duró cada uno.
- Desaparecerían las **búsquedas relacionadas**, que ayudan a entender qué quería saber exactamente la gente.

**¿Qué ganaríamos con una granularidad más detallada?**
- **Por región** (comunidad autónoma, provincia o ciudad): ver diferencias territoriales, por ejemplo qué zonas buscan más un partido o un tema político.
- **Volumen exacto y por hora:** dibujar la curva completa de cada tendencia (subida, pico y caída) y comparar temas con precisión.
- **Por dispositivo o canal** (móvil u ordenador, Google web, Noticias, YouTube): entender dónde y cómo se busca.
- **Datos demográficos** (edad, género): saber quién se interesa por cada tema. Esto no es público por motivos de privacidad.
- **A nivel de búsqueda individual:** cada consulta con su hora exacta. Sería el máximo detalle, pero también plantearía problemas de privacidad, y por eso Google no lo publica.

---

## Conclusión

El dataset de Google Trends es una fuente abierta, sencilla y actual para observar **qué temas generan picos de atención en España**. Su unidad de observación es la **tendencia de búsqueda** (un evento agregado), no la persona. Representa solo a **usuarios de Google** y solo los temas que el **algoritmo** considera tendencia, así que no es una muestra representativa de toda la población española. Es útil para detectar **acontecimientos de interés colectivo**, pero no para medir opiniones ni comparar volúmenes con precisión.