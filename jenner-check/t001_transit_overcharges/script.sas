/* Transit Overcharges - Final.sas, run against a small sample of fare rows.
   Edits to the original: the PROC IMPORT of the spreadsheet is replaced by an
   inline sample table with the same columns (Month, Day, transit_agency, cost);
   'Agency Name' is set to 'CityTransit'; the daily threshold is set to 5.50.
   The two PROC SQL steps are otherwise as written. */

data transit_data;
  input Month Day transit_agency :$12. cost;
  datalines;
3 1 CityTransit 2.75
3 1 CityTransit 2.75
3 2 CityTransit 2.75
3 2 CityTransit 2.75
3 2 CityTransit 2.75
3 3 CityTransit 2.75
3 3 CityTransit 2.75
3 4 CityTransit 2.75
3 4 CityTransit 2.75
3 4 CityTransit 1.50
3 5 CityTransit 2.75
3 5 CityTransit 2.75
3 5 OtherLine 3.10
3 6 CityTransit 2.75
3 6 CityTransit 2.75
3 7 CityTransit 5.50
;
run;

proc sql; create table cost_per_day as 
select 	Month,
		Day,
		transit_agency, 
		sum(cost) as total_cost
from transit_data
group by month, day, transit_agency
order by total_cost asc
;quit; 
 
proc sql; create table overcharges as 
select * 
from cost_per_day
where transit_agency = 'CityTransit' and total_cost > 5.50
;quit;

proc print data=overcharges; run;
