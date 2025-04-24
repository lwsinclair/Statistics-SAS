%let interval=Gr_Liv_Area Basement_Area Garage_Area Deck_Porch_Area 
         Lot_Area Age_Sold Bedroom_AbvGr Total_Bathroom;
%let categorical=House_Style2 Overall_Qual2 Overall_Cond2 Fireplaces 
         Season_Sold Garage_Type_2 Foundation_2 Heating_QC 
         Masonry_Veneer Lot_Shape_2 Central_Air;




/* junto con la opción SEED= en la declaración PROC GLMSELECT. */
proc glmselect data=STAT1.ameshousing3
               plots=all 
               seed=8675309;

   /* La variable categórica se define con la opción CLASS, 
   con los parámetros referenciados al primer nivel. */
   class &categorical / param=ref ref=first;

   /* El modelo se ajusta con las variables categóricas e intervalares, 
   utilizando la selección paso a paso, */
   /* seleccionando según el criterio AIC 
   y eligiendo el modelo basado en la validación. */
   model SalePrice=&categorical &interval / 
                   selection=stepwise
                   (select=aic 
                   choose=validate) hierarchy=single;

   /* La declaración PARTITION divide el conjunto de datos, 
   asignando el 33.33% a validación. */
   partition fraction(validate=0.3333);

   title "Selecting the Best Model using Honest Assessment";
run;

