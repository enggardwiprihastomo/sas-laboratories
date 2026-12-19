/* Exercise 5.1 */
data ex_5_1;
	set lab5.a;
	by x;
	retain max;
	if first.x then do;
		max = 0;
	end;
	diff = abs(u-lag(u));
	if max<diff then max=diff;
	if last.x then do;
		output;
	end;
	keep x max;
run;



/* Exercise 5.2 */
data ex_5_2;
	set lab5.b;
	by x;
	array maxval(10)(10*0);
	array valy(*) y:;
	if first.x then do;
		do i=1 to dim(maxval);
			maxval(i)=0;
		end;
	end;
	do i=1 to dim(maxval);
		idx=0;
		do j=1 to dim(maxval);
			if maxval(i)<valy(j) then do;
				idx=j;
				maxval(i)=valy(j);
			end;
		end;
		if idx^=0 then valy(idx)=0;
	end;
	if last.x then output;
	keep x maxval:;
run;

/* Exercise 5.6 */
data ex_5_6;
	set lab5.d;
	format date date9.;
	array values(*) y1-y12;
	do i=1 to 12;
		date=mdy(i,1,year);
		y=values(i);
		output;
	end;
	keep date y;
run;

/* Exercise 5.7 */
data ex_5_7;
	set ex_5_6;
	year=year(date);
	array z(12) y1-y12 (12*0);
	z(month(date))=	y;
	if month(date)=12 then output;
	drop y date;
run;
