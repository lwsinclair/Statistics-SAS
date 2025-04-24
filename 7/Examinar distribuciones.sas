/* Desactiva la generación de gráficos ODS */
ods graphics off;

/* Inicia el procedimiento FREQ para calcular frecuencias de variables categóricas */
proc freq data=STAT1.safety;
   /* Especifica las variables para las cuales se desean calcular las frecuencias */
   tables Unsafe Type Region Size;
   /* Define el título del reporte */
   title "Safety Data Frequencies";
run;

/* Reactiva la generación de gráficos ODS */
ods graphics on;



