ods graphics on; /* Activa las opciones de gráficos para generar gráficos en el procedimiento */
proc logistic data=STAT1.safety plots(only)=(effect oddsratio);
   /* Se inicia el procedimiento LOGISTIC para realizar una regresión logística sobre el conjunto de datos STAT1.safety.
      Se especifica que se generen solo los gráficos de efecto y odds ratio. */
   
   class Region (param=ref ref='Asia') /* Define la variable categórica 'Region' con 'Asia' como referencia */
         Size (param=ref ref='3'); /* Define la variable categórica 'Size' con '3' como referencia */
   
   model Unsafe(event='1')=Weight Region Size / clodds=pl;
   /* Especifica el modelo donde se predice la variable 'Unsafe' (siendo el evento de interés '1') 
      usando 'Weight', 'Region' y 'Size' como predictores.
      Se solicita el cálculo de intervalos de confianza para los odds ratios usando el método perfil de verosimilitud (pl). */
   
   title 'LOGISTIC MODEL (2):Unsafe=Weight Region Size'; /* Define el título para los resultados generados por este procedimiento */
run; /* Ejecuta el procedimiento LOGISTIC */


/*

The p-value for the Likelihood Ratio test is <.0001, 
and therefore, you reject the null hypothesis.

*/