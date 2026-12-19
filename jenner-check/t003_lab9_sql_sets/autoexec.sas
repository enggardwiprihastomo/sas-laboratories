/* cap input rows for the captured run */
options obs=100;
/* sample inputs standing in for the lab9 library, kept in the working folder */
libname lab9 ".";
data lab9.a;
	input a b c;
	datalines;
1 2 3
4 5 6
7 8 9
;
run;
data lab9.b;
	input a b c;
	datalines;
1 2 3
7 8 9
10 11 12
;
run;
data lab9.students;
	input id_student id_class;
	datalines;
1 10
2 10
3 10
1 20
3 20
4 30
;
run;
