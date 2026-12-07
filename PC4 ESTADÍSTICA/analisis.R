# 1. Leer la base de datos guardada en la carpeta de datos
datos <- read.csv("datos/practica.csv", stringsAsFactors = FALSE)

# 2. Revisar dimensiones, primeros registros y rangos validos
nrow(datos)
ncol(datos)
head(datos)

stopifnot(all(is.na(datos$horas) | datos$horas >= 0))
stopifnot(all(is.na(datos$puntaje) | (datos$puntaje >= 0 & datos$puntaje <= 20)))

# 3. Separar registros completos (sin NA) e identificar excluidos
completos <- complete.cases(datos[, c("horas", "puntaje")])
datos_limpios <- datos[completos, ]

nrow(datos)          # Recibidos: 11
nrow(datos_limpios)  # Analizados: 10
datos$id[!completos] # Excluido: E11

# 4. Calcular media y desviacion estandar muestral en los 10 pares completos
mean(datos_limpios$horas)
sd(datos_limpios$horas)
mean(datos_limpios$puntaje)
sd(datos_limpios$puntaje)

# 5. Dibujar el grafico de dispersion con ejes rotulados
plot(
  x = datos_limpios$horas,
  y = datos_limpios$puntaje,
  xlab = "Horas semanales de practica en R",
  ylab = "Puntaje en evaluacion (0 a 20)",
  main = "Horas de practica vs. puntaje obtenido",
  pch = 19,
  col = "#1b4f72"
)

# 6. Prueba bilateral de correlacion de Pearson (alfa = 0.05)
prueba <- cor.test(datos_limpios$horas, datos_limpios$puntaje,
                   method = "pearson", alternative = "two.sided", conf.level = 0.95)
prueba

# 7. Crear carpeta resultados/ si no existe y exportar los 4 archivos requeridos
dir.create("resultados", showWarnings = FALSE, recursive = TRUE)

resumen <- data.frame(
  registros_recibidos = nrow(datos),
  registros_analizados = nrow(datos_limpios),
  registros_excluidos = sum(!completos),
  excluido_id = paste(datos$id[!completos], collapse = ", "),
  media_horas = mean(datos_limpios$horas),
  sd_horas = sd(datos_limpios$horas),
  media_puntaje = mean(datos_limpios$puntaje),
  sd_puntaje = sd(datos_limpios$puntaje)
)
write.csv(resumen, "resultados/resumen.csv", row.names = FALSE)

png("resultados/dispersion.png", width = 800, height = 600, res = 120)
plot(
  x = datos_limpios$horas,
  y = datos_limpios$puntaje,
  xlab = "Horas semanales de practica en R",
  ylab = "Puntaje en evaluacion (0 a 20)",
  main = "Horas de practica vs. puntaje obtenido",
  pch = 19,
  col = "#1b4f72"
)
abline(lm(puntaje ~ horas, data = datos_limpios), col = "#c0392b", lwd = 2)
dev.off()

texto_corr <- c(
  "=== PRUEBA BILATERAL DE CORRELACION DE PEARSON (ALFA = 0.05) ===",
  sprintf("Registros recibidos: %d | Analizados (pares completos): %d | Excluidos: %d (%s)",
          nrow(datos), nrow(datos_limpios), sum(!completos), datos$id[!completos]),
  sprintf("Media horas: %.2f (DE = %.2f) | Media puntaje: %.2f (DE = %.2f)",
          mean(datos_limpios$horas), sd(datos_limpios$horas),
          mean(datos_limpios$puntaje), sd(datos_limpios$puntaje)),
  sprintf("n = %d | r = %.4f | p-valor = %.6f | IC 95%% = [%.4f, %.4f]",
          nrow(datos_limpios), unname(prueba$estimate), prueba$p.value,
          prueba$conf.int[1], prueba$conf.int[2]),
  "",
  "=== INTERPRETACION ===",
  sprintf("Se encontro una asociacion lineal positiva y muy alta (r = %.4f) entre las horas semanales de practica en R y el puntaje obtenido (n = %d pares completos; se excluyo a E11 por puntaje faltante).",
          unname(prueba$estimate), nrow(datos_limpios)),
  sprintf("Con alfa = 0.05 y p = %.6f (IC 95%%: [%.4f, %.4f]), se rechaza la hipotesis nula de correlacion cero, indicando evidencia estadisticamente significativa de asociacion lineal positiva.",
          prueba$p.value, prueba$conf.int[1], prueba$conf.int[2]),
  "Limitacion: al tratarse de una muestra pequena (n = 10 pares completos de 11 registros simulados) y un diseno no experimental, el resultado muestra asociacion lineal pero no demuestra causalidad ni permite generalizaciones amplias."
)
writeLines(texto_corr, "resultados/correlacion.txt")
writeLines(capture.output(sessionInfo()), "resultados/sesion.txt")