
/* En este bloque, se repite el ajuste del modelo 
y se almacena el modelo 
 seleccionado, además de puntuar un nuevo conjunto de datos. */
proc glmselect data=STAT1.ameshousing3
               seed=8675309
               noprint;
   class &categorical / param=ref ref=first;
   model SalePrice=&categorical &interval / 
               selection=stepwise
               (select=aic 
               choose=validate) hierarchy=single;
   partition fraction(validate=0.3333);
   
   /* Se puntúa un nuevo conjunto de datos (ameshousing4) 
   y se guarda en score1. */
   score data=STAT1.ameshousing4 out=score1;
   
   /* Se almacena el modelo seleccionado en store1. */
   store out=store1;
   title "Selecting the Best Model using Honest Assessment";
run;

/* PROC PLM se utiliza para restaurar el modelo almacenado 
y puntuar nuevamente el conjunto de datos ameshousing4. */
proc plm restore=store1;
   score data=STAT1.ameshousing4 out=score2;
run;

/* PROC COMPARE se usa para comparar los resultados 
de puntuación entre score1 y score2 */
/* asegurando que las diferencias sean insignificantes según el criterio especificado. */
proc compare base=score1 compare=score2 criterion=0.0001;
   var P_SalePrice;
   with Predicted;
run;


/*

Does the PROC COMPARE output indicate 
any differences between the predictions produced 
by the two scoring methods?

The two scoring methods produce the same predictions. 

*/