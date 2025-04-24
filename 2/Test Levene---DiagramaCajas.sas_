
/*proc contents data= STAT1.garlic;
   
run;


proc print data= STAT1.garlic;
   
run;

*/

proc means data=stat1.garlic; 
   var BulbWt; /*Variable de cambio*/
   class Fertilizer; /*Clases del análisis*/
   title 'Descriptive Statistics of BulbWt by Fertilizer';
run;


proc sgplot data=stat1.garlic;
    vbox BulbWt / category=Fertilizer /* La declaración vbox crea un diagrama de cajas para la variable BulbWt*/ /*Separa las variable de cambio y clases*/
                  connect=mean; /*Muestra las medias*/
    title "Bulb Weight Differences across Fertilizers";
run;



/* Habilita la generación de gráficos de salida */
ods graphics;

/* El procedimiento GLM (General Linear Model) se utiliza para realizar análisis de regresión lineal general y ANOVA */
proc glm data=stat1.garlic plots=diagnostics;
    /* La declaración CLASS se utiliza para especificar las variables categóricas (clasificación) */
    class Fertilizer;
    
    /* La declaración MODEL especifica el modelo a ajustar */
    /* BulbWt es la variable dependiente y Fertilizer es la variable independiente (predictora) */
    model BulbWt=Fertilizer;
    
    /* La declaración MEANS calcula las medias de la variable dependiente para cada nivel de la variable categórica */
    /* La opción HOVTEST=levene realiza la prueba de homogeneidad de varianzas de Levene */
    means Fertilizer / hovtest=levene;
    
    /* Establece el título del gráfico y del análisis */
    title "One-Way ANOVA with Fertilizer as Predictor";
run;
quit;

/* Restablece el título predeterminado */
title;
/*Dado que aplicamos el ANOVA, tenemos el p-value de 0.0013 y un nivel de confianza de 0.05 
Entonces podemos entender que podemos rechazar la hipotesis nula de que todos tengan un comportamiento igual
Esto es que al menos un tratamiento es difenrete de otro

*/
/*HOMOGENEIDAD DE VARIANZAS*/

/*

El test de levene nos otorga un p-value de 0.2257 comparado con un nivel de sig. de 0.05 
p-value > alpha lo que nos indica que no se puede rechazar la hipotesis nula de homogeneidad de varianzas



*/

