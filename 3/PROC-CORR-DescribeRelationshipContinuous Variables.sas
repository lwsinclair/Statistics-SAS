/* Define una macro variable llamada 'interval' que contiene una lista de variables */
%let interval=Age Weight Height Neck Chest Abdomen Hip 
              Thigh Knee Ankle Biceps Forearm Wrist;

/* Activa gráficos ODS y resetea todas las opciones anteriores */
ods graphics / reset=all imagemap;

/* Inicia el procedimiento CORR para calcular correlaciones y generar gráficos de dispersión */
proc corr data=STAT1.BodyFat2
          plots(only)=scatter(nvar=all ellipse=none);
   /* Especifica las variables para las cuales se calcularán las correlaciones */
   var &interval;
   /* Especifica la variable con la cual se correlacionarán las variables anteriores */
   with PctBodyFat2;
   /* Identifica cada observación con la variable 'Case' en los gráficos de dispersión */
   id Case;
   /* Título del análisis */
   title "Correlations and Scatter Plots";
run;

/* Redefine la macro variable 'interval' para incluir un subconjunto de variables */
%let interval=Biceps Forearm Wrist;

/* Activa gráficos ODS y resetea todas las opciones anteriores */
ods graphics / reset=all imagemap;
/* Selecciona específicamente el gráfico de dispersión para mostrar */
ods select scatterplot;

/* Inicia nuevamente el procedimiento CORR para calcular correlaciones y generar gráficos de dispersión para el subconjunto de variables */
proc corr data=STAT1.BodyFat2
          plots(only)=scatter(nvar=all ellipse=none);
   /* Especifica las variables para las cuales se calcularán las correlaciones */
   var &interval;
   /* Especifica la variable con la cual se correlacionarán las variables anteriores */
   with PctBodyFat2;
   /* Identifica cada observación con la variable 'Case' en los gráficos de dispersión */
   id Case;
   /* Título del análisis */
   title "Correlations and Scatter Plots";
run;





/* Desactiva la generación de gráficos ODS */
ods graphics off;

/* Define una macro variable llamada 'interval' que contiene una lista de variables */
%let interval=Age Weight Height Neck Chest Abdomen Hip Thigh
              Knee Ankle Biceps Forearm Wrist;

/* Inicia el procedimiento CORR para calcular correlaciones */
proc corr data=STAT1.BodyFat2 
          nosimple  /* No muestra estadísticas descriptivas simples */
          best=5    /* Muestra las 5 mejores correlaciones */
          out=pearson; /* Guarda los resultados en el conjunto de datos 'pearson' */
   /* Especifica las variables para las cuales se calcularán las correlaciones */
   var &interval;
   /* Título del análisis */
   title "Correlations of Predictors";
run;





/*st102s03.sas*/  /*Part B*/
%let big=0.7;

/* Define un formato personalizado para las correlaciones */
proc format;
    picture correlations &big -< 1 = '009.99' (prefix="*")
                         -1 <- -&big = '009.99' (prefix="*")
                         -&big <-< &big = '009.99';
run;

/* Imprime la tabla de correlaciones con el formato personalizado */
proc print data=pearson;
    var _NAME_ &interval;
    where _type_="CORR";
    format &interval correlations.;
run;





/*st102s03.sas*/  /*Part B*/
%let big=0.7;

/* Crear un nuevo conjunto de datos con las correlaciones filtradas */
data bigcorr;
    set pearson;
    array vars{*} &interval;
    do i=1 to dim(vars);
        if abs(vars{i})<&big then vars{i}=.;
    end;
    if _type_="CORR";
    drop i _type_;
run;

/* Imprimir el nuevo conjunto de datos con el formato específico */
proc print data=bigcorr;
    format &interval 5.2;
run;

title;



