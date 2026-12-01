options obs=100; /* cap input rows for the captured run */

libname mk; /* scratch library holding the stand-in tables */
options user=mk; /* keep the many intermediate tables out of the returned output */
/* Stand-in tables for the restricted DADS extracts the script reads */
data mk.mock_ent04;
  length A6 $2 APEN $5 REG_SIEGE $2;
  input SIREN A6 $ APEN $ EFF_MOY EFF_MOY_1 TR_CA TR_CA_1 REG_SIEGE $ DAT_CREA;
  datalines;
100000001 AZ 4711A 620 600 5 4 11 1990
100000002 AZ 6201Z 800 790 6 6 24 1985
100000003 BC 2511Z 150 140 3 3 52 2001
100000004 BC 4711A 900 910 7 7 75 1978
. BC 4711A 100 100 2 2 75 2005
;
run;

data mk.mock_post_base;
  length SEXE $1 PCS PCS_1 $4 CPFD $1;
  input IDENT_S A6 $ AGE SEXE $ SIREN PCS $ PCS_1 $ S_BRUT S_BRUT_1 CPFD $ NBHEUR;
  datalines;
1 AZ 45 1 100000001 371a 371a 85000 83000 C 1800
2 AZ 38 2 100000001 372b 231a 62000 40000 C 1800
3 AZ 29 2 100000001 541a 541a 24000 23000 P 900
4 AZ 52 1 100000001 233a 233a 41000 40000 C 1800
5 AZ 41 2 100000002 371a 372a 90000 70000 C 1800
6 AZ 33 1 100000002 372b 372b 66000 64000 C 1800
7 AZ 27 2 100000002 621a 621a 28000 27000 C 1800
8 BC 36 1 100000003 372c 541a 58000 30000 C 1800
9 BC 31 2 100000003 372c 372c 57000 56000 P 1100
10 BC 48 1 100000004 371a 371a 99000 97000 C 1800
11 BC 44 2 100000004 561a 561a 25000 24000 P 800
12 BC 39 2 100000004 . 561a 25000 24000 P 800
;
run;

%macro mk(list);
  %local i n;
  %let n = %sysfunc(countw(&list));
  %do i = 1 %to &n;
    %let t = %scan(&list, &i);
    data mk.mock_&t; set mk.mock_post_base; run;
  %end;
%mend;
%mk(post1104 post2104 post2204 post2304 post2404 post2504 post2604 post3104 post4104 post4204 post4304 post5204 post5304 post5404 post7204 post7304 post7404 post8204 post8304 post9104 post9304 post9404 post9704 post9904 )
