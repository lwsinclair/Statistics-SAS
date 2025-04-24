ods graphics;

/* Selecciona los gráficos y tablas que se desean ver en la salida */
ods select lsmeans diff diffplot controlplot;

/* El procedimiento GLM (General Linear Model) se utiliza para realizar análisis de regresión lineal general y ANOVA */
proc glm data=STAT1.Garlic 
         plots(only)=(diffplot(center) controlplot);
    /* La declaración CLASS se utiliza para especificar las variables categóricas (clasificación) */
    class Fertilizer;

    /* La declaración MODEL especifica el modelo a ajustar */
    /* BulbWt es la variable dependiente y Fertilizer es la variable independiente (predictora) */
    model BulbWt=Fertilizer;

    /* La declaración LSMEANS calcula las medias de los cuadrados mínimos para los niveles de la variable categórica */
    /* pdiff=all solicita todas las comparaciones de diferencias entre los niveles de Fertilizer */
    /* adjust=tukey ajusta las comparaciones de las medias usando el método de Tukey para controlar la tasa de error familiar */
    Tukey: lsmeans Fertilizer / pdiff=all adjust=tukey;
    
    
    /*Tukey: lsmeans Fertilizer / pdiff=all adjust=tukey;: Calcula las medias de los cuadrados 
    mínimos para cada nivel de Fertilizer y realiza todas las comparaciones de diferencias entre 
    estas medias, ajustando los valores p usando el método de Tukey para controlar 
    la tasa de error familiar.
    
    */

    /* Establece el título del gráfico y del análisis */
    title "Post-Hoc Analysis of ANOVA - Fertilizer as Predictor";
run;
quit;

/* Restablece el título predeterminado */
title;

/*Código para aplicar el diagra de Dunett*/


ods select lsmeans diff diffplot controlplot;
proc glm data=STAT1.Garlic 
         plots(only)=(diffplot(center) controlplot);
   class Fertilizer;
   model BulbWt=Fertilizer;
   Dunnett:lsmeans Fertilizer / pdiff=control('4') adjust=dunnett;
   title "Post-Hoc Analysis of ANOVA - Fertilizer as Predictor";
run;
quit;

title;



/*Perform unadjusted tests of all pairwise comparisons to see

what would happen if the multi-test adjustments were not made.

*/



proc glm data=STAT1.Garlic 
         plots(only)=(diffplot(center) controlplot);
   class Fertilizer;
   model BulbWt=Fertilizer;
   No_Adjust: lsmeans Fertilizer / pdiff=all adjust=t;
   title "Post-Hoc Analysis of ANOVA - Fertilizer as Predictor";
run;
quit;

title;

