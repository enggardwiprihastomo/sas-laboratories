/* cap input rows for the captured run */
options obs=100;
/* sample input standing in for the exam library, kept in the working folder */
libname exam ".";
data exam.c;
	input id year s1 s2 s3;
	datalines;
1 2012 10 20 5
2 2012 30 5 5
1 2013 7 8 9
3 2013 40 1 1
2 2014 12 12 12
3 2014 5 5 5
1 2020 99 1 1
;
run;
