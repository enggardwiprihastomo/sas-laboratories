/* Exercise 10.5 */
proc means data=lab10.grades mean maxdec=2 nway noprint;
	class student code;
	var grade;
	output out=ex_10_5(drop=_type_ _freq_) mean=mean;
run;

proc transpose data=ex_10_5 out=ex_10_5(drop=_name_);
	by student;
	id code;
run;
