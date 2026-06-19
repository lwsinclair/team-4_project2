options obs=100;

* The data-preparation script loads the raw violations from XLSX over HTTP.
  Here we supply small inline samples of the 2016 and 2017 raw violation
  datasets with the Supervisor_District and Violation_Item columns the SB
  analysis reads.;
data Fire_Violations_2016_raw;
    infile datalines dsd truncover;
    input Violation_Number Supervisor_District Violation_Item $;
    datalines;
1,3,391
2,3,391
3,3,16ALR12
4,5,391
5,5,391
6,5,391
7,8,16ALR12
8,8,391
9,3,391
;
run;
data Fire_Violations_2017_raw;
    infile datalines dsd truncover;
    input Violation_Number Supervisor_District Violation_Item $;
    datalines;
1,5,391
2,5,391
3,6,16ALR12
4,6,16ALR12
5,6,16ALR12
6,8,391
;
run;
