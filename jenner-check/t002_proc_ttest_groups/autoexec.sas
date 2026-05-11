options obs=200;

/* Mock STAT1.German — German grammar training study sample data.
   Two-sample comparison: Group ('Treatment' vs 'Control') and Change
   (improvement score after training). */
data work.German;
    input Group $ Change;
    datalines;
Treatment 5.4
Treatment 4.8
Treatment 6.1
Treatment 3.9
Treatment 5.7
Treatment 4.2
Treatment 6.0
Treatment 5.1
Treatment 4.5
Treatment 5.9
Treatment 3.7
Treatment 5.3
Treatment 4.6
Treatment 6.2
Treatment 5.0
Control 3.8
Control 4.1
Control 3.2
Control 4.5
Control 3.9
Control 4.0
Control 3.5
Control 4.3
Control 3.7
Control 4.2
Control 3.4
Control 4.6
Control 3.0
Control 4.4
Control 3.6
;
run;
