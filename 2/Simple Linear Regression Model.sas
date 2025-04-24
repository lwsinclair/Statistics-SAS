ods graphics on;

proc reg data=STAT1.BodyFat2;
   model PctBodyFat2=Weight;
   title "Regression of % Body Fat on Weight";
run;
quit;

title;


/*Conclusiones: 



1.The value of the F statistic is 150.03 and the p-value is <.001. 
Therefore, you would reject the null hypothesis of no relationship, 
or a zero slope for Weight.



2. The prediction regression equation is PctBodyFat2 = -12.05158 + 0.17439 * Weight.



3. The R-square value of 0.3751 can be interpreted 
to mean that 37.51% of the variability in PctBodyFat2 can be explained by Weight.

*/