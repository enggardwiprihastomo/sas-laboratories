/* cap input rows for the captured run */
options obs=100;
/* sample input standing in for the lab10 library, kept in the working folder */
libname lab10 ".";
data lab10.grades;
	input student code $ grade;
	datalines;
1 MA 4
1 MA 5
1 PH 3
2 MA 2
2 PH 5
2 PH 4
3 MA 3
3 PH 3
;
run;
