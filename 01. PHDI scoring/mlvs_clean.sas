

/*****************************************************************************************************************************************
Project:            Validity and reproducibility of Planetary Health Diet Index derived from FFQ
Study Population: 	WLVS for women and MLVS for men
Outcome:            NA
Exposure:           Planetary Health Diet Index (PHDI)

Exclusion criteria:  
					daily energy intakes <600 or >3 500 kcal for women and <800 or > 4200 for men

Programmer:         Linh Bui
Analyses:           ICC, Spearman, generalized linear regression







/*************************************************************************/
/******************* READ DATA********************************************/
/*************************************************************************/
/*Demographics*/
				data demographics; 
					set demo.mlvs_demographic;
					if csaid in (9,10,11) then groupid=1; else groupid=groupid;	
					if cohort='HPFS' then cohortv2=1; else cohortv2=0;run;

					proc freq;	tables cohort cohortv2;run;
					proc sort data=demographics out=demographics nodupkey dupout=dupIDs01; by id; run;

/*Neighborhood SES*/
			   	%include "&codedir/hpfs_nses.sas";
				data nses;
				   set nses_hp; keep id nses_10 nses_12; run;

/****weight, bmi, height information from PAQ*****/

				data paq1; 
					set act.mlvs_paq_one_mets;
					keep id bmi_paq1 wt_paq1 height_paq1;run;
					proc sort data=paq1 out=paq1 nodupkey dupout=dupIDs02; by id; run;

				data paq2; 
					set act.mlvs_paq_two_mets;
					keep id wt_paq2; run;
					proc sort data=paq2 out=paq2 nodupkey dupout=dupIDs03;by id; run;
				
				/*Weight: &mlvs_data/data_for_analysis/body_rpr_weight/contents/ for codebook and first obs*/
				data wtrpr1; 
					set weight.mlvs_wtrpr1;
					keep id weight_wtrpr1; run; /*lb*/
					proc sort data=wtrpr1 out=wtrpr1 nodupkey dupout=dupIDs04;by id; run;

				data wtrpr2; 
					set weight.mlvs_wtrpr2;
					keep id weight_wtrpr2;run; /*lb*/
					proc sort data=wtrpr2 out=wtrpr2 nodupkey dupout=dupIDs04a; by id; run;




/****Enrollment****/
				/*Consent codebook: &mlvs_data/data_for_analysis/participation_enrolment/contents/ */
				data consent;
					set enroll.mlvs_consent_withdrawal;
					keep id consented consent_date withdrew; run;
					proc sort data=consent out=consent nodupkey dupout=dupIDs06;  by id; run;
					proc freq; tables consented withdrew; run;

				data dob;
					set enroll.mlvs_dob;
					keep id dateofbirth; run;
					proc sort data=dob out=dob nodupkey dupout=dupIDs07;by id; run;

				data birth;
					merge consent(in=b) dob; 
					by id; if b; run; 

				data birth;
					set birth;
					age1=(consent_date-dateofbirth)/365; run;
					proc sort data=birth out=birth nodupkey dupout=dupIDs08;by id; run;




/****Characteristics at blood collection time measured by blood questionnaires****/
				data factors_blood1;
					set bloodq.mlvs_blood1;
					keep id wtchng_bqu1 weight_bqu1 smoke_bqu1 exercise_bqu1 mon_bqu1 day_bqu1 year_bqu1 lasteat_bqu1; run;

					proc sort data=factors_blood1 out=factors_blood1 nodupkey dupout=dupIDs09;by id; run;
					proc means data=factors_blood1 N mean std min max ; var weight_bqu1; run; /*check #obs */

				data factors_blood2;
					set bloodq.mlvs_blood2;
					keep id  wtchng_bqu2 weight_bqu2 smoke_bqu2 exercise_bqu2 mon_bqu2 day_bqu2 year_bqu2 lasteat_bqu2;run;
				
					proc sort data=factors_blood2 out=factors_blood2 nodupkey dupout=dupIDs10;by id; run;
					proc means data=factors_blood2 N mean std min max ; var weight_bqu2; run; /*check #obs */



/****Merge data****/

				data all; 
					merge demographics(in=a)  nses paq1 paq2 wtrpr1 wtrpr2 birth factors_blood1 factors_blood2 ; 
					by id; if a; run;
					proc sort data=all out=all nodupkey dupout=dupID11;by id; run;


				data all; 
					set all;
				        height1	= height_paq1;
				        bmi1	= bmi_paq1;
				        weight1	= wt_paq1;
				        weight2	= weight_wtrpr1;
				        weight3	= weight_wtrpr2;
				        weight4	= wt_paq2;

						if weight1=. 					then weight1=mean(weight_bqu1,weight2);
						if weight2=. 					then weight2=weight1;
						if weight3=. and weight_bqu1=. 	then weight3=weight2;
						if weight4=. and weight_bqu2=. 	then weight4=weight3;

						if weight_bqu1=. then weight_bqu1=mean(weight1, weight2);
						if weight_bqu2=. then weight_bqu2=mean(weight3, weight4);

						bmi_bqu1= (weight_bqu1*703)/(height1*height1);
						bmi_bqu2= (weight_bqu2*703)/(height1*height1);
					        
				        bmi1n= (weight1*703)/(height1*height1); /*0.453592/(0.0254^2)=703*/
						bmi2 = (weight2*703)/(height1*height1);
						bmi3 = (weight3*703)/(height1*height1);
						bmi4 = (weight4*703)/(height1*height1);
				        if bmi1=. then bmi1=bmi1n;

						height1meter=height1*0.0254;/*turn inch to meter*/
						weight1kg=weight1*0.453592;/*turn lb to kg*/
						weight2kg=weight2*0.453592;
						weight3kg=weight3*0.453592;
						weight4kg=weight4*0.453592;

						if race='Not African American' then white=1;else white=0;
					       
				       if smoke_bqu1=2 		then smoke1=1;		else smoke1=0;
				       if smoke_bqu2=2 		then smoke2=1;		else smoke2=0;
				       if exercise_bqu1=2 	then exercise1=1;	else exercise1=0;
				       if exercise_bqu2=2 	then exercise2=1;	else exercise2=0;
				       if lasteat_bqu1 ge 8 then fasting1=1;	else fasting1=0;
				       if lasteat_bqu2 ge 8 then fasting2=1;	else fasting2=0;

				run;



/*******Blood Biomarkers************/
				data plasma1; 
					set blood.mlvs_plasma1; drop cohort; run;
					proc freq; tables phase;run;
					proc sort data=plasma1 out=plasma1 nodupkey dupout=dups; by id; run;


				data plasma2; 
					set blood.mlvs_plasma2; drop cohort; run;
					proc freq; tables phase;run;
					proc sort data=plasma2 out=plasma2 nodupkey dupout=dups; by id; run;

	
				data plasman; 
					merge plasma1(in=a) plasma2(in=b) all(in=c); 
					if a & b & c; 
					by id; run;

					proc sort data=plasman out=plasman nodupkey dupout=dupIDs18; by id;run;



/********* Read diet patterns******/
				%include "&codedir/mlvs_phdi_ffq1.sas";
				%include "&codedir/mlvs_phdi_ffq2.sas";
				proc means data=phdi_ffq1 N mean std min max ; var phdi_ffq1; run; /*N=712*/
				proc means data=phdi_ffq2 N mean std min max ; var phdi_ffq2; run; /*N=652*/

				libname pattern "&dietpattern_dir/ahei/Nov/male/";

				data ahei_ffq1; set pattern.ahei_ffq1; proc sort data=ahei_ffq1 nodupkey  dupout = dups; by id;run;
				data ahei_ffq2; set pattern.ahei_ffq2; proc sort data=ahei_ffq2 nodupkey  dupout = dups; by id;run;
				data dash_ffq1; set pattern.dash_ffq1; proc sort data=dash_ffq1 nodupkey  dupout = dups; by id;run;
				data dash_ffq2; set pattern.dash_ffq2; proc sort data=dash_ffq2 nodupkey  dupout = dups; by id;run;
				data amed_ffq1; set pattern.amedffq1; proc sort data=amed_ffq1 nodupkey  dupout = dups; by id;run;
				data amed_ffq2; set pattern.amedffq2; proc sort data=amed_ffq2 nodupkey  dupout = dups; by id;run;
				data pdi_ffq1; 	set pattern.pdi_ffq1; 	proc sort data=pdi_ffq1 nodupkey  dupout = dups; by id;run;
				data pdi_ffq2; 	set pattern.pdi_ffq2; 	proc sort data=pdi_ffq2 nodupkey  dupout = dups; by id;run;



				data dietpattern;
				merge phdi_ffq1 phdi_ffq2 (in=a) ahei_ffq1 ahei_ffq2 dash_ffq1 dash_ffq2 amed_ffq1 amed_ffq2 pdi_ffq1 pdi_ffq2; 
				by id; if a; run;


				data dietpattern;
				set dietpattern (rename= (
				
								emedffq2=amed_ffq2
								emedffq1=amed_ffq1

								emedffq2_noal=amed_noal_ffq2
								emedffq1_noal=amed_noal_ffq1

								tplantffq1=tplant_ffq1

								hplantffq1=hplant_ffq1
								uplantffq1=uplant_ffq1
								animalffq1=animal_ffq1

								tplantffq2=tplant_ffq2

								hplantffq2=hplant_ffq2
								uplantffq2=uplant_ffq2
								animalffq2=animal_ffq2



								pdiffq1=pdi_ffq1
								hpdiffq1=hpdi_ffq1
								updiffq1=updi_ffq1

								pdiffq2=pdi_ffq2
								hpdiffq2=hpdi_ffq2
								updiffq2=updi_ffq2


								dashffq2o=dasho_ffq2
								dashqffq2=dash_ffq2

								dashffq1o=dasho_ffq1
								dashqffq1=dash_ffq1

								ahei2010_ffq1=ahei_ffq1
								ahei2010_ffq2=ahei_ffq2
								ahei2010_noETOHffq1=ahei_noal_ffq1
								ahei2010_noETOHffq2=ahei_noal_ffq2 )); run;

				proc sort data=dietpattern out=dietpattern nodupkey dupout=dups; by id; run;

/***FFQ questionnarie***/

				data ffq2_raw; 
					set finalffq.mlvsffq2_raw;run;
					proc sort data=ffq2_raw  out=ffq2_raw nodupkey dupout=dups; by id; run;



				data ffq2_nuts; /*Nutrients*/
					set finalffq.mlvsffq2_excl_nts; 
						xkal2=0;
				     	if calor_fs_ffq2<800 or calor_fs_ffq2>4200 then xkal2=1; /*checked, xcal2 all =0*/
						if xkal2=1 then delete; run; /*delete to make sure*/
						/*proc freq data=ffq2_nuts; tables xkal2; run; */

					/*_excl_(_noexcl(participants with total daily energy intake <600 kcal or >3500 kcal for women or with 
                                       more than 70 blank items were excluded)
					_fo extension indicates nutrient intake variables computed without supplement data (i.e. computed only from food intake).
					_fs extension indicates nutrient intake variables computed with    supplement data (i.e. computed from both supplement and food intake) 
					See more at: &mlvs_data/Final_data/FFQ/Read_me/ */


					%macro supp(a); /*calculate amount from supplement*/

						data ffq2_nuts;
						set ffq2_nuts;

							if &a._fs_ffq2=0 then &a._fs_ffq2=0.0001; 

							&a._supp=&a._fs_ffq2 - &a._fo_ffq2; /*= total amount - amount in food*/
							&a._supp_p=(&a._fs_ffq2-&a._fo_ffq2)/&a._fs_ffq2; /*percent over total amount*/

							if &a._supp_p>0.05 then &a._supp_use=1;
							else &a._supp_use=0; run;

						proc freq; tables &a._supp_use; run; 

					%mend;

					%supp(bcar); 	/*beta-carotene (provitamin a carotenoid) - mcg, from both food and supp. */
					%supp(lcn307);	/*long chain n-3 fatty acids*/
					%supp(rae); 	/*retinol+b carotene/2+a carotene/24+b cryptoxanthin/24*/
					%supp(e02mg);	/*vitamin e (total alpha-tocopherol) */
					%supp (dfe); 	/*Dietary Folate Equivalents*/
					%supp(acar);	/*alpha-carotene (provitamin a carotenoid)*/
					%supp(bcryp);	/*beta-cryptoxanthin (provitamin a carotenoid)*/
					%supp(lyco);	/*lycopene*/
					%supp(lut);		/*lutein + zeaxanthin*/
					%supp(fol98);	/*total folate*/

				data ffq2_nuts;
				set ffq2_nuts;
					folate_supp	= fol98_supp;
					
					/*Percent of energy from Macronutrients */

					pro	= 4*prot_fs_ffq2/calor_fs_ffq2*100;
					fat	= 9*tfat_fs_ffq2/calor_fs_ffq2*100;
					carb= 4*carbo_fs_ffq2/calor_fs_ffq2*100;

					/*Percent of specific type of fat from total fat */

					MUFA_ffq2	= mft07_fs_ffq2		*100/tfat_fs_ffq2; 
					PUFA_ffq2	= poly_fs_ffq2		*100/tfat_fs_ffq2;
					ALA_ffq2	= pfa183n3c07_fs_ffq2*100/tfat_fs_ffq2;


					LCFA_fo_ffq2	= lcn307_fo_ffq2	*100/tfat_fs_ffq2;
					LCFA_fs_ffq2	= lcn307_fs_ffq2	*100/tfat_fs_ffq2;
					Linoleic_ffq2	= pf182n6c07_fs_ffq2*100/tfat_fs_ffq2;

					trans_ffq2		= trn07_fs_ffq2		*100/tfat_fs_ffq2;
					sat_ffq2		= sft07_fs_ffq2		*100/tfat_fs_ffq2; run;
					proc sort data=ffq2_nuts  out=ffq2_nuts  nodupkey dupout=dups; by id; run;


				data ffq1_nuts;
				set ffq.mlvsffq1_excl_nts;
					pro_ffq1 = 4*prot_fs_ffq1/calor_fs_ffq1*100;
					fat_ffq1 = 9*tfat_fs_ffq1/calor_fs_ffq1*100;
					carb_ffq1= 4*carbo_fs_ffq1/calor_fs_ffq1*100;

					MUFA_ffq1	=mft07_fs_ffq1*100/tfat_fs_ffq1;
					PUFA_ffq1	=poly_fs_ffq1*100/tfat_fs_ffq1;
					ALA_ffq1	=pfa183n3c07_fs_ffq1*100/tfat_fs_ffq1;

					LCFA_fo_ffq1	= lcn307_fo_ffq1*100/tfat_fs_ffq1;
					LCFA_fs_ffq1	= lcn307_fs_ffq1*100/tfat_fs_ffq1;
					Linoleic_ffq1	= pf182n6c07_fs_ffq1*100/tfat_fs_ffq1;
					trans_ffq1		= trn07_fs_ffq1*100/tfat_fs_ffq1;
					sat_ffq1		= sft07_fs_ffq1*100/tfat_fs_ffq1; run;

					proc sort data=ffq1_nuts  out=ffq1_nuts  nodupkey dupout=dups; by id; run;




/*** Fatty acid***/
				data fatty;
				infile "&hpfs_blood/endpoints/mlvs/LABCODES/lab60070/ALIASID_results/lab60070.aliasid.results" lrecl=569 recfm=d;

				input
				@1		id		    6.
				@7		cd		$   2.
				@11		phase		    1.
				@30		sa		    11.
				@42		sb		    11.
				@54		s1		    11.
				@66		sc		    11.
				@78		s2		    11.
				@90		t1		    11.
				@102		m1		    11.
				@114		s3		    11.
				@126		m2		    11.
				@138		s4		    11.
				@150		t2		    11.
				@162		m3		    11.
				@174		s5		    11.
				@186		u3		    11.
				@198		s6		    11.
				@210		t3		    11.
				@222		t4		    11.
				@234		c2		    11.
				@246		t5		    11.
				@258		m6		    11.
				@270		m7		    11.
				@282		u12		    11.
				@294		s7		    11.
				@306		t6		    11.
				@318		t7		    11.
				@330		t8		    11.
				@342		p1		    11.
				@354		s8		    11.
				@366		p2		    11.
				@378		t10		    11.
				@390		m10		    11.
				@402		p3		    11.
				@414		p4a		    11.
				@426		p5		    11.
				@438		s10		    11.
				@450		p6		    11.
				@462		p8		    11.
				@474		s11		    11.
				@486		p9		    11.
				@498		p10		    11.
				@510		s12		    11.
				@522		m12		    11.
				@534		p12		    11.
				@546		p13		    11.
				@558		p14		    11.
				;

				label
						id		= 'HPFS ID'
						cd		= 'HPFS Check Digit'
						phase		= 'Phase number'
						sa		= 'Sa'
						sb		= 'Sb'
						s1		= 'S1'
						sc		= 'Sc'
						s2		= 'S2'
						t1		= 'T1'
						m1		= 'M1'
						s3		= 'S3'
						m2		= 'M2'
						s4		= 'S4'
						t2		= 'T2'
						m3		= 'M3'
						s5		= 'S5'
						u3		= 'U3'
						s6		= 'S6'
						t3		= 'T3'
						t4		= 'T4'
						c2		= 'C2'
						t5		= 'T5'
						m6		= 'M6'
						m7		= 'M7'
						u12		= 'U12'
						s7		= 'S7'
						t6		= 'T6'
						t7		= 'T7'
						t8		= 'T8'
						p1		= 'P1'
						s8		= 'S8'
						p2		= 'P2'
						t10		= 'T10'
						m10		= 'M10'
						p3		= 'P3'
						p4a		= 'P4a'
						p5		= 'P5'
						s10		= 'S10'
						p6		= 'P6'
						p8		= 'P8'
						s11		= 'S11'
						p9		= 'P9'
						p10		= 'P10'
						s12		= 'S12'
						m12		= 'M12'
						p12		= 'P12'
						p13		= 'P13'
						p14		= 'P14'
				;

				aliasid=cat(id,cd); /*concatenate into a 8-character string*/
				proc sort data=fatty out=fatty  nodupkey dupout=dups; by id; run;

				data fatty; set  fatty; drop id; run;
				data fatty; set  fatty; id= aliasid*1+0; run;

	


/*** Merge all data****/
		data analysis1; 
		    merge  plasman		  dietpattern(in=a) ffq1_nuts ffq2_nuts(in=b) ffq2_raw; 
		    by id; if  a & b; run; 
			proc sort data=analysis1 nodupkey  dupout = dups;  by id; run;



		data analysis3; /*both blood results and diet*/
		    merge  plasman(in=a)  dietpattern(in=b)  ffq1_nuts ffq2_nuts(in=c) ffq2_raw  ; 
		    by id;  if  a  & b & c; run; 
			

		data temp; set analysis3; drop id; run;
		data temp; set temp; id=aliasid8digits; proc sort; by id; run;

		data analysis3;
		merge temp(in=a) fatty ;
		by id; if a ;
		proc sort data=analysis3 nodupkey  dupout = dups;  by id; run;




/*****Adjust for energy and take residuals***/


%macro adjust (dat,a);

		data &dat.;
				set &dat.;

				&a._ffq=mean(&a._ffq1, &a._ffq2);

				if &a._ffq  =0 then log&a._ffq =  log(0.0001); else log&a._ffq=log(&a._ffq);
				if &a._ffq1 =0 then log&a._ffq1=  log(0.0001); else log&a._ffq1=log(&a._ffq1);
				if &a._ffq2 =0 then log&a._ffq2=  log(0.0001); else log&a._ffq2=log(&a._ffq2);

				proc sort data=&dat. nodupkey   dupout = dups;  by id; run;

		data ffq1;
				set &dat.;
				where logcalor_ffq1 ne . and &a._ffq1 ne .;
				proc sort data=ffq1 nodupkey dupout = dups;  by id; run;



		/****energy adjustment using residual method***/
		%caladj(data=&dat., logscale=T, outdat=&dat., var=log&a._ffq2, adjvar=&a._ffq2_ad, cal=logcalor_ffq2, basecal=2500);
		%caladj(data=ffq1 , logscale=T, outdat=ffq1,  var=log&a._ffq1, adjvar=&a._ffq1_ad, cal=logcalor_ffq1, basecal=2500);


		data &dat.;
				merge &dat.  ffq1 ;
				by id;
				&a._ffq_ad=mean(&a._ffq1_ad, &a._ffq2_ad); run;


		/*create quartile*/

		proc rank data=&dat. out=&dat. group=4;
				var  	&a._ffq2 		&a._ffq1   		&a._ffq2_ad  		&a._ffq1_ad   		&a._ffq 		&a._ffq_ad	;
				ranks  	&a._ffq2_quar 	&a._ffq1_quar  	&a._ffq2_quar_ad 	&a._ffq1_quar_ad   	&a._ffq_quar 	&a._ffq_quar_ad; run;


		/***get residuals***/
		proc reg data=&dat.; model &a._ffq1_ad= age1 height1  weight1 /*at enrollment*/  bmi1 smoke1; output out=&dat. RESIDUAL=q1epp&a.;run;
		proc reg data=&dat.; model &a._ffq2_ad= age1 height1  weight4 /*end of study*/   bmi1 smoke2; output out=&dat. RESIDUAL=q2epp&a.;run;
		

		/***not energy adjusted outcome***/
		proc reg data=&dat.; model &a._ffq1= age1  weight1 		bmi1 smoke1  ; 							output out=&dat. RESIDUAL=q1pp&a.;run;
		proc reg data=&dat.; model &a._ffq2= age1  weight4 		bmi1 smoke2 ; 							output out=&dat. RESIDUAL=q2pp&a.;run;
		

		/****probit rank  scale residual***/
		proc rank 	data=&dat.  out=&dat. nplus1; /*NPLUS1. computes fractional ranks by dividing each rank by the denominator n+1, where n is the number of observations that have nonmissing values of the ranking variable*/
					var 	q1pp&a. 	q2pp&a. 	q2epp&a. 	q1epp&a.  ;
					ranks 	rq1pp&a. 	rq2pp&a.  	rq2epp&a. 	rq1epp&a.; run;

		data &dat.; set &dat.;
					prq1pp&a.=probit( rq1pp&a.);
					prq2pp&a.=probit( rq2pp&a.);
					prqpp&a. =mean(prq1pp&a.,prq2pp&a.);


					prq1epp&a.=probit( rq1epp&a.);
					prq2epp&a.=probit( rq2epp&a.);
					prqepp&a. =mean(prq1epp&a.,prq2epp&a.); run;

%mend;


		data analysis1; set analysis1

					(rename= (
					calor_fs_ffq1=calor_ffq1
					calor_fs_ffq2=calor_ffq2
					 )) ;

					logcalor_ffq1=log(calor_ffq1);
					logcalor_ffq2=log(calor_ffq2); run;

		%adjust(analysis1,MUFA);
		%adjust(analysis1,PUFA);
		%adjust(analysis1,ALA);
		%adjust(analysis1,LCFA_fo);
		%adjust(analysis1,LCFA_fs);
		%adjust(analysis1,Linoleic);
		%adjust(analysis1,trans);
		%adjust(analysis1,sat);

/*score*/						
		%adjust(analysis1,phdi);
		%adjust(analysis1,phd_whgrnI);
		%adjust(analysis1,phd_stchI);
		%adjust(analysis1,phd_vegI);
		%adjust(analysis1,phd_frtI);
		%adjust(analysis1,phd_daiI);
		%adjust(analysis1,phd_rmtI);
		%adjust(analysis1,phd_pltI);
		%adjust(analysis1,phd_eggI);
		%adjust(analysis1,phd_fshI);
		%adjust(analysis1,phd_nutI);
		%adjust(analysis1,phd_lgmI);
		%adjust(analysis1,phd_soyI);
		%adjust(analysis1,phd_unsatI);
		%adjust(analysis1,phd_satI);
		%adjust(analysis1,phd_addsuI);
		
/*gram*/
		%adjust(analysis1,phd_whgrn);
		%adjust(analysis1,phd_stch);
		%adjust(analysis1,phd_veg);
		%adjust(analysis1,phd_frt);
		%adjust(analysis1,phd_dai);
		%adjust(analysis1,phd_rmt);
		%adjust(analysis1,phd_plt);
		%adjust(analysis1,phd_egg);
		%adjust(analysis1,phd_fsh);
		%adjust(analysis1,phd_nut);
		%adjust(analysis1,phd_lgm);
		%adjust(analysis1,phd_soy);
		%adjust(analysis1,phd_unsat);
		%adjust(analysis1,phd_sat);
		%adjust(analysis1,phd_addsu);


		%adjust(analysis1,amed);
		%adjust(analysis1,amed_noal);
		%adjust(analysis1,pdi);
		%adjust(analysis1,hpdi);
		%adjust(analysis1,updi);
		%adjust(analysis1,dasho);
		%adjust(analysis1,dash);
		%adjust(analysis1,ahei_noal);
		%adjust(analysis1,ahei);


		%adjust(analysis1,tplant);
		%adjust(analysis1,hplant);
		%adjust(analysis1,uplant);
		%adjust(analysis1,animal);



		data analysis3; set analysis3 /*all blood results, ffq, nutrients, biomarkers*/

				(rename=
				(
				calor_fs_ffq1=calor_ffq1
				calor_fs_ffq2=calor_ffq2));

				logcalor_ffq1=log(calor_ffq1);
				logcalor_ffq2=log(calor_ffq2); run;

		%adjust(analysis3,MUFA);
		%adjust(analysis3,PUFA);
		%adjust(analysis3,ALA);
		%adjust(analysis3,LCFA_fo);
		%adjust(analysis3,LCFA_fs);
		%adjust(analysis3,Linoleic);
		%adjust(analysis3,trans);
		%adjust(analysis3,sat);

/*score*/						
		%adjust(analysis3,phdi);
		%adjust(analysis3,phd_whgrnI);
		%adjust(analysis3,phd_stchI);
		%adjust(analysis3,phd_vegI);
		%adjust(analysis3,phd_frtI);
		%adjust(analysis3,phd_daiI);
		%adjust(analysis3,phd_rmtI);
		%adjust(analysis3,phd_pltI);
		%adjust(analysis3,phd_eggI);
		%adjust(analysis3,phd_fshI);
		%adjust(analysis3,phd_nutI);
		%adjust(analysis3,phd_lgmI);
		%adjust(analysis3,phd_soyI);
		%adjust(analysis3,phd_unsatI);
		%adjust(analysis3,phd_satI);
		%adjust(analysis3,phd_addsuI);
		
/*gram*/
		%adjust(analysis3,phd_whgrn);
		%adjust(analysis3,phd_stch);
		%adjust(analysis3,phd_veg);
		%adjust(analysis3,phd_frt);
		%adjust(analysis3,phd_dai);
		%adjust(analysis3,phd_rmt);
		%adjust(analysis3,phd_plt);
		%adjust(analysis3,phd_egg);
		%adjust(analysis3,phd_fsh);
		%adjust(analysis3,phd_nut);
		%adjust(analysis3,phd_lgm);
		%adjust(analysis3,phd_soy);
		%adjust(analysis3,phd_unsat);
		%adjust(analysis3,phd_sat);
		%adjust(analysis3,phd_addsu);

		%adjust(analysis3,amed);
		%adjust(analysis3,amed_noal);
		%adjust(analysis3,pdi);
		%adjust(analysis3,hpdi);
		%adjust(analysis3,updi);
		%adjust(analysis3,dasho);
		%adjust(analysis3,dash);
		%adjust(analysis3,ahei_noal);
		%adjust(analysis3,ahei);


		%adjust(analysis3,tplant);
		%adjust(analysis3,hplant);
		%adjust(analysis3,uplant);
		%adjust(analysis3,animal);




/*****concentration biomarker data*******/


data analysis3; set analysis3;

		 tfat=sum( Sa,	 Sb,	 S1,	 Sc,	 S2,	 S3,	 S4,	 S5,	 S6,	 S7,	 S8,	 S10,	 S11,	 S12,	 M1,	 M2,	 M3,	
					 M6,	 M7,	 M10,	 M12,	 P3,	 P10,	 P13,	 P14,	 P1,	 P2,	 P5,	 P6,	 P8,	 P9,	 P12,	 T1,	 T2,	 T3,
					 T4, T5, T6, T7, T8, T10, c2, 	 U3,	 U12);
		 sft07=sum( Sa,	 Sb,	 S1,	 Sc,	 S2,	 S3,	 S4,	 S5,	 S6,	 S7,	 S8,	 S10,	 S11,	 S12);
		 ply07=sum( P3,	 P10,	 P13,	 P14,	 P1,	 P2,	 P5,	 P6,	 P8,	 P9,	 P12);
		 mft07=sum( M1,	 M2,	 M3,	 M6,	 M7,	 M10,	 M12);
		 omega07=sum( P10, P14);
		 lcn307=sum( P10,	 P13,	 P14);
		 pfn307=sum( P3,	 P10,	 P13,	 P14);
		 pfn607=sum( P1,	 P2,	 P5,	 P6,	 P8,	 P9,	 P12);
		 trn07=sum( T1,	 T2, T3, T4, T5, T6, T7, T8, T10, c2);
		 pf18307=sum( P3, P2);
		 mf16107=sum( M3, T2);
		 mf20107=sum( M10, T10);
		 folate1=folate_plasma1;
		 folate2=folate_plasma2; 

			if folate1=0 then logfolate1= log(0.0001);else logfolate1    =	log(folate1);

			if folate2=0 then logfolate2= log(0.0001);else logfolate2    =	log(folate2);
		btfolate=mean(folate1,folate2);
		btlfolate=mean(logfolate1, logfolate2);

run;



		 
/***biomarker***/
%macro bio_b1(dat,bio, supp); /*first blood, b1*/

			data &dat.; set &dat. (rename= (&bio.=b1&bio.));

						if b1&bio.=0 then b1l&bio.=log (0.0001);else b1l&bio.=	log(b1&bio.); run;


			/****probit rank  scale of raw biomarkers***/
			proc rank data=&dat. out=&dat. nplus1;
						var  	b1&bio. ;
						ranks 	b1r&bio.; run;

			data &dat.; set &dat.;
			 			b1prl&bio.=probit(b1r&bio.);
			 
			/*get residuals of log of biomarkers*/
			proc reg data=&dat.; model b1l&bio.=  age1 height1 bmi1   weight_bqu1  smoke1 fasting1 /*&supp.*/ ; 
								output out=&dat. RESIDUAL=b1ep&bio.;run;/*get residuals of adjusted log-biomarker*/
			 

			/****rank  scale of residual of log of biomarkers***/
			proc rank data=&dat. out=&dat. nplus1;
						var 	b1ep&bio. ;
						ranks 	b1rep&bio.; run;

			/*** probit of the rank***/
			data &dat.; set &dat.;
						b1prep&bio.=probit(b1rep&bio.); run;

%mend;

%bio_b1(analysis3,folate1);


%macro bio_b2(dat,bio); /*2nd blood, b2*/

			data &dat.; set &dat. (rename= (&bio.=b2&bio.));

						if b2&bio.=0 then b2l&bio.= log (0.0001);
									 else b2l&bio.=	log (b2&bio.); run;


			/****probit rank  scale of raw biomarkers***/
			proc rank data=&dat. out=&dat. nplus1;
						var  	b2&bio. ;
						ranks 	b2r&bio.; run; /*get rank of biomarker*/

			data &dat.; set &dat.;
			 			b2prl&bio.=probit(b2r&bio.); /*get probit of the rank variable*/
			 
			/*get residuals of log of biomarkers*/
			proc reg data=&dat.; model b2l&bio.=  age1 height1 bmi1 weight_bqu2   smoke2 fasting2 /*&supp.*/ ; 
								output out=&dat. RESIDUAL=b2ep&bio.;run; /*get residuals of adjusted log-biomarker*/


			/****probit rank  scale of residual of log of biomarkers***/
			proc rank data=&dat. out=&dat. nplus1;
						var 	b2ep&bio. 	;
						ranks 	b2rep&bio. 	; run; /*get rank of residual above*/

			data &dat.; set &dat.;
						b2prep&bio.		=probit(b2rep&bio.);  run;/*get probit of the rank of residual above*/

%mend;

			%bio_b2(analysis3,sft07);
			%bio_b2(analysis3,mft07);
			%bio_b2(analysis3,P3);

			%bio_b2(analysis3,P1);
			%bio_b2(analysis3,ply07);
			%bio_b2(analysis3,trn07);

			%bio_b2(analysis3,lcn307);
			%bio_b2(analysis3,folate2);


proc means data=analysis3 n nmiss mean min max; run; 
