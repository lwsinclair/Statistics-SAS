options obs=200;

/* Mock STAT1.Garlic — garlic bulb weight study sample data.
   Four fertilizer treatments compared on BulbWt outcome. */
data work.Garlic;
    input Fertilizer $ BulbWt;
    datalines;
1 0.39
1 0.41
1 0.37
1 0.43
1 0.40
1 0.42
1 0.38
1 0.41
1 0.44
1 0.39
2 0.50
2 0.48
2 0.52
2 0.49
2 0.51
2 0.47
2 0.53
2 0.50
2 0.49
2 0.51
3 0.45
3 0.44
3 0.46
3 0.43
3 0.47
3 0.45
3 0.44
3 0.46
3 0.45
3 0.44
4 0.42
4 0.41
4 0.43
4 0.40
4 0.42
4 0.44
4 0.41
4 0.43
4 0.42
4 0.40
;
run;
