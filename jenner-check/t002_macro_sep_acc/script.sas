/* small stand-ins for the OPM tables the program reads from the downloaded zip (environment substitution) */
data sepdata0;
 length AGYSUB $4 SEP $2 LOC $2; input AGYSUB SEP LOC COUNT;
 datalines;
AG01 SA 01 1
AG02 SB 02 1
AG01 SB 02 1
;
run;
data accdata0;
 length AGYSUB $4 ACC $2 LOC $2; input AGYSUB ACC LOC COUNT;
 datalines;
AG01 NA 01 1
AG02 NB 02 1
;
run;
data sep_acc0;
set sepdata0 accdata0;
run;

data dtagy;
 length AGYSUB $4 AGYSUBT $30; input AGYSUB AGYSUBT & $30.;
 datalines;
AG01  AG01 Department of Alpha
AG02  AG02 Department of Beta
;
run;
data dtacc;
 length ACC $2 ACCT $30; input ACC ACCT & $30.;
 datalines;
NA  New Appointment
NB  Transfer In
;
run;
data dtloc;
 length LOC $2 LOCT $30; input LOC LOCT & $30.;
 datalines;
01  01 Alabama
02  02 Alaska
;
run;

%macro SEP_ACC (ds1, ds2, var, finalds);

proc sort data=&ds1.;
	by &var.;
run;

proc sort data=&ds2.;
	by &var.;
run;

data &finalds.;
	merge &ds2. &ds1.;
	by &var.;
run;
%mend SEP_ACC;

%sep_acc (ds1=DTagy,     ds2=SEP_ACC0,  var=agysub, 	finalds=SEP_ACC1);
%sep_acc (ds1=DTACC,     ds2=SEP_ACC1,  var=ACC, 		finalds=SEP_ACC2);
%sep_acc (ds1=DTLOC,     ds2=SEP_ACC2,  var=LOC, 		finalds=SEP_ACC3);

proc print data=sep_acc3; run;
