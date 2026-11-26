
/*options mlogic symbolgen mprint;*/
%Macro inds(vbl=,study1=,beta1=,se1=,study2=,beta2=,se2=,study3=,beta3=,se3=,dat=);  
Data metaanal; 
    Length vbl $8 study $8;
   vbl="&vbl.";
  %do n=1 %to 3; 
   study="&&study&n.";
   beta=&&beta&n.;
   se=&&se&n.;
   Output;
  %end;  
Run;
title "Exposure variable &&vbl.";
Proc print;
Run;
%metaanal(data=metaanal,beta=beta,se_or_var=s,se=se,studylab=study,pooltype=fixed,explabel=meat,
outcomelabel=diab,wt=1,outdat=outrrc, noprint=F,loglinear=T,printcoeff=T);

data &vbl.es;
set outrrc_p;
ind_var=substr(shortname,1,2);
if ind_var='OR';
if shortname='OR/RR (F)';
varp="&vbl.";
drop ind_var shortname varlabel testing;
run;

data &vbl.q;
set outrrc_p;
if shortname='Q';
varp="&vbl.";
pq=pvalue;
keep varp pq;
run;

data &vbl;
merge &vbl.es &vbl.q;
by varp;
run;

%Mend inds;
%inds(vbl=phdi20_uc, study1=nhs, beta1=-0.227124484, se1=0.014062214, study2=nhs2, beta2=-0.211411316, se2=0.034161066, study3=hpfs, beta3=-0.160276527, se3=0.012729533);
%inds(vbl=phdi20_c, study1=nhs, beta1=-0.322310532, se1=0.053084133, study2=nhs2, beta2=-0.243027572, se2=0.069963719, study3=hpfs, beta3=-0.197506448, se3=0.034678265);
run;

data metantables;
set
phdi20_uc
phdi20_c
;


variable=varp;
RR=varvalue;
ProbChisq=pvalue;
run;

proc sort data=metantables; by variable ; run;



                            ***
                        ***     ***
                    ***            ***
                ***    metan-output    ***
                    ***            ***
                        ***     ***
                            ***;

ods rtf file='meta_phdi20.rtf';
proc print data=metantables noobs;
    var variable RR ProbChisq pq;
   run;
ods rtf close;