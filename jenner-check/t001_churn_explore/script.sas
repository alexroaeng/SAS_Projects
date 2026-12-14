/* Environment substitution: the original reads Churn_Modelling.csv with PROC IMPORT
   from a SAS Studio path; here a 60-row sample with the same columns is inline. */
libname CH '.';

data ch.ds_original;
  infile datalines dsd truncover;
  length Surname $12 Geography $8 Gender $6;
  input RowNumber CustomerId Surname $ CreditScore Geography $ Gender $ Age Tenure Balance NumOfProducts HasCrCard IsActiveMember EstimatedSalary Exited;
  datalines;
1,15600037,Hill,430,Spain,Male,33,7,0,3,1,0,181141.50,1
2,15600074,Onio,746,France,Male,64,4,0,2,0,0,11356.50,1
3,15600111,Boni,570,France,Male,40,5,43208,1,1,1,196665.50,0
4,15600148,Mitchell,709,France,Female,32,2,106473,2,0,0,110145.50,0
5,15600185,Chu,561,Spain,Female,42,4,105015,2,1,1,78204.50,1
6,15600222,Bartlett,402,France,Female,66,4,199375,1,1,0,22702.50,0
7,15600259,Obinna,567,France,Male,48,4,0,2,1,0,52779.50,0
8,15600296,He,815,Spain,Male,39,9,64000,2,0,0,167445.50,0
9,15600333,Bell,732,Spain,Female,45,0,147195,1,1,0,61471.50,0
10,15600370,Hargrave,549,France,Male,32,2,170503,1,1,1,157563.50,0
11,15600407,Hill,505,Germany,Male,21,6,195014,3,0,1,180150.50,0
12,15600444,Onio,746,France,Male,54,8,145594,2,1,1,193999.50,0
13,15600481,Boni,638,Germany,Male,52,3,125249,2,1,1,54527.50,0
14,15600518,Mitchell,647,Germany,Male,23,1,0,1,0,0,52513.50,0
15,15600555,Chu,742,France,Female,66,2,96995,3,1,1,130236.50,0
16,15600592,Bartlett,481,France,Female,24,2,122031,1,1,1,37574.50,0
17,15600629,Obinna,745,Germany,Female,67,5,199126,1,0,0,189719.50,0
18,15600666,He,451,Germany,Male,36,1,150589,1,1,1,64955.50,1
19,15600703,Bell,559,Germany,Male,63,1,26306,3,0,0,60597.50,0
20,15600740,Hargrave,434,France,Female,24,7,167781,2,1,1,65279.50,0
21,15600777,Hill,477,Spain,Female,70,5,0,3,1,1,14372.50,1
22,15600814,Onio,657,France,Female,43,5,141711,2,1,0,117440.50,0
23,15600851,Boni,751,Germany,Male,27,4,74529,3,1,0,170649.50,0
24,15600888,Mitchell,525,France,Female,54,5,101047,1,0,0,176154.50,0
25,15600925,Chu,769,Spain,Male,57,7,38616,4,0,1,121984.50,0
26,15600962,Bartlett,822,France,Male,47,10,135400,2,1,1,112430.50,1
27,15600999,Obinna,730,Germany,Female,59,9,135627,2,1,0,38114.50,0
28,15601036,He,784,Germany,Female,46,2,189228,3,1,1,73884.50,1
29,15601073,Bell,770,Spain,Male,70,4,89208,2,0,0,160830.50,0
30,15601110,Hargrave,709,Germany,Male,66,1,0,1,1,0,117169.50,1
31,15601147,Hill,539,France,Female,23,8,97890,3,1,0,98756.50,0
32,15601184,Onio,615,Spain,Female,39,4,81264,1,1,0,52408.50,0
33,15601221,Boni,418,Germany,Male,66,5,105341,1,1,0,129433.50,0
34,15601258,Mitchell,561,France,Female,70,7,0,4,1,1,131337.50,0
35,15601295,Chu,735,Spain,Male,25,7,155113,4,1,1,129195.50,1
36,15601332,Bartlett,452,France,Male,67,3,0,1,1,1,164997.50,0
37,15601369,Obinna,776,Germany,Male,58,2,114480,3,1,0,143601.50,0
38,15601406,He,392,Germany,Male,51,0,177484,2,1,1,69814.50,1
39,15601443,Bell,406,Spain,Male,53,1,108513,2,1,1,102624.50,0
40,15601480,Hargrave,748,Germany,Male,52,4,48334,4,0,0,51407.50,1
41,15601517,Hill,431,Spain,Female,34,2,198014,2,1,1,73684.50,0
42,15601554,Onio,815,France,Male,60,9,149557,3,1,1,11008.50,0
43,15601591,Boni,770,Spain,Female,69,8,0,2,0,1,192405.50,0
44,15601628,Mitchell,560,Germany,Male,51,5,178859,3,1,0,118838.50,1
45,15601665,Chu,415,Spain,Female,64,7,71189,2,1,0,168702.50,0
46,15601702,Bartlett,446,France,Female,28,4,10893,2,1,0,136707.50,1
47,15601739,Obinna,803,France,Female,42,3,24982,1,0,0,136544.50,0
48,15601776,He,439,Germany,Male,69,3,0,3,1,0,174430.50,1
49,15601813,Bell,491,Germany,Male,66,7,189163,3,1,1,133471.50,1
50,15601850,Hargrave,631,Spain,Female,65,9,27263,1,1,1,172074.50,1
51,15601887,Hill,799,Spain,Male,69,0,198500,2,1,0,25093.50,0
52,15601924,Onio,675,Germany,Female,45,8,173713,1,0,1,194254.50,0
53,15601961,Boni,511,Germany,Female,24,6,28702,3,0,1,124177.50,0
54,15601998,Mitchell,726,France,Female,21,4,0,1,0,0,122381.50,0
55,15602035,Chu,678,Germany,Female,69,2,25295,3,1,0,111425.50,1
56,15602072,Bartlett,553,France,Male,32,9,87974,2,0,0,28596.50,0
57,15602109,Obinna,389,Spain,Male,64,8,0,1,1,0,115102.50,1
58,15602146,He,529,Germany,Male,39,7,8501,3,1,1,51215.50,0
59,15602183,Bell,406,Spain,Male,67,3,71927,1,1,0,65823.50,0
60,15602220,Hargrave,389,France,Female,56,2,36052,4,0,1,161480.50,1
;
run;

data ch.ds1; set ch.ds_original; run;

/*
DATA EXPLORATORY
*/

proc contents data=ch.ds1;
run;


/*
getting thew histograms
*/
/*
proc means data=CHURN.ds chartype mean median std min max n vardef=df;
	var RowNumber CustomerId CreditScore Age Tenure Balance NumOfProducts
		HasCrCard IsActiveMember EstimatedSalary Exited;
	output out=CHURN.MEANS_STATS mean=std=min=max=n= / autoname;
run;
proc univariate data=CHURN.ds vardef=df noprint;
	var RowNumber CustomerId CreditScore Age Tenure Balance NumOfProducts
		HasCrCard IsActiveMember EstimatedSalary Exited;
	histogram RowNumber CustomerId CreditScore Age Tenure Balance NumOfProducts
		HasCrCard IsActiveMember EstimatedSalary Exited;
	inset mean median std min max n / position=nw;
run;
/*
getting the missing values
*/

/*
proc means data=CH.ds1 chartype nmiss vardef=df;
	var  CreditScore Age Tenure Balance NumOfProducts
		HasCrCard IsActiveMember EstimatedSalary Exited;
	class Geography Gender;
run;
/*
boxplot
*/
/*
proc sgplot data=CHURN.ds;
	hbox Age / fillattrs=(color=CXCAD5E5);
	xaxis grid;
run;
proc sgplot data=CHURN.ds;
	hbox Balance / fillattrs=(color=CXCAD5E5);
	xaxis grid;
run;
proc sgplot data=CHURN.ds;
	hbox Tenure / fillattrs=(color=CXCAD5E5);
	xaxis grid;
run;
proc sgplot data=CHURN.ds;
	hbox NumOfProducts / fillattrs=(color=CXCAD5E5);
	xaxis grid;
run;
proc sgplot data=CHURN.ds;
	hbox CreditScore / fillattrs=(color=CXCAD5E5);
	xaxis grid;
run;
   /* 3. Find percentile values on losses to treat for outliers  take care of age */
   /*outliers of age are replace for median of age is 37 we dont wan to lose this information  */
  proc univariate data=ch.ds1 ;
      var age;
      histogram;
      output out=Losses_Ptile pctlpts  = 90 95 97.5 99 99.5 99.6 99.7 99.8 99.9 100 pctlpre  = P_;
   run;
    
                
    data ch.ds1;
	set ch.ds1;
	if age > 60 then age =37;
	run;       
    
         proc sgplot data=ch.ds_original;
	hbox age / fillattrs=(color=CXCAD5E5);
	xaxis grid;
	run;
	
    
       /*tratment for age variable finish here */
      
             /*tratment for creditscore start here */

	
	  proc univariate data=ch.ds1 ;
      var creditscore;
      histogram;
      output out=Losses_Ptile pctlpts  = 90 95 97.5 99 99.5 99.6 99.7 99.8 99.9 100 pctlpre  = P_;
   	  run;
   	  
   	   proc sgplot data=ch.ds1;
	   hbox creditscore / fillattrs=(color=CXCAD5E5);
		xaxis grid;
		run;
		
		data ch.ds1creditscore;
		set ch.ds1;
		if creditscore  < 430 then delete;
		run; 
		
		 /*just the 0.085% from credit score are outliar just leave unthosh*/
		
		
    
                                      
/*Find out which IV are good for the model. Do we need more IV. Can we enrich the model. */  

/* Perform bivariate (correlation matrix) for continous variables.
Compare every variable with Excited and also among themselves. */
*Bivariate profiling for continous vars;



proc corr data=ch.ds1;
var Exited CreditScore Age Tenure Balance
	EstimatedSalary ;
title 'Correlation Matrix';
run;



/*Bi Variate analysis for every continous IV with the DV .
Bar chart for every var. X axis is the DV and Y axis is the avg of the IV.    */     


*Bivariate Analysis of continous independent variable;

/* Age, credit score, tenure, balance, no.of.products, estimated salary*/

%macro mBivariateCont(var);
	proc sql;
	Create table &var._tab as
	select Exited, avg(&var) as Avg&var
	from ch.ds1
	group by Exited ;
	quit;
	
	proc SGPLOT data = &var._tab;
	vbar Exited/ response=Avg&var stat=mean;
	title "Avg &var Excited";
	run;

	proc print data = &var._tab;
	run;
%mend mBivariateCont;

%mBivariateCont(CreditScore);

%mBivariateCont(Age);

%mBivariateCont(Tenure);

%mBivariateCont(EstimatedSalary);


/* firts insights from  the Bivariate analisys 
	1 avg credit score doesnt see relevant againts exited	
	2 avg age look like there is important impact it the group of 30 years old trend stays more thatn the 40 year group 
	3 avg tenure denote no diference are 0.1 between the exited status or no (5.1 and 4.9)
	4 avg estimated salary sees too close with just a diference of $1727 beeeing just  the 1.7% respect the total  */



