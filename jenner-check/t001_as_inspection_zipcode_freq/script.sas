* Team-4 (The SAStasticians) data_analysis_by_AS research question 1 --
  Which zipcode has the maximum number of inspections.
  PROC FREQ builds a frequency table (out=Count, list), PROC SORT ranks it
  descending by count, and PROC PRINT shows the top 5 with a relabeled COUNT.
  The logic below is verbatim from the upstream file -- only the source
  dataset is supplied inline in autoexec.sas instead of loaded from XLSX.;

proc freq
       data = Work.Fire_Inspections_2016_raw noprint
   ;
   table
       Inspection_Address_Zipcode / out = Count list
   ;
       where 
           not(missing(Inspection_Address_Zipcode));
   ;
run;

proc sort
       data = Count
       out = Inspection_Count_Desc
   ;
   by
       descending count
   ;
run;

title1
'Research Question: Which zipcode has maximum number of inspections?'
;
proc print
       data = Inspection_Count_Desc (obs=5) label
   ;
   label COUNT="Num of Observations";
run;
title;
