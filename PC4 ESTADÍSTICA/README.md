# PC4 Estadistica - Practica de Correlacion en R

## Estructura del proyecto
- datos/practica.csv: base de datos original con 11 registros (E01 a E11).
- analisis.R: script reproducible que valida datos, calcula estadisticos descriptivos, ejecuta la prueba bilateral de correlacion de Pearson (alfa = 0.05) y exporta los resultados.
- resultados/: carpeta generada automaticamente con resumen.csv, dispersion.png, correlacion.txt y sesion.txt.

## Como ejecutar
1. Abrir el proyecto en RStudio.
2. Ejecutar source("analisis.R") en la consola.

## Resumen de resultados
De 11 registros recibidos se analizaron 10 pares completos (se excluyo E11 por dato faltante). Se encontro una asociacion lineal positiva alta y estadisticamente significativa entre las horas semanales de practica en R y el puntaje obtenido (r = 0.9461, p < 0.0001, IC 95% [0.7834, 0.9875]). Por ser una muestra pequena y simulada, no se demuestra causalidad.