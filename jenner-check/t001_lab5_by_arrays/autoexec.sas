/* cap input rows for the captured run */
options obs=100;
/* sample inputs standing in for the lab5 library, kept in the working folder */
libname lab5 ".";
data lab5.a;
	input x u;
	datalines;
1 3
1 8
1 5
2 1
2 2
2 9
;
run;
data lab5.b;
	input x y1-y10;
	datalines;
1 1 5 3 9 2 4 7 6 8 0
1 4 2 8 1 7 3 5 9 6 2
2 9 9 1 2 3 4 5 6 7 8
2 2 3 4 5 6 7 8 9 1 0
;
run;
data lab5.d;
	input year y1-y12;
	datalines;
2019 1 2 3 4 5 6 7 8 9 10 11 12
2020 12 11 10 9 8 7 6 5 4 3 2 1
;
run;
