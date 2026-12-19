/* cap input rows for the captured run */
options obs=100;
/* sample inputs standing in for the lab1 library, kept in the working folder */
libname lab1 ".";
data lab1.rank;
	input x;
	datalines;
5
3
7
2
2
9
1
;
run;
data lab1.cb;
	input cb;
	datalines;
1
4
3
5
2
2
6
4
;
run;
