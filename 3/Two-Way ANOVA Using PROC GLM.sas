/* Utiliza el procedimiento SGPLOT para crear un gráfico de línea vertical */
proc sgplot data=STAT1.drug; 
    /* Crea un gráfico de línea vertical con los siguientes parámetros: 
       - `DrugDose`: variable en el eje X
       - `group=Disease`: agrupa las líneas por la variable `Disease`
       - `stat=mean`: calcula la media de la variable de respuesta para cada grupo y dosis de droga
       - `response=BloodP`: variable de respuesta en el eje Y
       - `markers`: añade marcadores a los puntos de datos */
    vline DrugDose / group=Disease stat=mean response=BloodP markers; 

    /* Aplica el formato `dosefmt.` a la variable `DrugDose` */
    format DrugDose dosefmt.; 
run;




/* Activa la generación de gráficos ODS */
ods graphics on;

/* Inicia el procedimiento GLM para ajustar modelos lineales generales */
proc glm data=STAT1.drug plots(only)=intplot;
   /* Especifica las variables categóricas */
   class DrugDose Disease;
   
   /* Define el modelo: la variable de respuesta BloodP se modela en función de DrugDose, Disease 
      y su interacción DrugDose*Disease */
   model BloodP = DrugDose | Disease;
   
   /* Calcula las medias ajustadas (LSMEANS) para cada combinación de DrugDose y Disease */
   lsmeans DrugDose*Disease/ slice=Disease;  /*To investigate the interaction effect between the two factors, include the SLICE option*/
   
   /* Genera un gráfico de interacción */
run;
quit;

/*Podemos concluis por los p-value*/

/*Para A es significativo ya que 0.0029<0.05 */

/*Para B es significativo ya que .0001<0.05*/

/*Para C no es signitivatico ya que p-value = 0.7815>alpha=0.05*/