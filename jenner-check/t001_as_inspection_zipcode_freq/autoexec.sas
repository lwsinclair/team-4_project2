options obs=100;

* The data-preparation script loads Fire_Inspections_2016_raw from an XLSX file
  over HTTP. For a self-contained run we supply a small inline sample with the
  same columns the AS analysis reads (Inspection_Number, Inspection_Address_Zipcode).;
data Fire_Inspections_2016_raw;
    infile datalines dsd truncover;
    input Inspection_Number Inspection_Address_Zipcode $;
    datalines;
1001,94109
1002,94109
1003,94109
1004,94110
1005,94110
1006,94103
1007,94109
1008,94110
1009,94103
1010,94107
1011,94109
1012,94110
1013,94109
1014,94103
1015,
;
run;
