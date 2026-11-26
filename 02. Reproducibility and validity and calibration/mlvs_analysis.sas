

/*****************************************************************************************************************************************
Project:            Validity and reproducibility of Planetary Health Diet Index derived from FFQ
Study Population: 	WLVS for women and MLVS for men
Outcome:            NA
Exposure:           Planetary Health Diet Index (PHDI)

Exclusion criteria:  
					daily energy intakes <600 or >3 500 kcal for women and <800 or > 4200 for men

Programmer:         Linh Bui
Analyses:           ICC, Spearman, generalized linear regression



/******* General options needed  *************************************/      
/***************************************************************************/

*options mprint mlogic;


/*read foods and nutrients, diet patterns from 7DDR cleaned to ffq*/
	%include "&codedir/mlvs_phdi_7ddr.sas"; 

	data week1; set ddr_week1; proc sort; by id;run;
	data week2; set ddr_week2; proc sort; by id;run;
	data week14; set ddr_week14; proc sort; by id;run;   

/*read mean calories per week from 7DDR*/
	libname dr "&mlvs_data/data_for_analysis/diet_7ddr/sas_data/";
	libname ffq "&mlvs_data/data_for_analysis/diet_ffq/sas_data";

	data energy_w1; set dr.dr_nts_wk1_mean; keep calor_fo_dr_w1avg id;run; proc sort nodupkey; by id; run;
	data energy_w2; set dr.dr_nts_wk2_mean; keep calor_fo_dr_w2avg id;run; proc sort nodupkey; by id; run;


/*read calories from FFq2*/

	data ffq2_noexcl_nuts; /*Nutrients*/
					set ffq.mlvsffq2_noexcl_nts; 
						xkal2=0;  if calor_fs_ffq2<800 or calor_fs_ffq2>4200 then xkal2=1; 
						blank2=0; if nblank_fs_ffq2 >70 then blank2=1;
						exclu2=0; if xkal2=1 or blank2=1 then exclu2=1; run; 
						proc freq data=ffq2_noexcl_nuts; title "Check FFq2 extreme energy and blank "; tables xkal2 blank2 exclu2; run;
						title; /*clear title*/
				
	data ffq2nts; set ffq.mlvsffq2_excl_nts 
			 (keep=id calor_fs_ffq2) ; run; proc sort; by id;run;
			 		/*_excl_(_noexcl(participants with total daily energy intake <600 kcal or >3500 kcal for women (800, 4200 for men) or with 
                                       more than 70 blank items were excluded)
					_fo extension indicates nutrient intake variables computed without supplement data (i.e. computed only from food intake).
					_fs extension indicates nutrient intake variables computed with    supplement data (i.e. computed from both supplement and food intake) 
					See more at: &mlvs_data/Final_data/FFQ/Read_me/ */



/*read diet patterns and merge from cleaned sas files*/
	%include "&codedir/mlvs_phdi_ffq1.sas";
	%include "&codedir/mlvs_phdi_ffq2.sas";
	

	libname pattern "&dietpattern_dir/ahei/Nov/male/";

	data ahei_ffq1; set pattern.ahei_ffq1; proc sort data=ahei_ffq1 nodupkey  dupout = dups; by id;run;
	data ahei_ffq2; set pattern.ahei_ffq2; proc sort data=ahei_ffq2 nodupkey  dupout = dups; by id;run;
	data dash_ffq1; set pattern.dash_ffq1; proc sort data=dash_ffq1 nodupkey  dupout = dups; by id;run;
	data dash_ffq2; set pattern.dash_ffq2; proc sort data=dash_ffq2 nodupkey  dupout = dups; by id;run;
	data amed_ffq1; set pattern.amedffq1;  proc sort data=amed_ffq1 nodupkey  dupout = dups; by id;run;
	data amed_ffq2; set pattern.amedffq2;  proc sort data=amed_ffq2 nodupkey  dupout = dups; by id;run;
	data pdi_ffq1; 	set pattern.pdi_ffq1; 	proc sort data=pdi_ffq1 nodupkey  dupout = dups; by id;run;
	data pdi_ffq2; 	set pattern.pdi_ffq2; 	proc sort data=pdi_ffq2 nodupkey  dupout = dups; by id;run;


	data ffq1; merge ahei_ffq1(in=a) dash_ffq1(in=b)  amed_ffq1(in=c) pdi_ffq1(in=d) phdi_ffq1 (in=e);by id;if /*a & b & c & d &*/ e ;
	data ffq2; merge ahei_ffq2(in=a) dash_ffq2(in=b)  amed_ffq2(in=c) pdi_ffq2(in=d) phdi_ffq2 (in=e);by id;if /*a & b & c & d &*/ e ; run;


/*merge all food and nutrients*/
	data merge1st; merge 	ffq2(in=a) ffq1 
				 		week1(in=b) week2(in=c) week14  
						energy_w1 energy_w2 ;
						by id;
						if a and (b or c); run; /*1st inclusion criteria: must have ffq2 for phdi and at least one week of 7DDR*/
						proc means data=merge1st N mean std min max; title "FFQ2 + (WK1 or WK2) criteria"; var phdi_ffq2; run; /*check #obs after the 1st inclusion criteria*/


	data mlvs; merge merge1st(in=a) ffq2nts	(in=b); /*2nd inclusion criteria: plausible energy range*/
						by id; if a and b; run;
						proc means data=mlvs N mean std min max; title "Extreme energy intake and blank criteria"; var phdi_ffq2; run; /*check #obs after the 2nd inclusion criteria*/
						title; /*clear title*/

	data mlvs; set mlvs (rename= (

								emedffq2=amed_ffq2
								emedffq1=amed_ffq1

								emedffq2_noal=amed_noal_ffq2
								emedffq1_noal=amed_noal_ffq1

								
								dashffq2o=dasho_ffq2
								dashqffq2=dash_ffq2

								dashffq1o=dasho_ffq1
								dashqffq1=dash_ffq1


								pdiffq1=pdi_ffq1
								hpdiffq1=hpdi_ffq1
								updiffq1=updi_ffq1

								pdiffq2=pdi_ffq2
								hpdiffq2=hpdi_ffq2
								updiffq2=updi_ffq2

								tplantffq1=tplant_ffq1

								hplantffq1=hplant_ffq1
								uplantffq1=uplant_ffq1
								animalffq1=animal_ffq1

								tplantffq2=tplant_ffq2

								hplantffq2=hplant_ffq2
								uplantffq2=uplant_ffq2
								animalffq2=animal_ffq2


								ahei2010_ffq1=ahei_ffq1
								ahei2010_ffq2=ahei_ffq2
								ahei2010_noETOHffq1=ahei_noal_ffq1
								ahei2010_noETOHffq2=ahei_noal_ffq2 

								ahei2010_vegIffq1 = tvegI_ffq1
								ahei2010_frtIffq1 = frtI_ffq1
								ahei2010_ssbIffq1 = ssbI_ffq1
								ahei2010_etohIffq1 =nETOHI_ffq1
								ahei2010_nutIffq1 = nutI_ffq1
								ahei2010_rmtIffq1 =meataI_ffq1
								ahei2010_omegaIffq1 = omegI_ffq1
								ahei2010_polyIffq1 = ppolyI_ffq1
								ahei2010_ptranIffq1 = tranI_ffq1
								ahei2010_whgrnIffq1 = wgI_ffq1
								ahei2010_naIffq1= naqr_ffq1
								calor_fs_ffq1=calor_ffq1

								ahei2010_vegIffq2= tvegI_ffq2
								ahei2010_frtIffq2= frtI_ffq2
								ahei2010_ssbIffq2= ssbI_ffq2
								ahei2010_etohIffq2=nETOHI_ffq2
								ahei2010_nutIffq2= nutI_ffq2
								ahei2010_rmtIffq2=meataI_ffq2
								ahei2010_omegaIffq2= omegI_ffq2
								ahei2010_polyIffq2= ppolyI_ffq2
								ahei2010_ptranIffq2= tranI_ffq2
								ahei2010_whgrnIffq2= wgI_ffq2
								ahei2010_naIffq2= naqr_ffq2
								calor_fs_ffq2=calor_ffq2

								/****components in serving ***/
								 sodium7ddrn_week2=sodium_week2
								 wholegrn7ddrg_week2= wholegrn_week2
								 epadha7ddrmg_week2= epadha_week2
								 alc7ddrs_week2= alc_week2
								 transpct_week2= transpct_week2
								 pufapct_week2= pufapct_week2
								 fruit7ddrs_week2= fruit_week2
								 ssbfrt7ddrs_week2= ssbfrt_week2
								 nutleg7ddrs_week2= nutleg_week2
								 redproc7ddrs_week2= redproc_week2
								 vegt7ddrs_week2= vegt_week2
								 calor7ddrn_week2=calor_week2


								 calor7ddrn_week1=calor_week1
								 calor7ddrn_week14=calor_week14
								 
								 
								  sodium7ddrn_week1=sodium_week1
								 wholegrn7ddrg_week1= wholegrn_week1
								 epadha7ddrmg_week1=  epadha_week1
								 alc7ddrs_week1= alc_week1
								 transpct_week1= transpct_week1
								 pufapct_week1= pufapct_week1
								 fruit7ddrs_week1= fruit_week1
								 ssbfrt7ddrs_week1= ssbfrt_week1
								 nutleg7ddrs_week1= nutleg_week1
								 redproc7ddrs_week1= redproc_week1
								 vegt7ddrs_week1= vegt_week1

								 ahei2010_etohffq1= alc_ffq1
								 ahei2010_ptranffq1= transpct_ffq1
								 ahei2010_polyffq1=  pufapct_ffq1
								 ahei2010_omegaffq1=  epadha_ffq1
								 ahei2010_rmtffq1=  redproc_ffq1
								 ahei2010_nutffq1=  nutleg_ffq1
								 ahei2010_ssbffq1=  ssbfrt_ffq1
								ahei2010_frtffq1=  fruit_ffq1
								ahei2010_vegffq1=  vegt_ffq1
								 ahei2010_whgrnffq1=  wholegrn_ffq1
								 sodium_fs_ffq1= sodium_ffq1

								 ahei2010_etohffq2= alc_ffq2
								 ahei2010_ptranffq2= transpct_ffq2
								 ahei2010_polyffq2=  pufapct_ffq2
								 ahei2010_omegaffq2=  epadha_ffq2
								 ahei2010_rmtffq2=  redproc_ffq2
								 ahei2010_nutffq2=  nutleg_ffq2
								 ahei2010_ssbffq2=  ssbfrt_ffq2
								ahei2010_frtffq2=  fruit_ffq2
								ahei2010_vegffq2=  vegt_ffq2
								 ahei2010_whgrnffq2=  wholegrn_ffq2
								 sodium_fs_ffq2= sodium_ffq2

								))
								;

								logcalor_week1=log(calor_week1);
								logcalor_week2=log(calor_week2);
	
								logcalor_week14=log(calor_week14);
								logcalor_ffq1=log(calor_ffq1);
								logcalor_ffq2=log(calor_ffq2);
								calor_ffq	= mean (calor_ffq1,calor_ffq2);
								calor_week	= calor_week14;   /* was: calor_week	= mean (calor_week1,calor_week2); */

								proc sort;by id;run;



ods exclude all;
proc datasets memtype=data;
   			modify MLVS;
     		attrib _ALL_ label=''; run; /*remove label*/
ods exclude none; 

options nomlogic;
options nomprint;

%macro analysis (dat, a);
		data &dat.; set &dat.;

			&a._week 	= &a._week14;

		/* complete-case version: same quantity, restricted to people with both
		   weeks present (the original _week_re used (w1+w2)/2 for this).      */
			if nmiss(&a._week1, &a._week2) = 0 then &a._week_re = &a._week14;
			else &a._week_re = .;

			&a._ffq		= mean(&a._ffq1, &a._ffq2);

		/*prepare data if have 0 values*/
			if &a._ffq  = 0 then log&a._ffq	=  log(0.0001); else  log&a._ffq	=log(&a._ffq);
			if &a._ffq1 = 0 then log&a._ffq1=  log(0.0001); else  log&a._ffq1	=log(&a._ffq1);
			if &a._ffq2 = 0 then log&a._ffq2=  log(0.0001); else  log&a._ffq2	=log(&a._ffq2);

			if &a._week = 0 then log&a._week = log(0.0001); else  log&a._week	=log(&a._week);
			if &a._week14=0 then log&a._week14=log(0.0001); else  log&a._week14	=log(&a._week14);
			if &a._week1= 0 then log&a._week1= log(0.0001); else  log&a._week1	=log(&a._week1);
			if &a._week2= 0 then log&a._week2= log(0.0001); else  log&a._week2	=log(&a._week2);
		/*subset data for energy adjustment*/	

		data ffq1; set &dat.; where log&a._ffq1 ne . 	and &a._ffq1 ne .; 	proc sort; by id;
		data week1;set &dat.; where logcalor_week1 ne . and &a._week1 ne .; proc sort; by id;
		data week2;set &dat.; where logcalor_week2 ne . and &a._week2 ne .; proc sort; by id;
		data week14;set &dat.;where logcalor_week14 ne . and &a._week14 ne .; proc sort; by id;


		/****energy adjustment***/
		%caladj(data=&dat., logscale=T, outdat=&dat., var=log&a._ffq2,  adjvar=&a._ffq2_ad, cal=logcalor_ffq2,  basecal=2500);
		%caladj(data=ffq1,  logscale=T, outdat=ffq1,  var=log&a._ffq1,  adjvar=&a._ffq1_ad, cal=logcalor_ffq1,  basecal=2500);
		%caladj(data=week1, logscale=T, outdat=week1, var=log&a._week1, adjvar=&a._week1_ad,cal=logcalor_week1, basecal=2500);
		%caladj(data=week2, logscale=T, outdat=week2, var=log&a._week2, adjvar=&a._week2_ad,cal=logcalor_week2, basecal=2500);
		%caladj(data=week14,logscale=T, outdat=week14,var=log&a._week14,adjvar=&a._week14_ad,cal=logcalor_week14,basecal=2500);


		data &dat.; merge &dat. ffq1 week1 week2 week14 ; by id;

					&a._week_ad = &a._week14_ad;
					&a._ffq_ad  = mean(&a._ffq1_ad,  &a._ffq2_ad);

		ods exclude all;
					proc datasets memtype=data;
			   			modify &dat.;
			     		attrib &a._ffq1_ad  &a._ffq2_ad &a._week1_ad &a._week2_ad &a._week14_ad label=''; run; /*remove label*/
		ods exclude none; 


		/*create probit variables from rank variables*/
		proc rank data=&dat. out=&dat. nplus1;
					var  &a._ffq2 		&a._ffq1 	 &a._week1 		&a._week2 		&a._week   
						 &a._ffq2_ad  	&a._ffq1_ad  &a._week1_ad 	&a._week2_ad 	&a._week_ad 
						 &a._ffq 		&a._ffq_ad ;

					ranks &a._ffq2_rank 	&a._ffq1_rank 		&a._week1_rank 		&a._week2_rank 		&a._week_rank 
						 &a._ffq2_rank_ad 	&a._ffq1_rank_ad  	&a._week1_rank_ad 	&a._week2_rank_ad 	&a._week_rank_ad 
						 &a._ffq_rank 		&a._ffq_rank_ad;  run;

		
		data &dat.;	set &dat.;
				/*FFQ*/
				&a._ffq_rank_pr		=probit(&a._ffq_rank); 
				&a._ffq_rank_ad_pr	=probit(&a._ffq_rank_ad); 

				&a._ffq1_rank_pr	=probit(&a._ffq1_rank);
				&a._ffq2_rank_pr	=probit(&a._ffq2_rank);
				&a._ffq1_rank_ad_pr	=probit(&a._ffq1_rank_ad);
				&a._ffq2_rank_ad_pr	=probit(&a._ffq2_rank_ad);
				
				/*7DDR*/
				&a._week_rank_pr	=probit (&a._week_rank);
				&a._week_rank_ad_pr =probit (&a._week_rank_ad);

				&a._week1_rank_pr	=probit(&a._week1_rank); 				 
				&a._week2_rank_pr	=probit(&a._week2_rank);
				&a._week1_rank_ad_pr=probit(&a._week1_rank_ad); 				 
				&a._week2_rank_ad_pr=probit(&a._week2_rank_ad); run;

		/*Description of means*/
				
				%macro print_mean(tool);
						/*unadjusted for energy*/


						proc means data=&dat. n mean std min p5 p10 p25 median p75 p90 p95 max maxdec=2 STACKODS; 
											 var &a._&tool. ; ods output summary=mean_&tool.&a.; run;	
						data mean_&tool.&a.; length variable $30; /*must put this length statement at the very first position after the data step*/
											 set mean_&tool.&a.(keep=Variable N Mean StdDev min p5 p10 p25 median p75 p90 p95 max ); run;	
						data mean_&tool.;  set mean_&tool. 	mean_&tool.&a.; run;

						/*adjusted for energy*/
						proc means data=&dat. n mean std min p5 p10 p25 median p75 p90 p95 max maxdec=2 STACKODS; 
											var &a._&tool._ad ; ods output summary=mean_&tool.&a._ad; run;	

						data mean_&tool.&a._ad; length variable $30; 	
												set mean_&tool.&a._ad (keep=Variable N Mean StdDev min p5 p10 p25 median p75 p90 p95 max ); run;	
						data mean_&tool._ad;  set mean_&tool._ad 	mean_&tool.&a._ad; run;

				%mend;

				ods exclude all;/* suppress display to open ODS destinations */
				%print_mean (ffq1);
				%print_mean (ffq2);
				%print_mean (ffq);
				%print_mean (week1);
				%print_mean (week2);
				%print_mean (week);
				%print_mean (week14);
					
				ods exclude none;  /* restore normal display of tables */



		/*Reliability- Correlation of FFQ1&2 and 7DDR week1&2*/

			%macro reliability(tool1,tool2);
			   data pea pea_ad spear spear_ad; stop; run; /*create empty datasets*/
				/*unadjusted for energy*/
				
				ods output PearsonCorr=pea;
				ods output SpearmanCorr=spear;
				proc corr data=&dat.(where=(&a._&tool1. ^=. and &a._&tool2. ^=.)) pearson spearman; var &a._&tool1. 	&a._&tool2.; run;

				data pea; length variable $30; set pea (where=(variable="&a._&tool1.")); 
							  rename 	&a._&tool2. 	= coefficient 
										p&a._&tool2. 	= pvalue;
							  drop 		&a._&tool1. 	p&a._&tool1.; run;

				data spear; length variable $30; set spear (where=(variable="&a._&tool1.")); 
							  rename 	&a._&tool2. 	= coefficient 
										p&a._&tool2.	= pvalue;
							  drop 		&a._&tool1. 	p&a._&tool1.; run;

				data pearson_reli;  set pearson_reli 	pea; run;
				data spearman_reli; set spearman_reli 	spear; run;
		

			/*adjusted for energy*/	
				ods output PearsonCorr=pea_ad;
				ods output SpearmanCorr=spear_ad;
				proc corr data=&dat.(where=(&a._&tool1. ^=. and &a._&tool2. ^=.))	pearson spearman; var &a._&tool1._ad 	&a._&tool2._ad;  	 run;

				data pea_ad; length variable $30 ; set pea_ad (where=(variable="&a._&tool1._ad")); 
							  rename 	&a._&tool2._ad = coefficient 
										p&a._&tool2._ad= pvalue;
							  drop 		&a._&tool1._ad p&a._&tool1._ad; run;

				data spear_ad; length variable $30; set spear_ad (where=(variable="&a._&tool1._ad")); 
							  rename 	&a._&tool2._ad = coefficient 
										p&a._&tool2._ad= pvalue;
							  drop 		&a._&tool1._ad p&a._&tool1._ad; run;

				data pearson_reli_ad; 	set pearson_reli_ad 	pea_ad; run;
				data spearman_reli_ad;  set spearman_reli_ad 	spear_ad; run;
			%mend;

				%reliability(ffq1,ffq2);
				%reliability(week1,week2);

		/*Validity - Correlation of FFQ2/FFQ1 with mean of 2 7DDR*/
			%macro validity(ffq);

			   data pea pea_ad spear spear_ad; stop; run; /*create empty datasets*/
			/*unadjusted for energy*/
				

				ods output PearsonCorr=pea;
				ods output SpearmanCorr=spear;
				proc corr data=&dat.	pearson spearman; var &a._&ffq.		&a._week;  	 run;

				data pea; length variable $30; set pea (where=(variable="&a._&ffq.")); 
							  rename 	&a._week 	= coefficient 
										p&a._week	= pvalue;
							  drop 		&a._&ffq. 	p&a._&ffq.; run;

				data spear; length variable $30; set spear (where=(variable="&a._&ffq.")); 
							  rename 	&a._week 	= coefficient 
										p&a._week	= pvalue;
							  drop 		&a._&ffq. 	p&a._&ffq.; run;

				data pearson_&ffq._valid;  set pearson_&ffq._valid 		pea; 	run;
				data spearman_&ffq._valid; set spearman_&ffq._valid 	spear; 	run;


			/*adjusted for energy*/	
				ods output PearsonCorr=pea_ad;
				ods output SpearmanCorr=spear_ad;
				proc corr data=&dat.	pearson spearman; var &a._&ffq._ad 	&a._week_ad;  	 run;

				data pea_ad; length variable $30 ; set pea_ad (where=(variable="&a._&ffq._ad")); 
							  rename 	&a._week_ad = coefficient 
										p&a._week_ad= pvalue;
							  drop 		&a._&ffq._ad p&a._&ffq._ad; run;

				data spear_ad; length variable $30; set spear_ad (where=(variable="&a._&ffq._ad")); 
							  rename 	&a._week_ad = coefficient 
										p&a._week_ad= pvalue;
							  drop 		&a._&ffq._ad p&a._&ffq._ad; run;

				data pearson_&ffq._valid_ad; 	set pearson_&ffq._valid_ad 	pea_ad; run;
				data spearman_&ffq._valid_ad;  set spearman_&ffq._valid_ad 	spear_ad; run;
			
			%mend;
			%validity(ffq1);
			%validity(ffq2);
			

		/***ICC and deattenuation - unadjusted for energy****/
				/*********************************************************************
				  PAIRWISE macro:
				  Ref: &rosner_macros/ROSNER/DISTRIBUTE/INTERCLASS_CORR/
				  This macro computes the interclass correlation estimators using the pairwise estimator.
				 
				  The arguments to the macro are: 

				    dataset :  name of a SAS data set which must contain:
				               (1): the variable named in the "singlvar" argument
				               (2): the variables named in "multvars" argument

				    singlvar:  Name of the variable which is observed exactly once for each individual.
				    multvars:  List of names of the variables containing the repeated measurements (names must be separated only by blanks) */

				data &dat._icc_ffq; set &dat.; where &a._ffq1 ne . and &a._ffq2 ne .; run;

				data &dat._icc_week_ffq2; set &dat.;where &a._week1 ne . and &a._week2 ne . and &a._ffq2 ne .; run;

				data &dat._icc_week_ffq1; set &dat.;where &a._week1 ne . and &a._week2 ne . and &a._ffq1 ne .; run;

			%macro rankpr(b,c);
				

			/***ICC and deattenuation for RAW variables***/
				/***ICC for FFQ****/
				%pairwise_ffq(dataset=&dat._icc_ffq, singlvar=&a._week_&b., multvars= &a._ffq1_&b. &a._ffq2_&b., out=icc_ffq_&b.);

				/*ICC for 7DDR (FFQ2 vs W1 and W2)*/ 
				%pairwise_week(dataset=&dat._icc_week_ffq2, singlvar=&a._ffq2_&b., multvars= &a._week1_&b. &a._week2_&b., out=icc_7ddr_ffq2_&b.);		
				
				/*ICC for 7DDR (FFQ1 vs W1 and W2)*/ 
				%pairwise_week(dataset=&dat._icc_week_ffq1, singlvar=&a._ffq1_&b., multvars= &a._week1_&b. &a._week2_&b., out=icc_7ddr_ffq1_&b.);		
				
			/***ICC and deattenuation for energy adjusted variables***/
				/***ICC for FFQ****/
				%pairwise_ffq(dataset=&dat._icc_ffq, singlvar=&a._week_&c., multvars= &a._ffq1_&c. &a._ffq2_&c.,out=icc_ffq_&c.);

				/*ICC for 7DDR (FFQ2 vs W1 and W2)*/
				%pairwise_week(dataset=&dat._icc_week_ffq2, singlvar=&a._ffq2_&c., multvars= &a._week1_&c. &a._week2_&c.,out=icc_7ddr_ffq2_&c.);

				/*ICC for 7DDR (FFQ1 vs W1 and W2)*/
				%pairwise_week(dataset=&dat._icc_week_ffq1, singlvar=&a._ffq1_&c., multvars= &a._week1_&c. &a._week2_&c.,out=icc_7ddr_ffq1_&c.);
				
			%mend;

			%rankpr(rank, 	  rank_ad);
			%rankpr(rank_pr, rank_ad_pr);
			

		/******Regression for Calibration *****/
			data &dat.;	set &dat.;

			/*proc glm ;	model &a._week    	= &a._ffq2 / CLPARM;
			proc glm;	model &a._week_ad	= &a._ffq2_ad/ CLPARM; run;*/
			
			%macro regcal(ffq);
			data x1 x2; stop; run;
						
			ODS OUTPUT ParameterEstimates= x1;
			proc reg data=&dat. ; model &a._week = &a._&ffq. / clb; run;
			
					data x1; length energy $10 variable $25; 
							 set x1; where index(variable,"&a._&ffq."); 
									energy="unadj";
 									coef=put(Estimate,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')'; run;run;

			ODS OUTPUT ParameterEstimates= x2;
			proc reg data=&dat. ;model &a._week_ad	= &a._&ffq._ad / clb; run;
			
					data x2; length energy $10 variable $25;
							 set x2 ;where index(variable,"&a._&ffq._ad");  
									 energy="adj";
 									 coef=put(Estimate,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')'; run;
			
			data regress_&ffq.; 	 set regress_&ffq. 		x1; run;
			data regress_&ffq._ad; 	 set regress_&ffq._ad 	x2; run;

			%mend;

			%regcal(ffq1);
			%regcal(ffq2);


%mend analysis;

/*start empty datasets to store values*/
data 	mean_ffq1 		mean_ffq2 			mean_ffq		mean_week1 		mean_week2 		mean_week 		mean_week_re 
	    mean_ffq1_ad 	mean_ffq2_ad 		mean_ffq_ad		mean_week1_ad 	mean_week2_ad 	mean_week_ad 	/*mean_week_re_ad*/ 
		mean_week14		mean_week14_ad

		pearson_reli 	pearson_reli_ad 	spearman_reli 	spearman_reli_ad

		pearson_ffq1_valid 	pearson_ffq1_valid_ad 	spearman_ffq1_valid 	spearman_ffq1_valid_ad 	
		pearson_ffq2_valid 	pearson_ffq2_valid_ad 	spearman_ffq2_valid 	spearman_ffq2_valid_ad 

		icc_ffq_rank	icc_7ddr_ffq2_rank		icc_7ddr_ffq1_rank
		icc_ffq_rank_pr	icc_7ddr_ffq2_rank_pr  	icc_7ddr_ffq1_rank_pr

		icc_ffq_rank_ad		icc_7ddr_ffq2_rank_ad		icc_7ddr_ffq1_rank_ad		
		icc_ffq_rank_ad_pr	icc_7ddr_ffq2_rank_ad_pr 	icc_7ddr_ffq1_rank_ad_pr							

		regress_ffq1 		regress_ffq1_ad 
		regress_ffq2 		regress_ffq2_ad; stop; run;

/*PHDI and component scores and grams*/

		/*score*/
		%analysis (mlvs,phdi);
		%analysis (mlvs,phd_whgrnI);
		%analysis (mlvs,phd_stchI);
		%analysis (mlvs,phd_vegI);
		%analysis (mlvs,phd_frtI);
		%analysis (mlvs,phd_daiI);
		%analysis (mlvs,phd_rmtI);
		%analysis (mlvs,phd_pltI);
		%analysis (mlvs,phd_eggI);
		%analysis (mlvs,phd_fshI);
		%analysis (mlvs,phd_nutI);
		%analysis (mlvs,phd_lgmI);
		%analysis (mlvs,phd_soyI);
		%analysis (mlvs,phd_unsatI);
		%analysis (mlvs,phd_satI);
		%analysis (mlvs,phd_addsuI);
		
		/*gram*/
		%analysis (mlvs,phd_whgrn);
		%analysis (mlvs,phd_stch);
		%analysis (mlvs,phd_veg);
		%analysis (mlvs,phd_frt);
		%analysis (mlvs,phd_dai);
		%analysis (mlvs,phd_rmt);
		%analysis (mlvs,phd_plt);
		%analysis (mlvs,phd_egg);
		%analysis (mlvs,phd_fsh);
		%analysis (mlvs,phd_nut);
		%analysis (mlvs,phd_lgm);
		%analysis (mlvs,phd_soy);
		%analysis (mlvs,phd_unsat);
		%analysis (mlvs,phd_sat);
		%analysis (mlvs,phd_addsu);


/*Other diet patterns*/
		%analysis (mlvs,ahei);
		%analysis (mlvs,ahei_noal);
		%analysis (mlvs,wgI);
		%analysis (mlvs,tvegI);
		%analysis (mlvs,frtI);
		%analysis (mlvs,nutI);
		%analysis (mlvs,meataI);
		%analysis (mlvs,omegI);
		%analysis (mlvs,ppolyI);
		%analysis (mlvs,tranI);
		%analysis (mlvs,naqr);
		%analysis (mlvs,ssbI);
		%analysis (mlvs,nETOHI);


		%analysis (mlvs,tplant);
		%analysis (mlvs,hplant);
		%analysis (mlvs,uplant);
		%analysis (mlvs,animal);
		%analysis (mlvs,pdi);
		%analysis (mlvs,hpdi);
		%analysis (mlvs,updi);
		%analysis (mlvs,dash);
		%analysis (mlvs,dasho);
		%analysis (mlvs,amed);
		%analysis (mlvs,amed_noal);




/*Table of mean*/
		%macro mean_export(dat,tool);
				/*Unadjusted*/
				proc export data=mean_&tool.	 	outfile= "&dat._mean.xlsx"	dbms=xlsx replace; sheet="mean_&tool."	; run;
				/*Adjusted*/
				proc export data=mean_&tool._ad		outfile= "&dat._mean.xlsx"	dbms=xlsx replace; sheet="mean_&tool._ad"	; run;
		%mend;

		%mean_export (mlvs, ffq1);
		%mean_export (mlvs, ffq2);
		%mean_export (mlvs, ffq);
		%mean_export (mlvs, week1);
		%mean_export (mlvs, week2);
		%mean_export (mlvs, week);
		%mean_export (mlvs, week14);


/*Table validity*/
		/* Internal validity - Correlation matrix tables*/	
		%macro corr(dat,tool);
				data corr_p corr_s corr_gram_p corr_gram_s corr_p_dp corr_s_dp; stop; run;

				/*PHDI and its component score (unadjusted for energy) and total energy intake*/
				ods output PearsonCorr=corr_p;
				ods output SpearmanCorr=corr_s;
						proc corr data=&dat.  		pearson spearman; 
								  var phdi_&tool.  phd_whgrnI_&tool. 	phd_stchI_&tool. 	phd_vegI_&tool.  	phd_frtI_&tool. phd_daiI_&tool. 
												   phd_rmtI_&tool. 		phd_pltI_&tool. 	phd_eggI_&tool. 	phd_fshI_&tool. phd_nutI_&tool.
												   phd_lgmI_&tool. 		phd_soyI_&tool. 	phd_unsatI_&tool. 	phd_satI_&tool. phd_addsuI_&tool.
												   calor_&tool.; run;
						
				/*PHDI and its component GRAM (unadjusted for energy) and total energy intake*/
				ods output PearsonCorr=corr_gram_p;
				ods output SpearmanCorr=corr_gram_s;
						proc corr data=&dat.  		pearson spearman; 
								  var phdi_&tool.  phd_whgrn_&tool. 	phd_stch_&tool. phd_veg_&tool.  	phd_frt_&tool. phd_dai_&tool. 
												   phd_rmt_&tool. 		phd_plt_&tool. 	phd_egg_&tool. 		phd_fsh_&tool. phd_nut_&tool.
												   phd_lgm_&tool. 		phd_soy_&tool. 	phd_unsat_&tool. 	phd_sat_&tool. phd_addsu_&tool.
												   calor_&tool.; run;


				/*all other diet scores*/
				ods output PearsonCorr=corr_p_dp;
				ods output SpearmanCorr=corr_s_dp;
						proc corr data=&dat.     	pearson spearman; 
									var phdi_&tool. ahei_&tool. amed_&tool. dash_&tool.  pdi_&tool. hpdi_&tool. updi_&tool.; run;
				
				/*Export results to xlsx*/

				proc export data=corr_p 		outfile="&dat._corr.xlsx"	dbms=xlsx 	replace; sheet="pearson_&tool."; 		run;
				proc export data=corr_s 		outfile="&dat._corr.xlsx"	dbms=xlsx 	replace; sheet="spearman_&tool."; 		run;
				proc export data=corr_gram_p 	outfile="&dat._corr.xlsx"	dbms=xlsx 	replace; sheet="pearson_gram&tool."; 		run;
				proc export data=corr_gram_s 	outfile="&dat._corr.xlsx"	dbms=xlsx 	replace; sheet="spearman_gram&tool."; 		run;

				proc export data=corr_p_dp 		outfile="&dat._corr.xlsx"	dbms=xlsx 	replace; sheet="pearson_dp_&tool."; 	run;
				proc export data=corr_s_dp 		outfile="&dat._corr.xlsx"	dbms=xlsx 	replace; sheet="spearman_dp_&tool."; 	run;

		%mend;

		%corr (mlvs, ffq1);
		%corr (mlvs, ffq2);
		%corr (mlvs, ffq);
		%corr (mlvs, week1);
		%corr (mlvs, week2);
		%corr (mlvs, week);
		%corr (mlvs, week14);

		
		/*Export validity (FFq2/FFq1 vs mean 7DDR) results to xlsx*/

		%macro main_export(dat,subdat);
				proc export data=&subdat.	 	outfile= "&dat._main.xlsx"	dbms=xlsx replace; sheet="&subdat."	; run;
		%mend;


		/*Table of Rank ICC for reproducibility result*/

		%main_export (mlvs, icc_ffq_rank);
		%main_export (mlvs, icc_7ddr_ffq2_rank);
		%main_export (mlvs, icc_7ddr_ffq1_rank);

		%main_export (mlvs, icc_ffq_rank_ad);
		%main_export (mlvs, icc_7ddr_ffq2_rank_ad);
		%main_export (mlvs, icc_7ddr_ffq1_rank_ad);	

		%main_export (mlvs, pearson_reli);
		%main_export (mlvs, pearson_reli_ad);
		%main_export (mlvs, spearman_reli);
		%main_export (mlvs, spearman_reli_ad);

		%main_export (mlvs, pearson_ffq1_valid);
		%main_export (mlvs, pearson_ffq1_valid_ad);
		%main_export (mlvs, spearman_ffq1_valid);
		%main_export (mlvs, spearman_ffq1_valid_ad);


		%main_export (mlvs, regress_ffq1);
		%main_export (mlvs, regress_ffq1_ad);

		%main_export (mlvs, pearson_ffq2_valid);
		%main_export (mlvs, pearson_ffq2_valid_ad);
		%main_export (mlvs, spearman_ffq2_valid);
		%main_export (mlvs, spearman_ffq2_valid_ad);


		%main_export (mlvs, regress_ffq2);
		%main_export (mlvs, regress_ffq2_ad);




