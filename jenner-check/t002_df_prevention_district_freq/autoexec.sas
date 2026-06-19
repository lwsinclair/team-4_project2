options obs=100;

* The data-preparation script loads Fire_Inspections_2016_raw from an XLSX file
  over HTTP. Here we supply a small inline sample with the columns the DF
  analysis reads (Inspection_Number, Fire_Prevention_District).;
data Fire_Inspections_2016_raw;
    infile datalines dsd truncover;
    input Inspection_Number Fire_Prevention_District $;
    datalines;
2001,04
2002,04
2003,04
2004,01w
2005,01w
2006,03
2007,04
2008,01w
2009,03
2010,05
2011,04
2012,04
2013,03
2014,05
;
run;
