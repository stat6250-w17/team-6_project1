/* ---------------------------------------------------------------------
   Adapted from STAT6250-01_w17-team-6_project1_data_analysis_by_BG.sas
   (stat6250-w17/team-6_project1). Upstream %includes the team's
   data-preparation file to build bank_data_analytic_file over the wire;
   this bundle inlines the same PROC FORMAT block and analytic DATA step
   ahead of BG's three research-question blocks below, which are
   otherwise unchanged (same PROC FREQ / PROC LOGISTIC calls, same
   titles/footnotes).
   --------------------------------------------------------------------- */

/* ---------------------------------------------------------------------
   Adapted from STAT6250-01_w17-team-6_project1_data_preparation.sas
   (stat6250-w17/team-6_project1).

   Upstream pulls bank-additional-full.csv (UCI Bank Marketing Data Set,
   http://archive.ics.uci.edu/ml/machine-learning-databases/00222/) over
   PROC HTTP from a GitHub raw URL. For this bundle the same columns are
   supplied inline as a small public excerpt of that dataset (real UCI
   rows, not fabricated), so the script needs no network access. The
   PROC FORMAT block and the bank_data_analytic_file DATA step below are
   otherwise unchanged from the original file.
   --------------------------------------------------------------------- */

proc format ;
  value agefmt low- 24 = '< 25'
	           25 - 29 = '25 - 30'
	           30 - 34 = '30 - 35'
	           35 - 39 = '35 - 40'
	           40 - 44 = '40 - 45'
	           45 - 49 = '45 - 50'
		   50 - 54 = '50 - 55'
		   55 - 60 = '55 - 60'
		   60 - high = '> 60';

   value $yfmt 'yes' = '1'
	       'no'  = '0';
	       
 value durfmt low- 60 = '< 1 minute'
	     61 - 120 = '1 - 2 minutes'
	     121 - 180 = '2 - 3 minutes'
             181 - 240 = '3 - 4 minutes'
	     241 - 300 = '4 - 5 minutes'
	     301 - 360 = '5 - 6 minutes'
   	     361 - 420 = '6 - 7 minutes'
	     421 - 480 = '7 - 8 minutes'
             481 - 540 = '8 - 9 minutes'
             541 - 600 = '9 - 10 minutes'
	     601 - high = '> 10 minutes';
	     
value pdfmt 1 = '1 day'
	    2 = '2 days'
	    3 = '3 days'
	    4 = '4 days'
	    5 = '5 days'
	    6 = '6 days'
	    7 = '7 days'
	    8 = '8 days'
            9 = '9 days'
            10 - 998 = 'More than 10 days'
	    999 = 'Not previously contacted';
run;

/* inline sample of bank-additional-full.csv (real UCI Bank Marketing
   rows; public, de-identified, aggregate campaign-outcome data --
   see http://archive.ics.uci.edu/ml/machine-learning-databases/00222/) */
data bank_data;
  infile datalines dsd delimiter=';';
  length job $20 marital $10 education $20 default $10 housing $10
         loan $10 contact $10 month $5 day_of_week $5 poutcome $15 y $5;
  input age job $ marital $ education $ default $ housing $ loan $
        contact $ month $ day_of_week $ duration campaign pdays previous
        poutcome $ emp_var_rate cons_price_idx cons_conf_idx euribor3m
        nr_employed y $;
datalines;
41;blue-collar;divorced;basic.4y;unknown;yes;no;telephone;may;mon;1575;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
49;entrepreneur;married;university.degree;unknown;yes;no;telephone;may;mon;1042;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
49;technician;married;basic.9y;no;no;no;telephone;may;mon;1467;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
41;technician;married;professional.course;unknown;yes;no;telephone;may;mon;579;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
45;blue-collar;married;basic.9y;unknown;yes;no;telephone;may;mon;461;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
42;blue-collar;married;basic.9y;no;yes;yes;telephone;may;mon;673;2;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
39;housemaid;married;basic.9y;no;yes;no;telephone;may;mon;935;3;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
28;unknown;single;unknown;unknown;yes;yes;telephone;may;tue;1201;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
44;services;married;high.school;no;yes;no;telephone;may;tue;1030;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
42;technician;married;professional.course;no;no;no;telephone;may;tue;1623;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;yes
56;housemaid;married;basic.4y;no;no;no;telephone;may;mon;261;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
57;services;married;high.school;unknown;no;no;telephone;may;mon;149;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
37;services;married;high.school;no;yes;no;telephone;may;mon;226;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
40;admin.;married;basic.6y;no;no;no;telephone;may;mon;151;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
56;services;married;high.school;no;no;yes;telephone;may;mon;307;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
45;services;married;basic.9y;unknown;no;no;telephone;may;mon;198;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
59;admin.;married;professional.course;no;no;no;telephone;may;mon;139;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
41;blue-collar;married;unknown;unknown;no;no;telephone;may;mon;217;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
24;technician;single;professional.course;no;yes;no;telephone;may;mon;380;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
25;services;single;high.school;no;yes;no;telephone;may;mon;50;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
37;admin.;married;university.degree;no;yes;no;telephone;nov;wed;119;1;6;1;success;-0.1;93.2;-42;4.286;5195.8;no
48;management;married;university.degree;no;yes;no;cellular;nov;mon;112;1;4;1;success;-0.1;93.2;-42;4.191;5195.8;no
42;technician;married;professional.course;unknown;yes;no;cellular;nov;mon;94;1;4;1;success;-0.1;93.2;-42;4.191;5195.8;no
50;entrepreneur;married;university.degree;unknown;yes;no;cellular;nov;mon;77;1;3;1;success;-0.1;93.2;-42;4.191;5195.8;no
36;self-employed;single;university.degree;no;yes;no;cellular;nov;mon;200;2;4;1;success;-0.1;93.2;-42;4.191;5195.8;no
32;blue-collar;married;basic.9y;no;no;no;cellular;nov;mon;1091;2;5;1;success;-0.1;93.2;-42;4.191;5195.8;yes
31;entrepreneur;divorced;basic.4y;no;no;no;cellular;nov;tue;290;1;5;1;success;-0.1;93.2;-42;4.153;5195.8;no
51;admin.;married;university.degree;no;no;no;cellular;nov;tue;104;2;1;1;success;-0.1;93.2;-42;4.153;5195.8;no
54;retired;married;basic.9y;unknown;yes;yes;telephone;may;mon;174;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
46;blue-collar;married;basic.6y;unknown;yes;yes;telephone;may;mon;440;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
50;blue-collar;married;basic.9y;no;yes;yes;telephone;may;mon;353;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
56;housemaid;married;basic.4y;no;no;no;telephone;may;mon;261;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
57;services;married;high.school;unknown;no;no;telephone;may;mon;149;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
40;admin.;married;basic.6y;no;no;no;telephone;may;mon;151;1;999;0;nonexistent;1.1;93.994;-36.4;4.857;5191;no
;
run;

data bank_data_analytic_file;
    Client_ID = _N_;
    retain Client_ID
           Campaign
	   Y
	   Previous
	   Job
	   Age
	   Duration
	   Pdays
           Housing
           Loan
           Marital
           Education
           Default;
    keep   Client_ID
           Campaign
	   Y
	   Previous
	   Job
	   Age
	   Duration
	   Pdays
           Housing
           Loan
           Marital
           Education
           Default;
         
    set bank_data;
run;

*********************************************************************************;
* Research Question Analysis Starting Point;
*********************************************************************************;
title1
"Research Question: What percentage of clients with housing and personal loans apply
for a subscription?" 
;

title2
"Rationale: This will help the bank understand whether a client with (or without) 
loans ia a lucrative target." 
;

*
Methodology: Use PROC FREQ to create a 3-way table. Two tables are generated for
each of the subscription status (Yes, No) with rows indicating housing loan (yes,
no, unknown) and columns indicating personal loan (yes, no, unknown) for each 
client.
;

proc freq data = bank_data_analytic_file;
          tables y*housing*loan/norow nocol ;
		  label loan = "Personal"
                   y = "Subscription Status";
		  title 'Subscription Status by Loans';
run;
title;
footnote;



title1
"Research Question: Which age group of clients have maximum subscriptions?"  
;

title2
"Rationale:  This will help the bank identify the target age group for maximum 
subscriptions." 
;

*
Methodolgy: Use PROC FORMAT to divide the clients age into 5-year bins with
9 categories - <25, 25-30, 30-35, 35-40, 40-45, 45-50, 50-55, 55-60 and >60. 
Then use PROC FREQ to view the counts of subscriptions for each age group.
;

proc freq data = bank_data_analytic_file;
          
          tables y*age/nocum norow nocol list out=by_age;
          format age agefmt.;
          where Y = "yes";
run;

title1
"Research Question: What factors(job, age, education, marital status,
credit default, housing loan, personal loan) pertaining to clients should are 
important to achieve maximum subscriptions?"  
;

title2
"Rationale:  A right mix of relevant features will help the bank expand their 
their target group of customers." 
;

*
Methodology: Use PROC FORMAT to encode the subscription status- '1' indicates 'yes' 
and '0' indicates 'no'. Then use PROC LOGISTIC regression to build a statistical model
and identify statistically significant variables. The explanatory variables used here
are all categorical. The significance level decided is 0.05.
;

proc logistic data = bank_data_analytic_file descending;
              class age 
                    job 
                    marital  
                    education 
                    default  
                    housing
                    loan / param=ref;
	       model y = age
		         job
		         marital
		         education
		         default
		         housing
		         loan;
			  
              format y $yfmt. age agefmt.;
run;
title;
footnote;
