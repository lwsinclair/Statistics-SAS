proc print data= STAT1.German;
   
run;


/* Activa la generación de gráficos ODS */
ods graphics;


proc ttest data=STAT1.German plots(shownull)=interval;

 	/*De acuerdo a los Grupos se analiza el Cambio*/
 	
 	
    /* Define la variable categórica Group, que clasifica las observaciones en diferentes grupos */
    class Group;
    
    /* Especifica la variable de análisis Change para la prueba t */
    var Change;
    
   
   
    
    
    
    /* Añade un título al gráfico */
    title "German Grammar Training, Comparing Treatment to Control";
run;



/*p-value= 0.0660 a un alpha=0.05(nivel de significancia)*/

/*Concluimos que no se rechaza la hipotesis nula: (σ)^2=(σ)^2*/

/*El test apoya la igualdad de varianzas, los dos grupos no son estadísticamente diferentes*/


