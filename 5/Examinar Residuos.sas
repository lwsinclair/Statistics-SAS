/* Activa la generación de gráficos con la opción de mapa de imágenes activada */
ods graphics / imagemap=on;

/* Ejecuta el procedimiento REG para regresión lineal en el conjunto de datos STAT1.BodyFat2 */
proc reg data=STAT1.BodyFat2 
         plots(only)=(QQ RESIDUALBYPREDICTED RESIDUALS);
   /* Define el modelo FORWARD donde PctBodyFat2 es la variable dependiente y 
      Abdomen, Weight, Wrist, y Forearm son las variables independientes */
   FORWARD: model PctBodyFat2 = Abdomen Weight Wrist Forearm;
   /* Utiliza la variable Case para identificar observaciones individuales en los gráficos */
   id Case;
   /* Establece el título para los gráficos de diagnóstico */
   title 'FORWARD Model - Plots of Diagnostic Statistics';
run;
/* Finaliza el procedimiento REG */
quit;
