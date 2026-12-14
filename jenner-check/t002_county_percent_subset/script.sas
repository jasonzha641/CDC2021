options validvarname=any;

/* stand-in for countymadepercent.csv: a few county rows with the same column names */
data work.uninsuredp;
  infile datalines dsd truncover;
  length 'State Name'n $20 'FIPS Code'n $5 'County Name'n $30 'Total Non-Elderly Population (Ex'n $12 'Uninsured Population (Excluding'n $12 'Percent Uninsured'n $4
    '% Other Language Spoken in HH'n '% Tagalog Spoken in HH'n '% Russian Spoken in HH'n '% Vietnamese Spoken in HH'n '% Korean Spoken in HH'n '% Chinese Spoken in HH'n '% Spanish Spoken in HH'n '% English Spoken in HH'n '% No English Speaking Adults in'n $4;
  input 'State Name'n 'FIPS Code'n 'County Name'n 'Total Non-Elderly Population (Ex'n 'Uninsured Population (Excluding'n 'Percent Uninsured'n
    '% Other Language Spoken in HH'n '% Tagalog Spoken in HH'n '% Russian Spoken in HH'n '% Vietnamese Spoken in HH'n '% Korean Spoken in HH'n '% Chinese Spoken in HH'n '% Spanish Spoken in HH'n '% English Spoken in HH'n '% No English Speaking Adults in'n;
datalines;
New York,36001,Albany NY,"249,600","7,300",3%,1%,2%,3%,4%,5%,6%,7%,8%,9%
New York,36003,Allegany NY,"36,900","3,300",9%,2%,3%,4%,5%,6%,7%,8%,9%,10%
New York,36005,Bronx NY,"1,100,500","98,200",9%,3%,4%,5%,6%,7%,8%,9%,10%,11%
Ohio,39001,Adams OH,"20,100","2,500",12%,4%,5%,6%,7%,8%,9%,10%,11%,12%
;
run;

DATA work.v2(DROP = 'FIPS Code'n '% Other Language Spoken in HH'n '% Tagalog Spoken in HH'n
'% Russian Spoken in HH'n '% Vietnamese Spoken in HH'n '% Korean Spoken in HH'n '% Chinese Spoken in HH'n
'% Spanish Spoken in HH'n '% English Spoken in HH'n '% No English Speaking Adults in'n);
SET work.uninsuredp;
where 'State Name'n = "New York";
RUN;

PROC PRint data= work.v2;
RUN;
