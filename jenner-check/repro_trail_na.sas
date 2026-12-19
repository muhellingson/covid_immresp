/* Simulated rows with the same variable names as covid3 (12 rows, not real data). */
data covid3;
	input newid $ tp TRAIL $ CCL4orMIP1b $;
	datalines;
P001 1 120.5 35.2
P001 2 NA 41.0
P002 1 98.1 28.7
P002 2 NA 30.4
P003 1 NA 52.9
P003 2 NA NA
P004 1 143.0 44.1
P004 2 110.7 NA
P005 1 NA 39.5
P005 2 101.2 33.8
P006 1 87.4 25.0
P006 2 NA 27.6
;
run;

/* As written in the script: a TRAIL = "NA" row blanks CCL4orMIP1b */
data as_written;
	set covid3;
	if TRAIL = "NA" then CCL4orMIP1b = "";
	if CCL4orMIP1b = "NA" then CCL4orMIP1b = "";
	TRAIL_n = input(TRAIL, 8.);
	CCL4orMIP1b_n = input(CCL4orMIP1b, 8.);
run;

/* One-line change: a TRAIL = "NA" row blanks TRAIL */
data changed;
	set covid3;
	if TRAIL = "NA" then TRAIL = "";
	if CCL4orMIP1b = "NA" then CCL4orMIP1b = "";
	TRAIL_n = input(TRAIL, 8.);
	CCL4orMIP1b_n = input(CCL4orMIP1b, 8.);
run;

title "As written";
proc means data=as_written n mean maxdec=1;
	var TRAIL_n CCL4orMIP1b_n;
run;

title "With the change";
proc means data=changed n mean maxdec=1;
	var TRAIL_n CCL4orMIP1b_n;
run;
