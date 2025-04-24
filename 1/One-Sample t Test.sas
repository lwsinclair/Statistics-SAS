/* Define una macro variable llamada "interval" que contiene las variables BodyTemp y HeartRate */
%let interval=BodyTemp HeartRate;

/* Activa la generación de gráficos ODS */
ods graphics;

/* Selecciona solo el histograma para que se visualice en la salida de ODS */
ods select histogram;

/*  sin imprimir resultados estadísticos en el listado */
proc univariate data=stat1.NormTemp noprint;

    /* Especifica las variables a analizar usando la macro variable "interval" */
    var &interval;
    
    /* Genera histogramas para las variables especificadas, con superposiciones de curvas normales y de núcleo */
    histogram &interval / normal kernel;
    
    /* Inserta en el histograma el número de observaciones, la media y la desviación estándar, */
    inset n mean std / position=ne;/* los coloca en la esquina noreste del gráfico con potition*/
    
    /* Añade un título al gráfico */
    title "Interval Variable Distribution Analysis";
run;


/* Ejecuta el procedimiento TTEST en el conjunto de datos stat1.NormTemp */
proc ttest data=stat1.NormTemp 
h0=98.6 plots(only shownull)=interval; /*para probar si la temperatura corporal media es igual a 98.6 grados */
    /* Especifica la variable BodyTemp para el test */
    var BodyTemp;
    
    /* Añade un título al gráfico */
    title 'Testing Whether the Mean Body Temperature=98.6';
run;

/* Limpia el título */
title;
