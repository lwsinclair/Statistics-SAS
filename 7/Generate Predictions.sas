ods graphics on; /* Activa las opciones de gráficos para generar gráficos en el procedimiento */
proc logistic data=STAT1.safety plots(only)=(effect oddsratio);
   /* Se inicia el procedimiento LOGISTIC para realizar una regresión logística sobre el conjunto de datos STAT1.safety.
      Se especifica que se generen solo los gráficos de efecto y odds ratio. */
   
   class Region (param=ref ref='Asia') /* Define la variable categórica 'Region' con 'Asia' como referencia */
	     Size (param=ref ref='Small'); /* Define la variable categórica 'Size' con 'Small' como referencia */
   
   model Unsafe(event='1') = Weight Region Size / clodds=pl selection=backward;
   /* Especifica el modelo donde se predice la variable 'Unsafe' (siendo el evento de interés '1') 
      usando 'Weight', 'Region' y 'Size' como predictores.
      Se solicita el cálculo de intervalos de confianza para los odds ratios usando el método perfil de verosimilitud (pl).
      Además, se utiliza la selección de variables por eliminación hacia atrás (backward). */
   
   units Weight = -1;
   /* Ajusta la unidad para la variable 'Weight' para que el odds ratio se interprete como el cambio en la probabilidad
      por cada decremento de una unidad en el peso. */
   
   store isSafe;
   /* Almacena el modelo ajustado en un objeto llamado 'isSafe' para su posterior uso. */
   
   format Size sizefmt.;
   /* Aplica un formato personalizado 'sizefmt.' a la variable 'Size'. */
   
   title 'Logistic Model: Backwards Elimination'; /* Define el título para los resultados generados por este procedimiento */
run; /* Ejecuta el procedimiento LOGISTIC */




/*

Observa que el nivel de referencia para Size se establece 
en 'Small' en la solución, en lugar de '1'. Cuando se aplica 
un formato a una variable en la instrucción CLASS, 
la opción de nivel de referencia debe referirse al valor formateado 
y no al valor interno.

Comparando las estadísticas de ajuste del modelo, 
se puede ver que el AIC (92.629) y SC (100.322) 
son ambos menores en el modelo ajustado por 
el método de eliminación hacia atrás, 119.854 y 124.982, 
respectivamente. Esto indica que el modelo que solo incluye 
Size está funcionando mejor que el modelo que solo incluye Region.

Usando las estadísticas c, también se puede observar una mejora 
más allá del modelo que solo incluye Region, es decir, 
0.818 en este modelo comparado con 0.598 en el modelo anterior.









*/


proc plm restore=isSafe;
   /* Restaura el modelo almacenado previamente en el objeto 'isSafe' */
   
   score data=checkSafety out=scored_cars / ILINK;
   /* Aplica el modelo restaurado a los datos del conjunto 'checkSafety'.
      Genera las predicciones y las guarda en un nuevo conjunto de datos llamado 'scored_cars'.
      La opción / ILINK transforma las predicciones de la escala de logits a la escala original de la probabilidad. */
   
   title 'Safety Predictions using PROC PLM'; /* Define el título para los resultados generados por este procedimiento */
run; /* Ejecuta el procedimiento PLM */

proc print data=scored_cars;
   /* Imprime el conjunto de datos 'scored_cars' que contiene las predicciones */
run; /* Ejecuta el procedimiento PRINT */

