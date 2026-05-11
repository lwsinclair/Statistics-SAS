options obs=200;

/* Mock STAT1.NormTemp — body temperature study sample data.
   Original dataset is the SAS Programming for Statistical Analysis
   course's NormTemp file (Mackowiak et al. 1992 body temperature data). */
data work.NormTemp;
    input BodyTemp HeartRate;
    datalines;
96.3 70
96.7 71
96.9 74
97.0 80
97.1 73
97.1 75
97.2 82
97.3 64
97.4 69
97.4 70
97.5 72
97.6 78
97.7 68
97.8 72
97.8 80
97.9 81
98.0 74
98.0 73
98.1 86
98.2 71
98.2 77
98.3 68
98.4 76
98.5 69
98.6 75
98.7 79
98.7 82
98.8 73
98.8 77
98.9 84
99.0 80
99.1 73
99.2 81
99.3 86
99.4 78
99.5 75
;
run;
