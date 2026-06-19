* Team-4 (The SAStasticians) data_analysis_by_DF research question 1 --
  Top Fire Prevention Districts where inspections took place in 2016.
  PROC FREQ tabulates the district counts (out=Count, list), PROC SORT
  ranks them descending, and PROC PRINT lists the top 5 with the Obs
  column suppressed (Noobs) and two relabeled columns.
  The logic below is verbatim from the upstream file.;

proc freq
       data = Work.Fire_Inspections_2016_raw noprint
   ;
   table
       Fire_Prevention_District / out = Count list
   ;
run;

proc sort
       data = Count
       out = Count_Desc
   ;
   by
       descending Count
   ;
run;

title1
'Research Question: Top 5 Fire Prevention Districts in 2016.'
;
proc print
       data = Count_Desc (obs=5) label Noobs;
       label COUNT="Num of Observations";
       label PERCENT="Num of Observations Occupy Total Amount";
run;
title;
