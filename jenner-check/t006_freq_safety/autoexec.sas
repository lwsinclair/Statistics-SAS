options obs=200;

/* Mock STAT1.Safety — vehicle safety study sample data.
   Variables: Unsafe (0/1 outcome), Type (vehicle type), Region (manufacturer),
   Size (vehicle class), Weight. */
data work.Safety;
    input Type $ Region $ Size $ Weight Unsafe;
    datalines;
SUV Europe Large 3800 1
Truck NorthAmerica Large 4500 1
SUV Asia Medium 3400 0
Sedan Europe Small 2900 0
Sedan Asia Small 2700 0
Truck NorthAmerica Large 4800 1
SUV NorthAmerica Large 4200 1
Sedan Europe Medium 3100 0
SUV Asia Large 3900 1
Sedan Asia Small 2600 0
Truck NorthAmerica Medium 4100 0
SUV Europe Medium 3500 0
Sedan NorthAmerica Medium 3200 0
Truck Europe Large 4400 1
SUV Asia Small 3000 0
Sedan Europe Small 2800 0
SUV NorthAmerica Medium 3600 0
Truck NorthAmerica Large 4600 1
Sedan Asia Medium 3000 0
SUV Europe Small 3100 0
Sedan NorthAmerica Small 2900 0
Truck Europe Medium 4000 1
SUV Asia Large 4000 1
Sedan Europe Medium 3300 0
Sedan Asia Small 2750 0
Truck NorthAmerica Large 4700 1
SUV NorthAmerica Small 3200 0
Sedan Europe Small 2950 0
SUV Asia Medium 3500 0
Truck Europe Large 4350 1
;
run;
