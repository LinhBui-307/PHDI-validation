
/******************************************************************************************************************************************

Name of programmer(s): Linh Bui
Adapt the program from Xiao Gu
Dates: 5/1/2024
Purpose of the program:
    Output main study dataset for bootstrapping using R
Population selection
   The MLVS enrolled 914 men from HPFS and HPHC. We excluded participants who did not complete at least one of the baseline and the 
   end-of-study FFQs and the two 7DDRs (n=252 in the MLVS), and men with FFQ-measured total daily energy intakes <800 kcal or >4,000 kcal 
   (n=13).
****************************************************************************************************************************************/


/*******************************************************************/
/**************** Read diet data *********************************/
/********************************************************************/

		%include "&codedir/mlvs_phdi_ffq1.sas";
		%include "&codedir/mlvs_phdi_ffq2.sas";
		proc means data=phdi_ffq1 N mean std min max ; var phdi_ffq1; run; /*N=712*/
		proc means data=phdi_ffq2 N mean std min max ; var phdi_ffq2; run; /*N=652*/


		/*read calorie*/
			data ffq1nut; set finalffq.mlvsffq1_excl_nts (keep=id calor_fs_ffq1); run;
			data ffq2nut; set finalffq.mlvsffq2_excl_nts (keep=id calor_fs_ffq2); run;

			proc sort data=ffq1nut nodupkey  dupout = dups;  by id; run;
			proc sort data=ffq2nut nodupkey  dupout = dups;  by id; run;
			


		/*read multivitamin*/
			data ffq1_foods;    set finalffq.mlvsffq1_raw (keep= id multvit_ffq1 ); if multvit_ffq1=2 then mlvit_ffq1=1;    else mlvit_ffq1=0; run;
			data ffq2_foods;    set finalffq.mlvsffq2_raw (keep= id multvit_ffq2 ); if multvit_ffq2=2 then mlvit_ffq2=1;    else mlvit_ffq2=0; run;

			proc sort data=ffq1_foods nodupkey  dupout = dups;  by id; run;
			proc sort data=ffq2_foods nodupkey  dupout = dups;  by id; run;


		/*merge FFQ data*/
		data ffq_all;
	    merge phdi_ffq1 phdi_ffq2(in=a) ffq1nut ffq2nut ffq1_foods ffq2_foods;
	    by id;
	    if a; /*only keep obs with ffq2*/

			if id = "404814" then delete; /*too many missing values in this obs*/
		    if calor_fs_ffq2=. or calor_fs_ffq2<=800 or calor_fs_ffq2>=4200 then delete;
			if mlvit_ffq2=1 then mlvit=1; else mlvit=0;

			calor_fs_ffq	= mean(calor_fs_ffq1, calor_fs_ffq2);
		    phdi_ffq 		= mean(phdi_ffq1, phdi_ffq2);

		proc sort data=ffq_all nodupkey  dupout = dups;  by id; run;


		proc means data=ffq_all N mean std min max ; var phdi_ffq2; run; /*N=651*/


		/**************** Read 7DDR diet data *********************************/
		%include "&codedir/mlvs_phdi_7ddr.sas";

		data dr_all;
	    	set ddr_week14;

			if id = "404814" then delete; /*too many missing values*/
		    calor_fs_drs	= calor7ddrn_week14;
		    phdi_week 		= phdi_week14;

			if calor_fs_drs=. or calor_fs_drs<=800 or calor_fs_drs>=4200 then delete;
		
		proc sort data=dr_all nodupkey  dupout = dups;  by id; run;
		proc means data=dr_all N mean std min max ; var phdi_week; run; /*N=668*/



/*******************************************************************/
/**************** Read Covariates**********************************/
/********************************************************************/

options nomlogic;
options nomprint;

/*Age*/
		data intake;
		    set mlvs.dr_nts_longform;

		    yearintake = year(dintake_dr);
		    keep id dintake_dr yearintake;run;

			proc sort data=intake;by id dintake_dr;run;
			proc sort data=intake nodupkey out=intake_nodup;by id;run;


		data yob;
		    set demo.mlvs_demographic;

		    keep id yearofBirth cohort;run;
			proc sort data=yob nodupkey  dupout = dups;  by id; run;

		data age;
		    merge intake_nodup(in=a) yob(in=b);
		    by id;
		    if a=b;
		    agecon = yearintake - yearofBirth;run;




/*race and baseline variables */
		%hp86(keep=id hbp86 
					betab86 lasix86 diur86 calcb86 ald86 htnrx86 basehighbp
					chol86 antch86 basehightc 
					seuro86 scand86 ocauc86 afric86 asian86 oanc86 eth3g white 
					mmi86  fmi86  );

				 
				if hbp86 ne 1 then hbp86=0;
				if (betab86 =1 or lasix86=1 or diur86 =1 or calcb86=1 or ald86=1) then htnrx86=1; else htnrx86=0;
				if htnrx86=1 or hbp86=1	then basehighbp=1; 	else basehighbp=0;


				if antch86=1 then hchtx86=1;else hchtx86=0;
				if hchtx86=1 or chol86=1 then basehightc=1;	else basehightc=0;

				if seuro86=1 then eth3g =1; 	 /*white*/
				else if scand86=1 then eth3g =1; /*white*/
				else if ocauc86=1 then eth3g =1; /*white*/
				else if afric86=1 then eth3g =2; /*black*/
				else if asian86=1 then eth3g =3; /*other (asian)*/
				else if oanc86=1  then eth3g =3; /*other*/
				else eth3g=1; /*other*/
				if eth3g=1 then white=1; else white=0;
 				
				

/*drug use and other variables */
	%hp12(keep= id mar12 lalon12
				/*hypertension*/
								hbp12 chol12 highbp
								betab12 ace12 lasix12 thiaz12 calcb12 arb12 anthp12 htnrx12 
				/*high cholesterol*/
								stat12 mev12 zoc12 crest12 prav12 lip12 ostat12 ochrx12 chrx12 hchtx12 hightc
				/*aspirin use*/	asp12);

				if lalon12 ne 1 then lalon12=0;
				if asp12 ne 1 then asp12=0;

				/*Hypertension*/
				if hbp12 ne 1 then hbp12=0;
				if (betab12 =1 or ace12=1 or lasix12=1 or thiaz12 =1 or calcb12=1 or arb12=1 or anthp12=1) then htnrx12=1;	else htnrx12=0;
				if htnrx12=1 or hbp12=1	then highbp=1; 	else highbp=0;

				/*High choles*/
				if stat12=1 or mev12=1 or zoc12=1 or crest12=1 or prav12=1 or lip12=1 or ostat12=1 then chrx12=1; else chrx12=0;
				if chrx12=1 or ochrx12=1 then hchtx12=1;else hchtx12=0;
				if hchtx12=1 or chol12=1 then hightc=1;	else hightc=0;

				if asp12 ne 1 then asp12=0;

				proc sort;by id;run;


/*alcohol*/
	%h10_nts(keep=id calor10n alco10n);  
				proc sort;by id;run;


/*smoking*/
    %hp_der_2 (keep=id  smoke10 smoke12 smk3status cgnm08 cgnm10 pckyr08 pckyr10 pckgr08 pckgr10 wt08 wt10);

						/*label smokeXX: 1.Never;  2.Past; 3.No, unknown past history;   4.Current; 5.PASSTHRU;*/
			     if 	 smoke12 in (1,5) 	then smk3status = 1; /*never*/
				 else if smoke12 in (2,3) 	then smk3status = 2; /*past*/
				 else if smoke12 in (4) 	then smk3status = 3; /*current*/
				 else smk3status = 2;

				 if smoke10 in (2,3,4) and smoke12 in (1,2,3,5) then smk3status=2; /*integrate with info in smoke10*/

/*family history*/
   %hp_der (keep=	id	bmi86
		            fdb3087 mdb3087 sdb3087 bdb3087 fdb2987 mdb2987 sdb2987 bdb2987 dbfh87
                  	fclc86 afclc86 mclc86 amclc86 cafh86
                  	fclc90 fpro90  mclc90 sclc90 spro90 cafh90 stpyr86 cafh90);

				/** family history of db **/
				dbfh87=0;    * onset after age 30 presumed to be NIDDM;
				if fdb3087=1 or mdb3087=1 or sdb3087=1 or bdb3087=1 then dbfh87=1;

				/**family history of Cancer***/
				cafh86=0; if fclc86=1 or mclc86=1 then cafh86=1;
				cafh90=0; if fclc90=1 or fpro90=1 or  mclc90=1 or sclc90=1 or spro90=1 then cafh90=1;

				proc stdize data=hp_der out=hp_der reponly method=mean; var bmi86; run;/*fill in missing by mean value*/

				proc sort;by id;run;


	%hp90(keep=id mdb90 fdb90 sdb90 dbfh90 ); 
				if mdb90=1 or fdb90=1 or sdb90=1 then dbfh90=1;	else dbfh90=0;
				proc sort;by id;run;


	%hp92(keep=id mdb92 fdb92 sdb92 dbfh92 
		  		mlng92 mclc92 flng92 fclc92 fpro92 slng92 sclc92 spro92 cafh92);
				if mdb92=1 or fdb92=1 or sdb92=1 then dbfh92=1;	else dbfh92=0;
				if mlng92=1 or mclc92=1 or flng92=1 or fclc92=1 or fpro92=1 or slng92=1 or sclc92=1 or spro92=1 then cafh92=1; else cafh92=0;	             
				proc sort;by id;run;

	%hp96(keep=id pclc96 sclc196 sclc296 fpro96 bpro196 bpro296 sbrc196 mbrcn96 cafh96 );
       			if pclc96=1 or sclc196=1 or sclc296=1 or fpro96=1 or bpro196=1 or bpro296=1 or sbrc196=1 or mbrcn96=1 then cafh96=1; else cafh96=0;
				proc sort;by id;run;

	data famhis; 
		merge hp_der hp86 hp90 hp92 hp96; by id; 
			/* Set up family hx of MI */
			   mifh=0; if mmi86=1 or fmi86=1 then mifh=1;

			/* Set up family hx of diabetes */
			   dbfh=0; if dbfh87=1 or dbfh90=1 or dbfh92=1 then dbfh=1;
		   
			/* Set up family hx of cancer */
			   cafh=0; if cafh86=1 or cafh90=1 or cafh92=1 or cafh96=1 then cafh=1; run;

	data famhis; set famhis; keep id dbfh mifh cafh; run;
    proc sort data=famhis nodupkey  dupout = dups;  by id; run;




/*blood*/
		data blood1;set blood.mlvs_blood1;proc sort data=blood1;by id;run;
		data blood2;set blood.mlvs_blood2;proc sort data=blood2;by id;run;

		data blood;
		    merge blood1(in=a) blood2(in=b);
		    by id;
		    if a; /*first blood*/

		    if smoke_bqu1 =2 or smoke_bqu2 =2 then catsmkf=1;  else catsmkf=0; run;

		proc sort data=blood nodupkey  dupout = dups;  by id; run;
		proc freq data=blood;tables catsmkf;run;

/*physical activity during LVS*/
		data paq1;set paq.mlvs_paq_one_mets;

						actHRs_paq1=sum(walkh_paq1, jogh_paq1, runh_paq1, bikh_paq1, swimh_paq1, tennh_paq1, squah_paq1, aerh_paq1, linth_paq1, moutdh_paq1, houtdh_paq1, 
		        						wtah_paq1, wtlh_paq1, stairsh_paq1, stwkwkh_paq1, stwkhmh_paq1); run;
		proc stdize data=paq1 out=paq1 reponly method=mean; var actHRs_paq1; run;/*fill in missing by mean value*/
		proc stdize data=paq1 out=paq1 reponly method=mean; var bmi_paq1; run;/*fill in missing by mean value*/
		proc sort data=paq1;by id;run;



		data paq2;set paq.mlvs_paq_two_mets; 
		    			actHRs_paq2=sum(walkh_paq2, jogh_paq2, runh_paq2, bikh_paq2, swimh_paq2, tennh_paq2, squah_paq2, aerh_paq2, linth_paq2, moutdh_paq2, houtdh_paq2, 
		        						wtah_paq2, wtlh_paq2, stairsh_paq2, stwkwkh_paq2, stwkhmh_paq2); run;
		proc stdize data=paq2 out=paq2 reponly method=mean; var actHRs_paq2; run;/*fill in missing by mean value*/
		proc sort data=paq2;by id;run;


		data paq;
		    merge paq1(in=a) paq2(in=b);
		    by id;
		    if a=b;
		    actHRs_paq = mean(actHRs_paq1, actHRs_paq2); run;
		proc sort data=paq nodupkey  dupout = dups;  by id; run;



/*Neighborhood SES*/
	   	%include "&workdir/hpfs_nses.sas";
		data nses;
		   set nses_hp; keep id nses_10 nses_12; run; 
		   proc stdize data=nses out=nses reponly method=mean; var nses_12; run;
		  



/*merge data*/

data val0;
	    merge ffq_all(in=a) dr_all(in=b) age(in=c);
	    if a=b=c;
	    by id;
	    keep id agecon calor_fs_ffq calor_fs_ffq2 phdi_ffq  phdi_ffq2
	                   calor_fs_drs  phdi_week mlvit cohort;
		
		proc sort data=val0 nodupkey  dupout = dups;  by id; run;



*%include "&workdir/indic3.sas";

data valid;
	    merge val0(in=a) hp86 hp12 h10_nts hp_der hp_der_2 famhis blood paq nses end=_end_;
	    by id;
	    if first.id and a;
		run;
		proc freq data=valid;tables catsmkf catsmkf*cohort;run;



data valid; set valid end =_end_; /*not Pilgrim participants*/;
	
	/*BMI at LVS*/
	        if       0<   bmi_paq1 <23 then bmic=1;
	         else if 23=< bmi_paq1 <25 then bmic=2;
	         else if 25=< bmi_paq1 <30 then bmic=3;
	         else if 30=< bmi_paq1 <35 then bmic=4;
	         else if 35=< bmi_paq1     then bmic=5;
			 else bmic=3;

	       %indic3(vbl=bmic, prefix=bmic, reflev=1, min=2, max=5, missing=., usemiss=0,
	                    label1='bmi<23', 
	                    label2='bmi 23-24.9',
	                    label3='bmi 25-29.9', 
	                    label4='bmi 30.0-34.9', 
	                    label5='bmi 35.0+');

	/*BMI at baseline 1986*/
	            if      0<   bmi86 <23 then bmib=1;
	         else if 23=< bmi86 <25 then bmib=2;
	         else if 25=< bmi86 <30 then bmib=3;
	         else if 30=< bmi86 <35 then bmib=4;
	         else if 35=< bmi86     then bmib=5;
			 else bmib=3;

	        %indic3(vbl=bmib, prefix=bmib, reflev=1, min=2, max=5, missing=., usemiss=0,
	                    label1='bmi<20.9', 
	                    label2='bmi 23-24.9',
	                    label3='bmi 25-29.9', 
	                    label4='bmi 30.0-34.9', 
	                    label5='bmi 35.0+');

   					 if   bmib <=2 then bmib25=0; else  bmib25=1;
				     if   bmib <=3 then bmib30=0; else  bmib30=1;
				           if   bmib <=2 then bmib3cat=1;
				     else  if   bmib <=3 then bmib3cat=2;
				     else  if  4 <=bmib  then bmib3cat=3;

        	%indic3(vbl= bmib3cat, prefix= bmib3cat, min=2, max=3, reflev=1, missing=., usemiss=0,
						label1='Normal or Underweight (<25 kg/m2)',
		                label2='Overweight(25-29.9 kg/m2)',
		                label3='Obese (>=30 kg/m2)');



	/*Physical activity at LVS*/
		    if 0<=actHRs_paq<3 then actc=1;
		    else if actHRs_paq>=3 and actHRs_paq<9 then actc=2;
		    else if actHRs_paq>=9 and actHRs_paq<18 then actc=3;
		    else if actHRs_paq>=18 and actHRs_paq<27 then actc=4;
		    else if actHRs_paq>=27 then actc=5;
		    else actc=3;

		   %indic3(vbl=actc, prefix=actc, min=2, max=5, reflev=1, missing=., usemiss=0);
			if actHRs_paq>=7.5 	 then active=1; 	else active=0;

	/*Alcohol in 2010*/	 
                                                     alc6cat=1;
            if alco10n=0.0                     then alc6cat=1;
            else if alco10n>0.0  and alco10n<5.0   then alc6cat=2;
            else if alco10n>=5.0 and alco10n<10.0  then alc6cat=3;
            else if alco10n>=10.0 and alco10n<15.0 then alc6cat=4;
            else if alco10n>=15.0 and alco10n<30.0 then alc6cat=5;
            else if alco10n>=30.0                   then alc6cat=6;
		    else alc6cat=3;
 
		   %indic3(vbl=alc6cat, prefix=alc6cat, min=2, max=6, reflev=1, usemiss=0,
		                label1='0 g/d',
		                label2='0.1-4.9 g/d',
		                label3='5.0-9.9 g/d',
		                label4='10.0-14.9 g/d',
		                label5='15.0-29.9 g/d',
		               label6='30+ g/d');
			/*alcohol 3 level*/
			if alc6cat =1 			then alc3cat=1; /*non-drinkers*/
			if alc6cat in (2,3) 	then alc3cat=2; /*0-9.9 gm alc/day*/
			if alc6cat in (4,5,6)	then alc3cat=3; /*>=10 gm alc/day*/
			%indic3(vbl=alc3cat, prefix=alc3cat, min=2, max=3, reflev=1, missing=., usemiss=0,
						 label1='NON-DRINKERS',
	                     label2='0-9.9 gm ALC/DAY',
	                     label3= 'GREATER THAN 10 gm ALC/DAY');

			if alc6cat in (2,3,4,5,6) then nondrinker=0;  else nondrinker=1;

	/*Smoking*/
    /*Smoke or not at first blood collection*/if catsmkf=. then catsmkf=0;
	/*smoke from HPFS*/
			%indic3(vbl=smk3status, prefix=smk3status, min=2, max=3, reflev=1, missing=., usemiss=0,
			       			label1='Never smoker',
			                label2='Past smoker',
			                label3='Current smoker');

			if 	smk3status ge 2 	then smkever=1;  else smkever=0;


	/*Other covar*/
    calor_ffq = calor_fs_ffq2; /*using ff2 only*/
    calor_drs = calor_fs_drs;

	marry=mar12;
	lalone=lalon12;
	nsesz = nses_12;

	mvit=mlvit;
	aspirin=asp12;
run;


proc rank data=valid  out=valid group=5; /*dataset quintile = dataset read in + XXq newly created variables */
						var 	nsesz 	;
						ranks 	nseszq ;run;
data valid; set valid end =_end_; 
						%indic3(vbl=nseszq, prefix=nseszq, min=1, max=4, reflev=0, missing=., usemiss=0); run;

		
 
data valid;
		   	set valid;
		    keep id agecon cohort
							/*ffq*/		calor_fs_ffq calor_fs_ffq2 calor_ffq phdi_ffq  phdi_ffq2
			               /*7ddr*/		calor_fs_drs  calor_drs phdi_week
 
						   /*fixed*/ 	bmib &bmib_ bmib3cat &bmib3cat_ bmib25 bmib30
										white basehighbp basehightc  dbfh mifh cafh 

					/*covar in 2012*/ 	marry lalone nsesz &nseszq_ 
										smk3status &smk3status_  smkever catsmkf 
										alc6cat &alc6cat_ alc3cat &alc3cat_
										actc &actc_ active
										highbp hightc 
										mlvit mvit aspirin asp12
										bmic &bmic_  ; run;


libname out "&codedir/dat";
data out.valid_mlvs; set valid; run; 

proc means data=valid; run;    
proc freq data=valid;tables smkever;run;

