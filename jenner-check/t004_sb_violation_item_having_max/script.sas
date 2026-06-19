* Team-4 (The SAStasticians) data_analysis_by_SB research question 3 --
  Which item is responsible for the maximum violation among supervisor
  districts. For each year the query groups by district and item, counts
  the violations, and keeps only the (district, item) groups whose count
  equals the maximum count across all groups -- the max is found with a
  nested derived-table subquery in the HAVING clause. The two years are
  combined with a set UNION.
  The logic below is verbatim from the upstream file.;

title1 "Item responsible for maximum violation among supervisor districts";
proc sql;
    select '2016' as YEAR,
        Supervisor_District,
        count(Violation_item) as VC,
        Violation_item
    from Work.Fire_Violations_2016_raw
    group by Supervisor_District,
	         Violation_item
    having VC=(select max(VC) from
        (select Supervisor_District,
             count(Violation_item) as VC,
             Violation_item
         from Work.Fire_Violations_2016_raw
         group by Supervisor_District,Violation_item))

    union

    select '2017' as YEAR,
        Supervisor_District,
        count(Violation_item) as VC,
        Violation_item
        from Work.Fire_Violations_2017_raw
        group by Supervisor_District,
                 Violation_item
        having VC=(select max(VC) from
            (select Supervisor_District,
                count(Violation_item) as VC, 
                Violation_item
            from Work.Fire_Violations_2017_raw
            group by Supervisor_District,Violation_item));
quit;
title;
