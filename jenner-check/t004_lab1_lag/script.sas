/* Exercise 1.3 */
data ex_1_3;
	set lab1.rank;
	if x<lag(x) then y+1;
run;

/* Exercise 1.4 */
data ex_1_4;
	set lab1.cb end=last;
	if cb<lag(cb) and _n_>1 then dcs+1;
	if cb>lag(cb) and _n_>1 then ics+1;
	if last then output;
	keep dcs ics;
run;

/* Exercise 1.5 */
data ex_1_5;
	set lab1.cb end=last;
	if _n_=2 and cb<lag(cb) then locmax+1;
	if _n_>2 and cb<lag(cb) and lag2(cb)<lag(cb) then locmax+1;
	if last and cb>lag(cb) then locmax+1;
	if last then output;
	keep locmax;
run;
