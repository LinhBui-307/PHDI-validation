
/******************************************************************************************************************************************

Name of programmer(s): Linh Bui
Adapt the program from Xiao Gu
Dates: 5/1/2024
Purpose of the program:
    Output main study dataset for bootstrapping using R
Population selection
   The WLVS enrolled 796 women from NHS and NHSII. We excluded participants who did not complete at least one of the baseline and the 
   end-of-study FFQs and the two 7DDRs (n=41 in the WLVS), and women with FFQ-measured total daily energy intakes <600 kcal or >3,500 kcal 
   (n=19).
****************************************************************************************************************************************/



/*******************************************************************/
/**************** Read diet data *********************************/
/********************************************************************/

		%include "&codedir/wlvs_phdi_ffq1.sas";
		%include "&codedir/wlvs_phdi_ffq2.sas";
		proc means data=phdi_ffq1 N mean std min max ; var phdi_ffq1; run; /*N= */
		proc means data=phdi_ffq2 N mean std min max ; var phdi_ffq2; run; /*N= */


		/*read calorie*/
			data ffq1nut; set finalffq.wlvsffq1_excl_nts (keep=id calor_fs_ffq1); run; /* excluded obs with >70 blank items and implausible energy intake*/
			data ffq2nut; set finalffq.wlvsffq2_excl_nts (keep=id calor_fs_ffq2); run;

			proc sort data=ffq1nut nodupkey  dupout = dups;  by id; run;
			proc sort data=ffq2nut nodupkey  dupout = dups;  by id; run;
			


		/*read multivitamin*/
			
			data ffq1_foods;    set finalffq.wlvsffq1_raw (keep= id multvit_ffq1 ); if multvit_ffq1=2 then mlvit_ffq1=1;    else mlvit_ffq1=0; run;
			data ffq2_foods;    set finalffq.wlvsffq2_raw (keep= id multvit_ffq2 ); if multvit_ffq2=2 then mlvit_ffq2=1;    else mlvit_ffq2=0; run;

			proc sort data=ffq1_foods nodupkey  dupout = dups;  by id; run;
			proc sort data=ffq2_foods nodupkey  dupout = dups;  by id; run;


		/*merge FFQ data*/
		data ffq_all;
	    merge phdi_ffq1 phdi_ffq2(in=a) ffq1nut ffq2nut ffq1_foods ffq2_foods;
	    by id;
	    if a; /*only keep obs with ffq2*/

			if calor_fs_ffq2=. or calor_fs_ffq2<=600 or calor_fs_ffq2>=3500 then delete;
			if mlvit_ffq2=1 then mlvit=1; else mlvit=0;

			calor_fs_ffq	= mean(calor_fs_ffq1, calor_fs_ffq2);
		    phdi_ffq 		= mean(phdi_ffq1, phdi_ffq2);

		proc sort data=ffq_all nodupkey  dupout = dups;  by id; run;


		proc means data=ffq_all N mean std min max ; var phdi_ffq2; run; /*N= */


		/**************** Read 7DDR diet data *********************************/
		%include "&codedir/wlvs_phdi_7ddr.sas";

		data dr_all;
			set ddr_week14;

		    calor_fs_drs	= calor7ddrn_week14;
		    phdi_week 		= phdi_week14;

			if calor_fs_drs=. or calor_fs_drs<=600 or calor_fs_drs>=3500 then delete;
		
		proc sort data=dr_all nodupkey  dupout = dups;  by id; run;
		proc means data=dr_all N mean std min max ; var phdi_week; run; /*N=668*/



/*******************************************************************/
/**************** Read Covariates**********************************/
/********************************************************************/

options nomlogic;
options nomprint;

/*Age*/
		data intake;
		    set wlvs.dr_nts_longform;

		    yearintake = year(dintake_dr);
			monthintake= month(dintake_dr);
		    keep id dintake_dr yearintake monthintake ;run;

			proc sort data=intake;by id dintake_dr;run;
			proc sort data=intake nodupkey out=intake_nodup;by id;run;


		data yob;
		    set demo.wlvs_consented;
    			id = nurseid*1;
    			keep id birthyear cohort;run;
			proc sort data=yob nodupkey  dupout = dups;  by id; run;


		data age;
		    merge intake_nodup(in=a) yob(in=b) end=_end_;;
		    by id;
		    if a=b;
		    agecon = yearintake - birthyear; 
			agemon = (yearintake - birthyear)*12 + monthintake; run;  /*age in months*/




/*race and baseline variables: 1986 for NHS1 and 1991 for NHS2 */
		%der7620 (keep=id bmibase bmi86 bmi10 race9204 smkdr08 smkdr10 nhor08 nhor10 
						race white  bmia smk5cat  phmsstatus cohort);
					 cohort=1;

					 race=.;
							 if  race9204=1 	  then race=1; /*1.White*/
				      else   if  race9204=2       then race=2; /*2. Black*/
				      else   if  race9204=4 	  then race=3; /*3. Asian*/
					  else   if  race9204 in(3,5) then race=4; /*4. Others*/

					  if race9204=1 then white=1; else white=0;

					bmia=bmi10;
					bmibase=bmi86;

					if smkdr10 in (.,0,15)	then smkdr10 = smkdr08;

					 		 if smkdr10=1 					then smk5cat=1; *never;
				        else if smkdr10 in(2,3,4,5,6,7,8) 	then smk5cat=2; *past smoker;
				        else if smkdr10 in (9,10) 			then smk5cat=3; *current, 1-14 cigs ;
				        else if smkdr10 = 11 				then smk5cat=4; *current, 15-24 cigs ;
				        else if smkdr10 in(12,13,14) 		then smk5cat=5; *current, 25+ cigs ;
				        else 									 smk5cat=1; *mising now is never;

			 		if nhor10=. or nhor10=0 then nhor10 = nhor08;
					
			  				  if nhor10 in (0,1,.) 	then phmsstatus=1;
				         else if nhor10 in (2,6) 	then phmsstatus=2;
				         else if nhor10 in (3,5) 	then phmsstatus=3;
				         else if nhor10 =4 			then phmsstatus=4;
				         else 							 phmsstatus=1;
		proc sort;by id;run;
		
 			


		%der8919 (keep=id bmibase bmi91 bmi11  race8905 smkdr09 smkdr11 nhor09 nhor11 
						race white  bmia smk5cat  phmsstatus cohort);
					cohort=2;
					race=.;	
								   if  race8905=1 	  	then race=1; /*1.White*/
							else   if  race8905=2     	then race=2; /*2. Black*/
							else   if  race8905=4 	  	then race=3; /*3. Asian*/
							else   if  race8905 in(3,5)	then race=4; /*4. Others*/
						if race8905=1 then white=1; else white=0;

					bmia=bmi11;
					bmibase=bmi91;

					if smkdr11 in (.,0,15)	then smkdr11 = smkdr09;

					 		 if smkdr11=1 					then smk5cat=1; *never;
				        else if smkdr11 in(2,3,4,5,6,7,8) 	then smk5cat=2; *past smoker;
				        else if smkdr11 in (9,10) 			then smk5cat=3; *current, 1-14 cigs ;
				        else if smkdr11 = 11 				then smk5cat=4; *current, 15-24 cigs ;
				        else if smkdr11 in(12,13,14) 		then smk5cat=5; *current, 25+ cigs ;
				        else 									 smk5cat=1; *mising now is never;
			 		if nhor11=. or nhor11=0 then nhor11 = nhor09;
					
			  				  if nhor11 in (0,1,.) 	then phmsstatus=1;
				         else if nhor11 in (2,6) 	then phmsstatus=2;
				         else if nhor11 in (3,5) 	then phmsstatus=3;
				         else if nhor11 =4 			then phmsstatus=4;
				         else 							 phmsstatus=1;
		proc sort;by id;run;

		

/*drug use and other variables WLVS (2010-2012) */
/*NHS1*/
		 %nur10(keep= id 
						/*hypertension drug*/  highbp hbp10 bprx10 lasix10 thiaz10 ace10 ccblo10 betab10 k10 htnrx10 
						/*high cholesterol drug*/ hightc chol10 mev10 zoc10 crest10 prav10 lip10 ostat10 oclrx10 hchtx10);

						if bprx10=1 or lasix10=1 or thiaz10=1 or ace10=1 or ccblo10=1 or betab10=1 or k10=1 then htnrx10=1; else htnrx10=0; 
						if htnrx10=1 or hbp10=1	then highbp=1; 	else highbp=0;

						if mev10=1 or zoc10=1 or crest10=1 or prav10=1 or lip10=1 or ostat10=1 or oclrx10=1 then hchtx10=1; else hchtx10=0;
						if hchtx10=1 or chol10=1 then hightc=1;	else hightc=0;
						proc sort;by id;run;

		 %nur12(keep= id marry12 alone12 marry lalone);	
						if alone12=1 then lalone=1; else lalone=0;
						if marry12=1 then marry=1; else marry=0; proc sort;by id;run;
		%meds8016(keep=id aspirin aspu10); if aspu10 = 1 then aspirin=1; else aspirin=0; run;
		/*%supp8016(keep=id mvit mvitu10); 	if mvitu10 = 1 then mvit=1;   else mvit=0; run;


/*NHS2*/
		%nur09(keep= id alone09 marry09	 marry lalone);
						if alone09=1 then lalone=1; else lalone=0;
						if marry09=1 then marry=1; else marry=0;
						proc sort;by id;run;
		%nur11(keep= id 
						/*hypertension drug*/  highbp hbp11 thiaz11 lasix11 k11 ccblo11 betab11 ace11 angio11 bprx11 htnrx11
						/*high cholesterol drug*/ hightc chol11 mev11 zoc11 crest11 prav11 lip11 oclrx11 ostat11 statinpt11 hchtx11,noformat=T);
						if (thiaz11=1 or lasix11=1 or k11=1 or ccblo11=1 or betab11=1 or ace11=1 or angio11=1 or bprx11=1 ) 	then htnrx11=1;   else htnrx11=0;
						if htnrx11=1 or hbp11=1	then highbp=1; 	else highbp=0;

						if mev11=1 or zoc11=1 or crest11=1 or prav11=1 or lip11=1 or			  oclrx11=1	or ostat11=1 or statinpt11=1 	then hchtx11=1; else hchtx11=0;
						if hchtx11=1 or chol11=1 then hightc=1;	else hightc=0;
						
		%meds8917(keep= id aspirin aspu11);if aspu11 = 1 then aspirin=1; else aspirin=0; run;	/*  0.nonuser; 1.current user; 9.unknown status*/									 					
		/*%supp8915(keep= id mvit mvitu11 ); if mvitu11 = 1 then mvit=1;   else mvit=0; run;/*  0.nonuser; 1.current user; 9.unknown status*/
						 						

/*alcohol*/
		%n10_nts(keep=id alco10n alco);  alco=alco10n;  proc sort; by id; run;
		%n11_nts(keep=id alco11n alco);  alco=alco11n; proc sort; by id; run;
   
 
/*family history and baseline HBP and choles*/
/*NHS1*/
					 /*** read family history of diabetes AND (colorectal cancer or breast cancer) 1982 ***/
				    %nur82(keep=id fdb82 sdb82 mdb82 bdb82 dbfh82
									mclc82 fclc82 sclc82 bclc82 mbrcn82 sbrcn82 cafh);
				       	dbfh82=0; if fdb82=1 or mdb82=1 or sdb82=1 or bdb82=1 then dbfh82=1;
						cafh=0; if mclc82=1 or fclc82=1 or sclc82=1 or bclc82=1 or mbrcn82=1 or sbrcn82=1 then cafh=1;run;
						/*f=father; m=mother; s=sister; b=brother; db= diabetes (not specify type 1 or 2 in data dictionary file*/
	
					 %nur86(keep=id db86 hbp86 str86 chol86);
					  			if hbp86 ne 1 then hbp86=0; run;

					 %nur88(keep=id /*hypertension*/ thiaz88 ccblo88 betab88 ace88 bprx88 htnrx88 
									 /*choles*/ clrx88 hchtx88 
									/*family hisof diabetes 1988*/ fdb88 sdb88 mdb88 bdb88 dbfh88);

			  			if (thiaz88=1 or ccblo88 =1 or betab88 =1 or ace88=1 or bprx88=1) then htnrx88=1; else htnrx88=0; 
						if clrx88=1 then hchtx88=1; else hchtx88=0;
 							dbfh88=0; if fdb88=1 or mdb88=1 or sdb88=1 or bdb88=1 then dbfh88=1; run;

	
				    /*** read family history of diabetes AND hypertension 1992 ***/
				    %nur92(keep= id fdb92 sdb92 mdb92 dbfh92 fhbp92 shbp92 mhbp92 hbpfh92);
				       dbfh92=0; if fdb92=1 or mdb92=1 or sdb92=1 then dbfh92=1; 
					   /*s = sibling*/
				       hbpfh92=0;if fhbp92=1 or mhbp92=1 or shbp92=1 then hbpfh92=1; run; 


				    /*** read family history of MI (parents) 1976 to 1984 ***/
				    %n767880(keep = id mmi76 fmi76 ammi76 afmi76 mothmi76 fathmi76 mifh76);
					/*ammi76: age mother 1st M.I.*; afmi76: age father at 1st M.I.*/
					/*** note: family history of MI before 60 years, ref: Fung T AJCN 2009paper PMC2667454***/
						mifh76=0;
						if mmi76=1 and ammi76<=60 then mothmi76=1;
						if fmi76=1 and afmi76<=60 then fathmi76=1;
				     	if mothmi76=1 or fathmi76=1 then mifh76=1;run;


				   %nur84(keep= id mmi84 ammi84 fmi84 afmi84  mothmi84 fathmi84 mifh84);
				   /* all diseases callin from nur84 code 2 as Yes, in order to be consistent with other
                      recode and rename to be the similiar names */
						mifh84=0;
						if mmi84=2 and  1<=ammi84<=2 then mothmi84=1;
					    if fmi84=2 and  1<=afmi84<=2 then fathmi84=1;
						  /*ammi84: age mother had mi (L6)
	                          $range 0 - 4
	                           0 = blank       
	                           1 = before age 50   
	                           2 = age 50-60      
	                           3 = after age 60  
	                           4 = age unknown*/
					    if mothmi84=1 or fathmi84=1 then mifh84=1; run;


				    /*** read family history of MI & stroke (brother/sister) 1996 ***/
				   %nur96(keep= id brmi96 brmid96 smi96 smid96 mifh96 bstr96 bstrd96 sstr96 sstrd96 strfh96);
						 /*brmid96: MI Brother Age dx (L24)
							1=<age 50, 2=50-55, 3=60-69, 4=70+, 5=unknown */
						mifh96=0; if (brmi96=1 and brmid96 in (1,2)) or (smi96=1 and smid96 in (1,2)) then mifh96=1; 
				      	strfh96=0;if (bstr96=1 and bstrd96 in (1,2)) or (sstr96=1 and sstrd96 in (1,2)) then strfh96=1; run;


				    /*** read family history of MI & stroke (brother/sister/offspring-MI///parents/sibling for stroke) in 2008***/
				   %nur08(keep= id brmi08 brmid08 smi08 smid08 omi08 omid08 mifh08 mstr08 mstrd08 fstr08 fstrd08 sstr08 sstrd08 strfh08);
				      mifh08=0; if (brmi08=1 and brmid08 in (1,2)) or (smi08=1 and smid08 in (1,2)) or (omi08=1 and omid08 in (1,2)) then mifh08=1; 
				      strfh08=0;if (mstr08=1 and mstrd08 in (1,2)) or (fstr08=1 and fstrd08 in (1,2)) or (sstr08=1 and sstrd08 in (1,2)) then strfh08=1; run;


					data familyhis_nhs1;
				      merge   n767880 nur82 nur84 nur86 nur88  nur92 nur96 nur08;
				      by id; 

					  /*baseline HBP and cholesterolmia*/
						if htnrx88=1 or hbp86=1	then basehighbp=1; 	else basehighbp=0;			
						if hchtx88=1 or chol86=1 then basehightc=1;	else basehightc=0;

					  /*diabetes, mi, cancer*/
				      dbfh	=0; if dbfh82=1 or dbfh88=1 or dbfh92=1 			then dbfh=1;
				       mifh	=0; if mifh76=1 or mifh84=1 or mifh96=1 or mifh08=1 then mifh=1;
				      strfh	=0; if strfh96=1 or strfh08=1          				then strfh=1;				 

				      keep id basehighbp basehightc cafh dbfh mifh ;
				      proc sort data=familyhis_nhs1 nodupkey; by id; run;


/*NHS2*/

				%nur89(keep= id hbp89  chol89 db89 mi89 ang89 str89 
								fdb89 mdb89 bdb89 sdb89 dbfh89 insul89 ohypo89 
								fhbp89 mhbp89 bhbp89 shbp89 hbpfh  icda89 thiaz89 betab89 lasx89 ald89 
								mclc89 fclc89 sclc89 bclc89 ambrc89 asbrc89 amgbc89 /*Mat Grandmother*/ apgbc89 /*Pat Grandmother*/ cafh 
								ammi89 afmi89 mifh89   );
								
								cafh=0;  if mclc89=1 or fclc89=1 or sclc89=1 or bclc89=1 or
											ambrc89 in (1,2,3) or asbrc89 in (1,2,3) or amgbc89 in (1,2,3) or apgbc89 in (1,2,3) then cafh=1;
								hbpfh=0; if fhbp89=1 or mhbp89=1 or bhbp89=1 or shbp89=1	then hbpfh=1;
								dbfh89=0;if fdb89=1  or mdb89=1  or bdb89=1  or sdb89=1 	then dbfh89=1;
								mifh89=0;  if ammi89 in (1,2,3) or afmi89 in (1,2,3) then mifh89=1; /*1.<age 40    2.age 40-49   3.age 50-59    4.age 60+   5.age unknown   6.pass through*/
																
								ang89=mi89; /*in 1989, only mi89 (MI/Angina) was available*/
								run;


				%nur91(keep= id hbp91 chol91 db91 mi91 ang91 str91);	run;
						
				%nur93(keep= id hbp93 chol93 db93 mi93 ang93 str93 
								thiaz93 aht93 htnrx93 
								mmi93/* mother died of heart disease*/ myod93/* age mother died: 1.<50, 2.50-59, 3.60-69, 4.70-79, 5.80+, 6.PT*/
								fmi93 fyod93 mifh93  );
								/*can93=0; if brcn93=1 or ocan93=1 or mel93=1 then can93=1;*/
								if (mmi93=1 and 0<myod93<=2) or (fmi93=1 and 0<fyod93<=2) then mifh93=1; else mifh93=0;
								if (thiaz93=1 or aht93=1) then htnrx93=1;  else htnrx93=0;
								run;


				%nur97(keep= id hbp97 chol97 db97 	mi97 ang97 str97
								pdb97 sbdb97 dbfh97 
								mmi97 mmid97 fmi97 fmid97 sbmi97 sbmid97 mifh97 mothmi97 fathmi97 sibmi97 
								icda97 thiaz97 aht97 hbpmed97  );
							    /*can97=0; if brcn97=1 or ocan97=1 or mel97=1 then can97=1;*/
							   if pdb97=1 or sbdb97=1 then dbfh97=1;
							   if mmi97=1 and mmid97 in (1,2) then mothmi97=1;
							   if fmi97=1 and fmid97 in (1,2) then fathmi97=1;
							   if sbmi97=1 and sbmid97 in (1,2) then sibmi97=1;
							   mifh97=0;  if mothmi97=1 or fathmi97=1 or sibmi97=1 then mifh97=1;
								if (thiaz97=1 or aht97=1) then hbpmed97=1;  else hbpmed97=0;
								run;


				%nur01(keep= id hbp01 chol01 db01 mi01 ang01 str01 alone01 marry01
								fdb01 mdb01 sdb01 dbfh01 
								mmi01 mmid01 fmi01 fmid01 smi01 smid01 mifh01  				
								thiaz01 lasix01 ccblo01 betab01 ace01 bprx01 stat01 oclrx01 , noformat=T);
								/*can01=0; if brcn01=1 or ocan01=1 or mel01=1 then can01=1;*/
								if fdb01=1 or mdb01=1 or sdb01=1 then dbfh01=1; else dbfh01=0;
								if (mmi01=1 and 0<mmid01<=2) or (fmi01=1 and 0<fmid01<=2) or (smi01=1 and 0<smid01<=2) then mifh01=1; else mifh01=0;run;


				data familyhis_nhs2;
								    merge  nur89 nur91 nur93 nur97 nur01 ;
								    by id;
									/*baseline HBP and cholesterolmia*/
									if htnrx93=1 or hbp91=1	then basehighbp=1; 	else basehighbp=0;			
									if  			chol91=1 then basehightc=1;	else basehightc=0; /*no info of choles drug before 1999*/

									/*** family history of MI ***/
								 	if mifh89=1 or mifh93=1 or mifh97=1 or mifh01=1 then mifh=1; else mifh=0; 
								 				/*** note: family history of MI before 60 years, ref: Fung T AJCN 2009paper***/
									/*** family history of diabetes ***/
									if dbfh89=1 or dbfh97=1 or dbfh01=1 then dbfh=1; else dbfh=0; 

  									keep id basehighbp basehightc cafh dbfh mifh ;run;
									proc sort data=familyhis_nhs2 nodupkey; by id; run;

			data famhis; set familyhis_nhs1	  familyhis_nhs2 ; by id; run;		
			PROC DATASETS;	delete 
									n767880 nur82 nur84 nur86 nur88  nur92 nur96 nur08
									nur89 nur91 nur93 nur97 nur01 ;	RUN;


/*blood*/
		data blood1;set blood.wlvs_blood1;id = nurseid*1; proc sort data=blood1;by id;run;
		data blood2;set blood.wlvs_blood2;id = nurseid*1; proc sort data=blood2;by id;run;

		data blood;
		    merge blood1(in=a) blood2(in=b);
		    by id;
		    if b; /*second blood*/

		    if smoke_bqu1 =2 or smoke_bqu2 =2 then catsmkf=1;  else catsmkf=0;/*smoke# $label 1.no; 2.yes; 3.pt*/
			drop nurseid; run; 

		proc sort data=blood nodupkey  dupout = dups;  by id; run;
		proc freq data=blood;tables catsmkf;run;

/*physical activity during LVS*/
		data paq1;set paq.wlvs_paq_one_mets; id = nurseid*1; bmi_paq1=bmi1;

						actHRs_paq1=sum(walkh1, jogh1, runh1, bikeh1, swimh1, tennish1, squrach1, aerobh1, lowinth1, modoutdrh1, hvyoutdrh1, 
        								armwth1, legwth1, stairsh1, stdwkh1, stdhmh1); run;
		proc stdize data=paq1 out=paq1 reponly method=mean; var actHRs_paq1; run;/*fill in missing by mean value*/
		proc stdize data=paq1 out=paq1 reponly method=mean; var bmi_paq1; run;/*fill in missing by mean value*/
		proc sort data=paq1;by id;run;



		data paq2;set paq.wlvs_paq_two_mets; id = nurseid*1;
		    			actHRs_paq2=sum(walkh2, jogh2, runh2, bikeh2, swimh2, tennish2, squrach2, aerobh2, lowinth2, modoutdrh2, hvyoutdrh2, 
        								armwth2, legwth2, stairsh2, stdwkh2, stdhmh2);run;
		proc stdize data=paq2 out=paq2 reponly method=mean; var actHRs_paq2; run;/*fill in missing by mean value*/
		proc sort data=paq2;by id;run;


		data paq;
		    merge paq1(in=a) paq2(in=b);
		    by id;
		    if a=b;
		    actHRs_paq = mean(actHRs_paq1, actHRs_paq2); 
			drop nurseid; run; 

		proc sort data=paq nodupkey  dupout = dups;  by id; run;



/*Neighborhood SES*/
	   	%nses7616 ;	
		data nses_nhs1; set nses7616 end=_end_;  nsesz=nses_10; keep id  nsesz ; run;
		
		%nses8917 ;
		data nses_nhs2; set nses8917 end=_end_; nsesz=nses_11; keep id  nsesz ; run;

		proc stdize data=nses_nhs1 out=nses_nhs1 reponly method=mean; var nsesz; run;/*fill in missing nses_2010 by mean value*/
		proc stdize data=nses_nhs2 out=nses_nhs2 reponly method=mean; var nsesz; run;/*fill in missing nses_1989 by mean value*/

		data nses; set nses_nhs1 nses_nhs2; run;
		proc means data=nses; var nsesz; run;


/*merge data*/

data val0;
	    merge ffq_all(in=a) dr_all(in=b) age(in=c);
	    if a=b=c;
	    by id;
		
	    keep id agecon agemon birthyear 
					   calor_fs_ffq calor_fs_ffq2 phdi_ffq  phdi_ffq2
	                   calor_fs_drs  phdi_week mlvit; 
		
		proc sort data=val0 nodupkey  dupout = dups;  by id; run;




data valid;
	    merge val0(in=a) der7620  der8919 
						nur10 nur12 meds8016 /*supp8016 supp8915*/
						nur09 nur11 meds8917 
						n10_nts n11_nts 
						famhis blood paq nses end=_end_;
	    by id;
	    if first.id and a; run;

		proc freq data=valid;tables catsmkf catsmkf*cohort;run;



data valid; set valid end =_end_; 
	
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
	            if      0<   bmibase <23 then bmib=1;
	         else if 23=< bmibase <25 then bmib=2;
	         else if 25=< bmibase <30 then bmib=3;
	         else if 30=< bmibase <35 then bmib=4;
	         else if 35=< bmibase     then bmib=5;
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

	/*Hormone use*/
 			%indic3(vbl=phmsstatus, prefix=phmsstatus, reflev=1, missing=., usemiss=0, min=2, max=4,
                     label1='pre mnp',
                     label2='never/unknown pmhuser, post mnp',
                     label3='curr pmh user and post mnp',
                     label4='past pmhuser and post mnp');


	/*Physical activity at LVS*/
		    if 0<=actHRs_paq<3 then actc=1;
		    else if actHRs_paq>=3 and actHRs_paq<9 then actc=2;
		    else if actHRs_paq>=9 and actHRs_paq<18 then actc=3;
		    else if actHRs_paq>=18 and actHRs_paq<27 then actc=4;
		    else if actHRs_paq>=27 then actc=5;
		    else actc=3;

			%indic3(vbl=actc, prefix=actc, min=2, max=5, reflev=1, missing=., usemiss=0);

			
		    if  actc in (1,2) 	then actc4cat =1;
		    else if actc =3 	then actc4cat=2;
		    else if actc =4 	then actc4cat=3;
		    else if actc =5		then actc4cat=4;
		    
			%indic3(vbl=actc4cat, prefix=actc4cat, min=2, max=4, reflev=1, missing=., usemiss=0);

			if actHRs_paq>=7.5 	 then active=1; 	else active=0;

	/*Alcohol in 2010*/	 
                                                  alc6cat=1;
            if alco=0.0                     then alc6cat=1;
            else if alco>0.0  and alco<5.0   then alc6cat=2;
            else if alco>=5.0 and alco<10.0  then alc6cat=3;
            else if alco>=10.0 and alco<15.0 then alc6cat=4;
            else if alco>=15.0 and alco<30.0 then alc6cat=5;
            else if alco>=30.0                   then alc6cat=6;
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
		    
			/*categorical smoking*/
             	if 		smk5cat=1 			then smk3status=1;         /***Never smker***/
            	else if smk5cat=2 			then smk3status=2;         /***past smker***/
            	else if smk5cat in (3,4,5) then smk3status=3;         /**current smker**/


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
	mvit=mlvit;

run;


proc rank data=valid  out=valid group=5; /*dataset quintile = dataset read in + XXq newly created variables */
						var 	nsesz 	;
						ranks 	nseszq ;run;
data valid; set valid end =_end_; 
						%indic3(vbl=nseszq, prefix=nseszq, min=1, max=4, reflev=0, missing=., usemiss=0); run;

		
 
data valid;
		   	set valid;
		    keep id agecon agemon birthyear cohort
							/*ffq*/		calor_fs_ffq calor_fs_ffq2 calor_ffq phdi_ffq  phdi_ffq2
			               /*7ddr*/		calor_fs_drs  calor_drs phdi_week
 
						   /*fixed*/ 	bmib &bmib_ bmib3cat &bmib3cat_ bmib25 bmib30
										white basehighbp basehightc  dbfh mifh cafh 

					/*covar in 2010-2011*/ 	marry lalone nsesz &nseszq_ 
										smk3status &smk3status_  smkever catsmkf 
										alc6cat &alc6cat_ alc3cat &alc3cat_
										phmsstatus &phmsstatus_ 
										actc &actc_ active actc4cat &actc4cat_
										highbp hightc 
										mlvit mvit aspirin
										bmic &bmic_  ; run;


libname out "&codedir/dat";
data out.valid_wlvs; set valid; run; 

proc means data=valid N Nmiss mean std min median max; var birthyear agemon agecon;run;    
proc freq data=valid; by cohort; tables smkever phmsstatus actc4cat; run;

