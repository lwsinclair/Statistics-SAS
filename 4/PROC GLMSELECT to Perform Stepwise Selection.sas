%let variables=Age Weight Height Neck Chest Abdomen Hip Thigh Knee Ankle Biceps Forearm Wrist;
         
ods graphics on;
proc glmselect data=stat1.bodyfat2 plots=all;
    STEPWISESL: model PctBodyFat2=&variables
                      / SELECTION=STEPWISE SELECT=SL;
    title 'SL STEPWISE Selection with PctBodyFat2';
run;



/*
1. Selection stopped because 
the candidate for entry has SLE > 0.15 
and the candidate for removal has SLS < 0.15.

2. The stepwise selection process, using significance level,
 seems to select an eight-effect model (including the intercept).
 
 
3. The Coefficient panel shows that the standardized coefficients 
do not vary greatly when additional effects are added to the model.


4. The Fit panel indicates that the best model, according to AIC, AICC, and adjusted R-square, 
is the final model viewed during the selection process. SBC shows a minimum at step four.


5. The parameter estimates from the selected model are presented in the Parameter Estimates table


*/

/*
INSTRUCTIONS:
Modify the code to specify the forward selection process (FORWARD). Submit the code and view the results.*/


proc glmselect data=stat1.bodyfat2 plots=all;
    FORWARDSL: model PctBodyFat2=Age Weight Height
                     Neck Chest Abdomen Hip Thigh
                     Knee Ankle Biceps Forearm Wrist
                     / SELECTION=FORWARD SELECT=SL;
    title 'SL FORWARD Selection with PctBodyFat2';
run;


/*
In the results, notice the following:

1.Selection stopped as the candidate for entry has SLE > 0.5.


2. The forward selection process, using significance level, 
seems to select an 11-effect model (including the intercept).


3.The Coefficient panel shows that the standardized coefficients 
do not vary greatly when additional effects are added to the model.


4. The Fit panel indicates that the best models, according to AIC, AICC, 
adjusted R-square, and SBC, are at various steps in the selection progression.


5. The parameter estimates from the selected model are presented in the Parameter Estimates table.


*/




/*

INSTRUCTIONS:
How many variables would result from a model using forward selection and a significance-level-for-entry criterion of 0.05, 
instead of the default SLENTRY= value, 0.50? Modify and submit the code, and view the results.
*/


proc glmselect data=stat1.bodyfat2 plots=all;
    FORWARDSL: model PctBodyFat2=Age Weight Height
                     Neck Chest Abdomen Hip Thigh
                     Knee Ankle Biceps Forearm Wrist
                     / SELECTION=FORWARD SELECT=SL
                     SLENTRY=0.05;
    title 'SL FORWARD (0.05) Selection with PctBodyFat2';
run;
/*

The results show that, when the value of SLENTRY= is changed from the default to 0.05, 
the number of effects in the selected model is reduced to five (including the intercept).

*/