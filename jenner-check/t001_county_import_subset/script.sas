%put &sysvlong;

options validvarname=any;

/* stand-in for countymade.csv: a few county rows with the same column names */
data work.uninsured;
  infile datalines dsd truncover;
  length 'State Name'n $20 'FIPS Code'n $5 'County Name'n $30 'Total Non-Elderly Population (Ex'n $12 'Uninsured Population (Excluding'n $12 'Percent Uninsured'n $4
    'Other Language Spoken in HH'n 'Tagalog Spoken in HH'n 'Russian Spoken in HH'n 'Vietnamese Spoken in HH'n 'Korean Spoken in HH'n 'Chinese Spoken in HH'n 'Spanish Spoken in HH'n 'English Spoken in HH'n 'No English Speaking Adults in HH'n 8;
  input 'State Name'n 'FIPS Code'n 'County Name'n 'Total Non-Elderly Population (Ex'n 'Uninsured Population (Excluding'n 'Percent Uninsured'n
    'Other Language Spoken in HH'n 'Tagalog Spoken in HH'n 'Russian Spoken in HH'n 'Vietnamese Spoken in HH'n 'Korean Spoken in HH'n 'Chinese Spoken in HH'n 'Spanish Spoken in HH'n 'English Spoken in HH'n 'No English Speaking Adults in HH'n;
datalines;
New York,36001,Albany NY,"249,600","7,300",3%,10,11,12,13,14,15,16,17,18
New York,36003,Allegany NY,"36,900","3,300",9%,13,14,15,16,17,18,19,20,21
New York,36005,Bronx NY,"1,100,500","98,200",9%,16,17,18,19,20,21,22,23,24
Ohio,39001,Adams OH,"20,100","2,500",12%,19,20,21,22,23,24,25,26,27
;
run;

PROC PRINT data= work.uninsured (OBS=300);
RUN;

DATA work.v1(DROP = 'FIPS Code'n 'Other Language Spoken in HH'n 'Tagalog Spoken in HH'n
'Russian Spoken in HH'n 'Vietnamese Spoken in HH'n 'Korean Spoken in HH'n 'Chinese Spoken in HH'n
'Spanish Spoken in HH'n 'English Spoken in HH'n 'No English Speaking Adults in HH'n);
SET work.uninsured;
where 'State Name'n = "New York";
RUN;

DATA work.v4(DROP = 'Other Language Spoken in HH'n 'Tagalog Spoken in HH'n
'Russian Spoken in HH'n 'Vietnamese Spoken in HH'n 'Korean Spoken in HH'n 'Chinese Spoken in HH'n
'Spanish Spoken in HH'n 'English Spoken in HH'n 'No English Speaking Adults in HH'n);
SET work.uninsured;
where 'State Name'n = "New York";
RUN;

PROC PRINT data=work.v1 (OBS=100);
RUN;
