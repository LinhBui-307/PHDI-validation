
/*****************************************************************************************************************************************
Project:            Validity and reproducibility of Planetary Health Diet Index derived from FFQ
Study Population: 	WLVS for women and MLVS for men
Outcome:            NA
Exposure:           Planetary Health Diet Index (PHDI)

Exclusion criteria:  
					daily energy intakes <600 or >3 500 kcal for women and <800 or > 4200 for men

Programmer:         Linh Bui (adapt from YiYang Yue)
Analyses:           ICC, Spearman, generalized linear regression



/******* General options needed  *************************************/      
/***************************************************************************/



proc format;
value racef
			  1='White'
			  2='Black'
			  3='American Indian'
			  4='Asian'
			  5='Other/Unknown'
			  6='Multi-racial'	;
value ethnicityf
				 1='hispanic'
				 2='non-hispanic'	;

value gen_completion 
			  0 = 'Dropped'
			  1 = 'Completed'; run; 

/*************************************************************************/
/******************* READ DATA********************************************/
/*************************************************************************/

/************general information**nurseid;groupid;completion;***/
			data general; 
				set general.participant_info; run;

			data general;
				set general; nurseid1=nurseid*1; drop nurseid; run;

			proc sort data=general out=general nodupkey dupout=dupIDs01; by nurseid1;  run;




/** File from Sean to link alias IDs with the actual NHS IDs **/
			data bothIDs;
				infile "&lvs_extra/Ruifeng/ASA24/id.txt" dsd dlm=',' missover firstobs=1;
				input realNHSid $ aliasid$;	run;

			data bothIDs; set bothIDs;
							aliasidn=substr(aliasid,1,6); 
							aliasid1=aliasidn*1;  
							nurseid1=realNHSid*1;
							drop aliasidn aliasid realNHSid; run; /*i.e., keep aliasid1 nurseid1*/

			proc sort data=bothIDs out=bothIDs nodupkey dupout=dupIDs002; by nurseid1;	run;




/*Neighborhood SES*/*ref: data dictionary https://docs.google.com/document/d/1ztfKXl100gFXTp0KZlG3EsN-H1h38CVaGYNQ1FemFhg/edit ;

			   	%nses7616(keep = id nses_10) ;	
				data nses_nhs1; set nses7616 end=_end_; nurseid1=id*1; nses=nses_10; keep nurseid1 nses ; run;
				
				%nses8917(keep = id nses_11) ; 
				data nses_nhs2; set nses8917 end=_end_; nurseid1=id*1; nses=nses_11; keep nurseid1 nses ; run;

				proc stdize data=nses_nhs1 out=nses_nhs1 reponly method=mean; var nses; run;/*fill in missing nses_2010 by mean value*/
				proc stdize data=nses_nhs2 out=nses_nhs2 reponly method=mean; var nses; run;/*fill in missing nses_1989 by mean value*/
	
				data nses; set nses_nhs1 nses_nhs2; run;
				proc means data=nses; var nses; run;


/****weight, bmi, height information from PAQ*****/

				data paq1; set act.paq_one_mets;/***phase1*weight1;height1***/
						nurseid1=nurseID*1;
						keep nurseid1 bmi1 weight1 height1; run;
						proc sort data=paq1 out=paq1 nodupkey dupout=dupIDsa; by nurseid1; run;
						proc stdize data=paq1 out=paq1 reponly method=mean; var bmi1; run;/*fill in missing  by mean value*/


				data paq2; set act.paq_two_mets;/***phase4****/
						nurseid1=nurseID*1;
						keep nurseid1 weight2;
						rename weight2=weight4;	run;
						proc sort data=paq2 out=paq2 nodupkey dupout=dupIDsa; by nurseid1; run;



/*****RPR weight2;weight3; phase 2 & 3**************/
				data wtrpr; set weight.wtrpr_clean;
						nurseid1=nurseid*1;
						keep nurseid1 weight2 weight3;run;
						proc sort data=wtrpr out=wtrpr nodupkey dupout=dupIDsd; by nurseid1;  run;


/****first round of data merge by nurseid1****/
data status; 
	merge general (in=a) bothIDs nses paq1 paq2 wtrpr ; 
	by nurseid1; if a; run;

	proc sort data=status out=status nodupkey dupout=dupIDsd; by aliasid1;  run; /*sort by aliasid1 for merge later*/
	proc means data=status; var nurseid1; run; /*N= obs*/



/****Enrollment****/
				
				data consent;
					set enroll.wlvs_demo_consent; run;
				data consent; set consent;
					     consentyear=year(consent_date);
					     age1=consentyear-birthyear;
					     aliasid1=aliasid*1;
					     drop aliasid; run;

				proc sort data=consent out=consent nodupkey dupout=dupIDs03; by aliasid1; run;




/****Characteristics at blood collection time measured by blood questionnaires****/
				data bloodlong; set bloodq.wlvs_blood_questionnaire;run;

				data bloodlong; set bloodlong;
							aliasidn=substr(aliasid,1,6); 
							aliasid1=aliasidn*1;
							drop aliasid aliasidn;	run;
				 			proc sort; by aliasid1 ddraw;run;

				data bloodlong; set bloodlong;
							by aliasid1 ddraw;
							if first.aliasid1 then draw=1; /*mark first blood draw by day_draw*/
							else draw+1; run;

				data blood1; set bloodlong (where=(draw=1)); 
							smoke1=smoke;
							horm1=horm;
							perend1=perend; 
							lasteat1=lasteat;
							weight1blood=weight;
						    exercise1=exercise;	run;


				data blood2; set bloodlong (where=(draw=2)); 
							smoke2=smoke;
							horm2=horm;
							perend2=perend;
							lasteat2=lasteat;
							weight2blood=weight;
						    exercise2=exercise;	
							if weight2blood=65 then weight2blood=165;run;

				data smoke1; set blood1; keep aliasid1 smoke1  horm1  perend1 lasteat1 weight1blood exercise1;run;
				data smoke2; set blood2; keep aliasid1 smoke2  horm2  perend2 lasteat2 weight2blood exercise2;run;
				proc sort data=smoke1 out=smoke1 nodupkey dupout=dupIDs0e; by aliasid1;run;
				proc sort data=smoke2 out=smoke2 nodupkey dupout=dupIDs0e2;by aliasid1;run;

				proc means data=smoke1 N mean std min max ; var weight1blood; run; /*check #obs */
				proc means data=smoke2 N mean std min max ; var weight2blood; run; /*check #obs */


/****Merge all data****/

				data all; /*have both aliasid and nurseid*/
					merge status (in=a) consent smoke1 smoke2 ; 
					by aliasid1; if a; run;

					proc sort data=all out=all nodupkey dupout=dupID11;by aliasid1; run;

				data all; set all;

						if weight1=. 					then weight1=mean(weight1blood,weight2);
						if weight2=. 					then weight2=weight1;
						if weight3=. and weight2^=.		then weight3=weight2;
						if weight4=. and weight3^=.  	then weight4=weight3;

						if weight1blood=. then weight1blood=mean(weight1, weight2);
						if weight2blood=. then weight2blood=mean(weight3, weight4);
					        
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

						if race=1 then white=1;else white=0;

						if age1=. then agegroup=.;
								else if age1<=60 then agegroup=1;
						        else if age1>60 then agegroup=2;


				        if 		0<bmi1<25 	 then bmigroup=1;
				        else if 25<=bmi1<30  then bmigroup=2;
				        else if bmi1>=30 	 then bmigroup=3;
						else bmigroup=.;

						weightchange=weight4kg-weight1kg;
				       
				       if smoke1=2 		then smoke1a=1;		else smoke1a=0; /*smoke Q9:  Smoke Cigarettes?	$label 1.no; 2.yes; 3.pt */
				       if smoke2=2 		then smoke2a=1;		else smoke2a=0;
				       if exercise1=2 	then exercise1a=1;	else exercise1a=0;/*exercise Q13: Past 24hrs Exercise with Sweat?	$label 1.no; 2.yes; 3.pt*/
				       if exercise2=2 	then exercise2a=1;	else exercise2a=0;
				     
					   if horm1=1 then horm1a=1; else horm1a=0; /*horm	Q11: Female Hormones Past 6 Mos? $label 1.yes; 2.no; 3.pt*/
					   if horm2=1 then horm2a=1; else horm2a=0;
					   if perend1 in (1,2) 		then perend1a=1; else perend1a=0; /*perend Q6: Menstrual Period Permanently Ceased? $label 1.yes; 2.yes,but hormones; 3.no; 4.not sure; 5.pt*/
					   if perend2 in (1,2) 		then perend2a=1; else perend2a=0;
					   if lasteat1 in(1,2,3) 	then fasting1a=0;else fasting1a=1;/*Hours Before Draw Last Eat Drink? $label 1.<2; 2.2-4; 3.5-7; 4.8-11;	5.12 or more; 6.pt*/
					   if lasteat2 in(1,2,3) 	then fasting2a=0;else fasting2a=1; run;



					/****check characteristic*****/

					proc means data=all n mean std min max median qrange maxdec=1;;
						var age1 height1 weight1 weight2 weight3 weight4 weight1blood weight2blood bmi1 bmi1n bmi2 bmi3 bmi4;run;

					proc freq data=all;tables groupid completion race ethnicity states smoke1 smoke2 exercise1 exercise2 agegroup bmigroup lasteat1 lasteat2;run;




/********* Read diet patterns******/
				%include "&codedir/wlvs_phdi_ffq1.sas";
				%include "&codedir/wlvs_phdi_ffq2.sas";
				proc means data=phdi_ffq1 N mean std min max ; var phdi_ffq1; run; /*N=xx*/
				proc means data=phdi_ffq2 N mean std min max ; var phdi_ffq2; run; /*N=xx*/

				libname pattern "&dietpattern_dir/ahei/Nov/female/";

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

								emed_noal_ffq2=amed_noal_ffq2
								emed_noal_ffq1=amed_noal_ffq1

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
								ahei2010_noETOHffq2=ahei_noal_ffq2 ));

								nurseid1=id*1; run; 

				proc sort data=dietpattern out=dietpattern nodupkey dupout=dups; by nurseid1; run;


/***FFQ questionnarie***/

				data ffq2_raw; 
					set finalffq.wlvsffq2_raw; nurseid1=id*1; drop id; run;
					proc sort data=ffq2_raw  out=ffq2_raw nodupkey dupout=dups; by nurseid1; run;

				
			

				data ffq2_nuts; /*Nutrients*/
					set finalffq.wlvsffq2_excl_nts; run;
					
					/*_excl_(_noexcl(participants with total daily energy intake <600 kcal or >3500 kcal or with 
                                       more than 70 blank items were excluded)
					_fo extension indicates nutrient intake variables computed without supplement data (i.e. computed only from food intake).
					_fs extension indicates nutrient intake variables computed with    supplement data (i.e. computed from both supplement and food intake) 
					See more at: &mlvs_data/Final_data/FFQ/Read_me/ 
					WLVS point to the same file in MLVS for this exclusion criteria: &wlvs_data/Final_data/FFQ/Archive_Dec2017/Read_me/*/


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

					nurseid1=id*1; 
					drop id;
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
					proc sort data=ffq2_nuts  out=ffq2_nuts  nodupkey dupout=dups; by nurseid1; run;


				data ffq1_nuts;
				set ffq.wlvsffq1_excl_nts;

					nurseid1=id*1; 
					drop id;
					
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

					proc sort data=ffq1_nuts  out=ffq1_nuts  nodupkey dupout=dups; by nurseid1; run;




/*** Fatty acid***/
/**************NurseI fatty acid final result********************/
data fattyacids_nhs1;
					infile "&nhs_blood/endpoints/wlvs/LABCODES/lab840/lab840.fattyacids.final.results" lrecl=509 recfm=d;
					%include "&nhs_blood/endpoints/wlvs/LABCODES/lab840/lab840.fattyacids.input"; run;

					data fattyacids_nhs1; set fattyacids_nhs1;	nurseid=realid*1; drop realid;run;

					proc sort data=fattyacids_nhs1 out=fattyacids_nhs1 nodupkey dupout=dupIDs1; by nurseid draw; run;



/**************NurseII fatty acid final result********************/
data fattyacids_nhs2;
					infile "&nhs2_blood/endpoints/wlvs/LABCODES/lab253/lab253.fattyacids.final.results" lrecl=509 recfm=d;
					%include "&nhs2_blood/endpoints/wlvs/LABCODES/lab253/lab253.fattyacids.input";  run;

					data fattyacids_nhs2; set fattyacids_nhs2;
					nurseidn=substr(realid,1,6); 
					nurseid=nurseidn*1; 
					drop nurseidn realid; run;

					proc sort data=fattyacids_nhs2 out=fattyacids_nhs2 nodupkey dupout=dupIDs2; by nurseid draw;run;


/******create seq number*************/
data fattyacids; set fattyacids_nhs1 fattyacids_nhs2; 
					if 		draw in (1,2) then seq=1;
					else if draw in (3,4) then seq=2; run;


data FA1; set fattyacids (where=(seq=1)); 
	Rename	m1	=	b1m1	;
	Rename	m2	=	b1m2	;
	Rename	m3	=	b1m3	;
	Rename	m6	=	b1m6	;
	Rename	m7	=	b1m7	;
	Rename	m10	=	b1m10	;
	Rename	m12	=	b1m12	;
	Rename	p1	=	b1p1	;
	Rename	p2	=	b1p2	;
	Rename	p3	=	b1p3	;
	Rename	p5	=	b1p5	;
	Rename	p6	=	b1p6	;
	Rename	p8	=	b1p8	;
	Rename	p9	=	b1p9	;
	Rename	p10	=	b1p10	;
	Rename	p12	=	b1p12	;
	Rename	p13	=	b1p13	;
	Rename	p14	=	b1p14	;
	Rename	p4a	=	b1p4a	;
	Rename	s1	=	b1s1	;
	Rename	s2	=	b1s2	;
	Rename	s3	=	b1s3	;
	Rename	s4	=	b1s4	;
	Rename	s5	=	b1s5	;
	Rename	s6	=	b1s6	;
	Rename	s7	=	b1s7	;
	Rename	s8	=	b1s8	;
	Rename	s10	=	b1s10	;
	Rename	s11	=	b1s11	;
	Rename	s12	=	b1s12	;
	Rename	sa	=	b1sa	;
	Rename	sb	=	b1sb	;
	Rename	sc	=	b1sc	;
	Rename	t1	=	b1t1	;
	Rename	t2	=	b1t2	;
	Rename	t10	=	b1t10	;
	Rename	trans18_1	=	b1trans18_1	;
	Rename	trans18_2	=	b1trans18_2	;
	Rename	u3	=	b1u3	;
	Rename	u12	=	b1u12	;
run;

data FA2; set fattyacids (where=(seq=2));  
	Rename	m1	=	b2m1	;
	Rename	m2	=	b2m2	;
	Rename	m3	=	b2m3	;
	Rename	m6	=	b2m6	;
	Rename	m7	=	b2m7	;
	Rename	m10	=	b2m10	;
	Rename	m12	=	b2m12	;
	Rename	p1	=	b2p1	;
	Rename	p2	=	b2p2	;
	Rename	p3	=	b2p3	;
	Rename	p5	=	b2p5	;
	Rename	p6	=	b2p6	;
	Rename	p8	=	b2p8	;
	Rename	p9	=	b2p9	;
	Rename	p10	=	b2p10	;
	Rename	p12	=	b2p12	;
	Rename	p13	=	b2p13	;
	Rename	p14	=	b2p14	;
	Rename	p4a	=	b2p4a	;
	Rename	s1	=	b2s1	;
	Rename	s2	=	b2s2	;
	Rename	s3	=	b2s3	;
	Rename	s4	=	b2s4	;
	Rename	s5	=	b2s5	;
	Rename	s6	=	b2s6	;
	Rename	s7	=	b2s7	;
	Rename	s8	=	b2s8	;
	Rename	s10	=	b2s10	;
	Rename	s11	=	b2s11	;
	Rename	s12	=	b2s12	;
	Rename	sa	=	b2sa	;
	Rename	sb	=	b2sb	;
	Rename	sc	=	b2sc	;
	Rename	t1	=	b2t1	;
	Rename	t2	=	b2t2	;
	Rename	t10	=	b2t10	;
	Rename	trans18_1	=	b2trans18_1	;
	Rename	trans18_2	=	b2trans18_2	;
	Rename	u3	=	b2u3	;
	Rename	u12	=	b2u12	;
run;

		proc sort data=FA1 out=FA1 nodupkey dupout=dupIDs3; by nurseid;run;
		proc sort data=FA2 out=FA2 nodupkey dupout=dupIDs4; by nurseid;run;

		data fa; merge FA1 FA2; by nurseid;
		data fa; 
				set fa;
					m1	= mean(b1m1	, b2m1) ;
					m2	= mean(b1m2	, b2m2) ;
					m3	= mean(b1m3	, b2m3) ;
					m6	= mean(b1m6	, b2m6) ;
					m7	= mean(b1m7	, b2m7) ;
					m10	= mean(b1m10, b2m10) ;
					m12	= mean(b1m12, b2m12) ;
					p1	= mean(b1p1	, b2p1) ;
					p2	= mean(b1p2	, b2p2) ;
					p3	= mean(b1p3	, b2p3) ;
					p5	= mean(b1p5	, b2p5) ;
					p6	= mean(b1p6	, b2p6) ;
					p8	= mean(b1p8	, b2p8) ;
					p9	= mean(b1p9	, b2p9) ;
					p10	= mean(b1p10	, b2p10) ;
					p12	= mean(b1p12	, b2p12) ;
					p13	= mean(b1p13	, b2p13) ;
					p14	= mean(b1p14	, b2p14) ;
					p4a	= mean(b1p4a	, b2p4a) ;
					s1	= mean(b1s1	, b2s1) ;
					s2	= mean(b1s2	, b2s2) ;
					s3	= mean(b1s3	, b2s3) ;
					s4	= mean(b1s4	, b2s4) ;
					s5	= mean(b1s5	, b2s5) ;
					s6	= mean(b1s6	, b2s6) ;
					s7	= mean(b1s7	, b2s7) ;
					s8	= mean(b1s8	, b2s8) ;
					s10	= mean(b1s10	, b2s10) ;
					s11	= mean(b1s11	, b2s11) ;
					s12	= mean(b1s12	, b2s12) ;
					sa	= mean(b1sa	, b2sa) ;
					sb	= mean(b1sb	, b2sb) ;
					sc	= mean(b1sc	, b2sc) ;
					t1	= mean(b1t1	, b2t1) ;
					t2	= mean(b1t2	, b2t2) ;
					t10	= mean(b1t10	, b2t10) ;
					trans18_1	= mean(b1trans18_1	, b2trans18_1) ;
					trans18_2	= mean(b1trans18_2	, b2trans18_2) ;
					u3	= mean(b1u3	, b2u3) ;
					u12	= mean(b1u12	, b2u12); 

					nurseid1=nurseid*1;
					drop nurseid seq draw; run;


		proc sort data=fa out=fa nodupkey dupout=dupIDs5; 	by nurseid1; run;



/*** merge DATA with Fatty acid by nurseid1***/
		proc sort data=all out=all nodupkey dupout=dupID11;by nurseid1; run; /*sort by nurseid1 to merge*/

		data fan; merge fa(in=a) all(in=b); 
					if a & b; 
					by nurseid1;run;



/**********Carotenoids**************/

/**************NurseI carotenoids final result********************/
data carotenoids_nhs1;
		infile "&nhs_blood/endpoints/wlvs/LABCODES/lab840/lab840.carotenoids.final.results" lrecl=154 recfm=d;
		%include "&nhs_blood/endpoints/wlvs/LABCODES/lab840/lab840.carotenoids.input";
		nurseid=realid*1; drop realid;run;

		proc sort data=carotenoids_nhs1 out=carotenoids_nhs1 nodupkey dupout=dupIDs1; 	by nurseid draw; run;


/**************NurseII carotenoids final result********************/
data carotenoids_nhs2;
		infile "&nhs2_blood/endpoints/wlvs/LABCODES/lab253/lab253.carotenoids.final.results" lrecl=154 recfm=d;
		%include "&nhs2_blood/endpoints/wlvs/LABCODES/lab253/lab253.carotenoids.input";  
			nurseidn=substr(realid,1,6); 
			nurseid=nurseidn*1; 
			drop nurseidn realid; run;

		proc sort data=carotenoids_nhs2 out=carotenoids_nhs2 nodupkey dupout=dupIDs2; 	by nurseid draw; run;



Data carotenoids; 
		set carotenoids_nhs1 carotenoids_nhs2; 
					if 		draw in (1,2) then seq=1;/*create seq number*/
					else if draw in (3,4) then seq=2; run;

		proc sort data=carotenoids out=carotenoids nodupkey dupout=dupIDs3; by nurseid seq; run;


data ca1; set carotenoids(where=(seq=1));  
	Rename	lutzea	=	b1lut	;
	Rename	bcrypt	=	b1bcryp	;
	Rename	translyc=	b1translyc	;
	Rename	cislyc	=	b1cislyc	;
	Rename	totlyc	=	b1lyco	;
	Rename	acar	=	b1acar	;
	Rename	transbcar=	b1transbcar	;
	Rename	cisbcar	=	b1cisbcar	;
	Rename	totbcar	=	b1bcar	;
	Rename	ret		=	b1rae	;
	Rename	dtoc	=	b1udtoco	;
	Rename	gtoc	=	b1ugtoco	;
	Rename	atoc	=	b1e02mg	;
	Rename	batch	=	b1batch	;
run;

data ca2; set carotenoids(where=(seq=2));   
	Rename	lutzea	=	b2lut	;
	Rename	bcrypt	=	b2bcryp	;
	Rename	translyc=	b2translyc	;
	Rename	cislyc	=	b2cislyc	;
	Rename	totlyc	=	b2lyco	;
	Rename	acar	=	b2acar	;
	Rename	transbcar=	b2transbcar	;
	Rename	cisbcar	=	b2cisbcar	;
	Rename	totbcar	=	b2bcar	;
	Rename	ret		=	b2rae	;
	Rename	dtoc	=	b2udtoco	;
	Rename	gtoc	=	b2ugtoco	;
	Rename	atoc	=	b2e02mg;
	Rename	batch	=	b2batch	;
run;

		proc sort data=ca1 out=ca1 nodupkey dupout=dupIDs4; 	by nurseid;run;
		proc sort data=ca2 out=ca2 nodupkey dupout=dupIDs5; 	by nurseid;run;

		data ca; merge ca1 ca2; by nurseid;run;


		data ca; set ca; 
					lutzea	= mean(	b1lut, b2lut) ;
					bcrypt	= mean(	b1bcryp, b2bcryp) ;
					translyc= mean(	b1translyc, b2translyc) ;
					cislyc	= mean(	b1cislyc, b2cislyc) ;
					totlyc	= mean(	b1lyco, b2lyco) ;
					acar	= mean(	b1acar, b2acar) ;
					transbcar= mean(b1transbcar	, b2transbcar) ;
					cisbcar	= mean(	b1cisbcar, b2cisbcar) ;
					totbcar	= mean(	b1bcar	, b2bcar) ;
					ret		= mean(	b1rae	, b2rae) ;
					dtoc	= mean(	b1udtoco, b2udtoco) ;
					gtoc	= mean(	b1ugtoco, b2ugtoco) ;
					atoc	= mean(	b1e02mg	, b2e02mg) ;

					nurseid1=nurseid*1; 
					drop nurseid seq draw;	run;

		proc sort data=ca out=ca nodupkey dupout=dupIDs6; by nurseid1;	run;

		data can; merge ca(in=a) all(in=b); 
					if a & b; 
					by nurseid1;run;

		proc sort data=can out=can nodupkey dupout=dupIDs9; by nurseid1;  run; 


/****folate*************/
/**************NurseI folate final result********************/
data folate_nhs1;
		infile "&nhs_blood/endpoints/wlvs/LABCODES/lab10012/lab10012.results" lrecl=55 recfm=d;
		%include "&nhs_blood/endpoints/wlvs/LABCODES/lab10012/lab10012.input";
		nurseid=id*1; drop id; run;
		proc sort data=folate_nhs1 out=folate_nhs1 nodupkey dupout=dupIDs1; 	by nurseid phase; run;


/**************NurseII folate final result********************/
data folate_nhs2;
		infile "&nhs2_blood/endpoints/wlvs/LABCODES/lab20012/lab20012.results" lrecl=55 recfm=d;
		%include "&nhs2_blood/endpoints/wlvs/LABCODES/lab20012/lab20012.input";  
		nurseid=id*1; drop id; run;
		proc sort data=folate_nhs2 out=folate_nhs2 nodupkey dupout=dupIDs2; 	by nurseid phase; run;


Data folate; set folate_nhs1 folate_nhs2;run;
			proc sort data=folate out=folate nodupkey dupout=dupIDs3; 	by nurseid phase;run;


data fo1; 	set folate; if phase=1; 
			drop cd uid batch encode;
			Rename	folate	=	b1folate;run;

data fo2; 	set folate; if phase=2;  
			drop cd uid batch encode;
			Rename	folate	=	b2folate; run;

			proc sort data=fo1 out=fo1 nodupkey dupout=dupIDs4; 	by nurseid;run;
			proc sort data=fo2 out=fo2 nodupkey dupout=dupIDs5; 	by nurseid;run;

			data fo; merge fo1 fo2; by nurseid; run;


			data fo; set fo; 
							folate	= mean(b1folate, b2folate);
							nurseid1=nurseid*1;
							drop nurseid; run;

			proc sort data=fo out=fo nodupkey dupout=dupIDs4;	by nurseid1;run;


			data fon; 
					merge fo(in=a) all(in=b); if a & b; by nurseid1; run;




/******lipid data**********/
/**************NurseI lipid final result********************/
data lipid_nhs1;
		infile "&nhs_blood/endpoints/wlvs/LABCODES/lab10013/lab10013.batch.results" lrecl=65 recfm=d;
		%include "&nhs_blood/endpoints/wlvs/LABCODES/lab10013//lab10013.batch.input";
		nurseid=id*1; drop id; run;
		proc sort data=lipid_nhs1 out=lipid_nhs1 nodupkey dupout=dupIDs1; 	by nurseid phase;run;


/**************NurseII lipid final result********************/
data lipid_nhs2;
		infile "&nhs2_blood/endpoints/wlvs/LABCODES/lab20013/lab20013.batch.results" lrecl=65 recfm=d;
		%include "&nhs2_blood/endpoints/wlvs/LABCODES/lab20013/lab20013.batch.input";  
		nurseid=id*1; drop id;run;
		proc sort data=lipid_nhs2 out=lipid_nhs2 nodupkey dupout=dupIDs2; 	by nurseid phase;run;



Data lipid; set lipid_nhs1 lipid_nhs2;run;

 
proc sort data=lipid out=lipid nodupkey dupout=dupIDs3; by nurseid phase;run;



data lip1; 
		set lipid; 
		if phase=1; drop cd uid  encode;
		Rename	batch	=	b1batch;
		Rename	tc		=	b1chol;
		Rename	hdlc	=	b1hdlc; 
		Rename	tg		=	b1tg; run;



data lip2; 
		set lipid; 
		if phase=2;  drop cd uid encode;
		Rename	batch	=	b2batch;
		Rename	tc		=	b2chol;
		Rename	hdlc	=	b2hdlc;
		Rename	tg		=	b2tg; run;


		proc sort data=lip1 out=lip1 nodupkey dupout=dupIDs4; 	by nurseid;run;
		proc sort data=lip2 out=lip2 nodupkey dupout=dupIDs5; 	by nurseid;run;

		data lip; 
				merge lip1 lip2; 
				by nurseid; run;

		proc sort data=lip out=lip nodupkey dupout=dupIDs4; 	by nurseid;run;



		data lip; 	set lip;	nurseid1=nurseid*1;
								b1ratio=b1tg/b1hdlc;								
								b2ratio=b2tg/b2hdlc; 
								drop nurseid;run;

		data lip; 
				set lip;
				bttg	=mean(b1tg, b2tg);
				btchol	=mean(b1chol, b2chol);
				bthdlc	=mean(b1hdlc, b2hdlc);
				btratio	=mean(b1ratio, b2ratio); run;


		proc sort data=lip out=lip nodupkey dupout=dupIDs4; by nurseid1; run;


		data lipn; 
			merge lip(in=a) all(in=b); if a & b; by nurseid1; run;

	






/*** Merge all data****/
		data analysis1; 
		    merge   dietpattern(in=a) ffq1_nuts ffq2_nuts(in=b) ffq2_raw fan fon can lipn; 
		    by nurseid1; if  a & b; run; 
			


		/*Folate - need to create separate data for energy-and-covar-adjusted biomarker in each dataset*/
		data analysis2; 
		    merge   dietpattern(in=a) ffq1_nuts ffq2_nuts(in=b) ffq2_raw fan fon(in=c) can lipn; 
		    by nurseid1; if  a & b & c; run; 
			

		/*carotenoid*/
		data analysis4; 
		    merge   dietpattern(in=a) ffq1_nuts ffq2_nuts(in=b) ffq2_raw fan fon can(in=d) lipn; 
		    by nurseid1; if  a & b & d; run; 


		/*Fatty acid*/
		data analysis5; /*lipid*/
		    merge   dietpattern(in=a) ffq1_nuts ffq2_nuts(in=b) ffq2_raw fan fon can lipn(in=e);  
		    by nurseid1;  if  a  & b & e; run; 


		/*all biomarkers*/	
		data analysis3; 
		    merge   dietpattern(in=a) ffq1_nuts ffq2_nuts(in=b) ffq2_raw fan(in=c) fon(in=d) can(in=e) lipn(in=f);  
		    by nurseid1;  if  a  & b & c & d & e & f ; run; 

		proc sort data=analysis1 nodupkey  dupout = dups;  by nurseid1; run;
		proc sort data=analysis2 nodupkey  dupout = dups;  by nurseid1; run;
		proc sort data=analysis3 nodupkey  dupout = dups;  by nurseid1; run;
		proc sort data=analysis4 nodupkey  dupout = dups;  by nurseid1; run;
		proc sort data=analysis5 nodupkey  dupout = dups;  by nurseid1; run;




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
		proc reg data=&dat.; model &a._ffq1_ad= age1 weight1 /*at enrollment*/  bmi1n smoke1a; output out=&dat. RESIDUAL=q1epp&a.;run;
		proc reg data=&dat.; model &a._ffq2_ad= age1 weight4 /*end of study*/   bmi1n smoke2a; output out=&dat. RESIDUAL=q2epp&a.;run;


		/***not energy adjusted outcome***/
		proc reg data=&dat.; model &a._ffq1= age1  weight1 bmi1n smoke1a  ; 					output out=&dat. RESIDUAL=q1pp&a.;run;
		proc reg data=&dat.; model &a._ffq2= age1  weight4 bmi1n smoke2a ; 						output out=&dat. RESIDUAL=q2pp&a.;run;

		data &dat.;
				set &dat. ; qpp&a.=mean(q1pp&a.,q2pp&a.); run;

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




%macro data_adjust(dat);
		data &dat.; set &dat.

					(rename= (
					calor_fs_ffq1=calor_ffq1
					calor_fs_ffq2=calor_ffq2
					 )) ;

					logcalor_ffq1=log(calor_ffq1);
					logcalor_ffq2=log(calor_ffq2); run;

		%adjust(&dat.,MUFA);
		%adjust(&dat.,PUFA);
		%adjust(&dat.,ALA);
		%adjust(&dat.,LCFA_fo);
		%adjust(&dat.,LCFA_fs);
		%adjust(&dat.,Linoleic);
		%adjust(&dat.,trans);
		%adjust(&dat.,sat);

/*score*/						
		%adjust(&dat.,phdi);
		%adjust(&dat.,phd_whgrnI);
		%adjust(&dat.,phd_stchI);
		%adjust(&dat.,phd_vegI);
		%adjust(&dat.,phd_frtI);
		%adjust(&dat.,phd_daiI);
		%adjust(&dat.,phd_rmtI);
		%adjust(&dat.,phd_pltI);
		%adjust(&dat.,phd_eggI);
		%adjust(&dat.,phd_fshI);
		%adjust(&dat.,phd_nutI);
		%adjust(&dat.,phd_lgmI);
		%adjust(&dat.,phd_soyI);
		%adjust(&dat.,phd_unsatI);
		%adjust(&dat.,phd_satI);
		%adjust(&dat.,phd_addsuI);
		
/*gram*/
		%adjust(&dat.,phd_whgrn);
		%adjust(&dat.,phd_stch);
		%adjust(&dat.,phd_veg);
		%adjust(&dat.,phd_frt);
		%adjust(&dat.,phd_dai);
		%adjust(&dat.,phd_rmt);
		%adjust(&dat.,phd_plt);
		%adjust(&dat.,phd_egg);
		%adjust(&dat.,phd_fsh);
		%adjust(&dat.,phd_nut);
		%adjust(&dat.,phd_lgm);
		%adjust(&dat.,phd_soy);
		%adjust(&dat.,phd_unsat);
		%adjust(&dat.,phd_sat);
		%adjust(&dat.,phd_addsu);

/*Other diet patterns*/
		%adjust(&dat.,amed);
		%adjust(&dat.,amed_noal);
		%adjust(&dat.,pdi);
		%adjust(&dat.,hpdi);
		%adjust(&dat.,updi);
		%adjust(&dat.,dasho);
		%adjust(&dat.,dash);
		%adjust(&dat.,ahei_noal);
		%adjust(&dat.,ahei);


		%adjust(&dat.,tplant);
		%adjust(&dat.,hplant);
		%adjust(&dat.,uplant);
		%adjust(&dat.,animal);


%mend;
%data_adjust(analysis1)
%data_adjust(analysis2)
%data_adjust(analysis3)
%data_adjust(analysis4)
%data_adjust(analysis5)





/**************************************************************************************/
/******************concentration biomarker data******************************************/

%macro data_bio(datall); 

data &datall.; set &datall.;
		/*First blood*/
		b1tfat=sum(b1Sa,	b1Sb,	b1S1,	b1Sc,	b1S2,	b1S3,	b1S4,	b1S5,	b1S6,	b1S7,	b1S8,	b1S10,	b1S11,	b1S12,	b1M1,	b1M2,	b1M3,	
					b1M6,	b1M7,	b1M10,	b1M12,	b1P3,	b1P10,	b1P13,	b1P14,	b1P1,	b1P2,	b1P5,	b1P6,	b1P8,	b1P9,	b1P12,	b1T1,	b1T2,	b1trans18_1,	
					b1trans18_2,	b1T10,	b1P4a,	b1U3,	b1U12);
		b1sft07=sum(b1Sa,	b1Sb,	b1S1,	b1Sc,	b1S2,	b1S3,	b1S4,	b1S5,	b1S6,	b1S7,	b1S8,	b1S10,	b1S11,	b1S12);
		b1ply07=sum(b1P3,	b1P10,	b1P13,	b1P14,	b1P1,	b1P2,	b1P5,	b1P6,	b1P8,	b1P9,	b1P12);
		b1mft07=sum(b1M1,	b1M2,	b1M3,	b1M6,	b1M7,	b1M10,	b1M12);
		b1omega07=sum(b1P10,b1P14);
		b1lcn307=sum(b1P10,b1P13,b1P14);
		b1pfn307=sum(b1P3,	b1P10,	b1P13,	b1P14);
		b1pfn607=sum(b1P1,	b1P2,	b1P5,	b1P6,	b1P8,	b1P9,	b1P12);
		b1trn07=sum(b1T1,	b1T2,	b1trans18_1,	b1trans18_2,	b1T10);
		b1pf18307=sum(b1P3,b1P2);
		b1mf16107=sum(b1M3,b1T2);
		b1mf18107=sum(b1M6,b1M7,b1trans18_1);
		b1mf20107=sum(b1M10,b1T10);
		b1pf18207=sum(b1P1,b1trans18_2);
		

		/*Second blood*/
		b2tfat=sum(b2Sa,	b2Sb,	b2S1,	b2Sc,	b2S2,	b2S3,	b2S4,	b2S5,	b2S6,	b2S7,	b2S8,	b2S10,	b2S11,	b2S12,	b2M1,	b2M2,	b2M3,	
					b2M6,	b2M7,	b2M10,	b2M12,	b2P3,	b2P10,	b2P13,	b2P14,	b2P1,	b2P2,	b2P5,	b2P6,	b2P8,	b2P9,	b2P12,	b2T1,	b2T2,	b2trans18_1,	
					b2trans18_2,	b2T10,	b2P4a,	b2U3,	b2U12);
		b2sft07=sum(b2Sa,	b2Sb,	b2S1,	b2Sc,	b2S2,	b2S3,	b2S4,	b2S5,	b2S6,	b2S7,	b2S8,	b2S10,	b2S11,	b2S12);
		b2ply07=sum(b2P3,	b2P10,	b2P13,	b2P14,	b2P1,	b2P2,	b2P5,	b2P6,	b2P8,	b2P9,	b2P12);
		b2mft07=sum(b2M1,	b2M2,	b2M3,	b2M6,	b2M7,	b2M10,	b2M12);
		b2omega07=sum(b2P10,b2P14);
		b2lcn307=sum(b2P10,	b2P13,	b2P14);
		b2pfn307=sum(b2P3,	b2P10,	b2P13,	b2P14);
		b2pfn607=sum(b2P1,	b2P2,	b2P5,	b2P6,	b2P8,	b2P9,	b2P12);
		b2trn07=sum(b2T1,	b2T2,	b2trans18_1,	b2trans18_2,	b2T10);
		b2pf18307=sum(b2P3,b2P2);
		b2mf16107=sum(b2M3,b2T2);
		b2mf18107=sum(b2M6,b2M7,b2trans18_1);
		b2mf20107=sum(b2M10,b2T10);
		b2pf18207=sum(b2P1,b2trans18_2);


		/*Mean of two bloods*/
		tfat=sum(Sa,	Sb,	S1,	Sc,	S2,	S3,	S4,	S5,	S6,	S7,	S8,	S10,	S11,	S12,	M1,	M2,	M3,	
					M6,	M7,	M10,	M12,	P3,	P10,	P13,	P14,	P1,	P2,	P5,	P6,	P8,	P9,	P12,	T1,	T2,	trans18_1,	
					trans18_2,	T10,	P4a,	U3,	U12);
		sft07=sum(Sa,	Sb,	S1,	Sc,	S2,	S3,	S4,	S5,	S6,	S7,	S8,	S10,	S11,	S12);
		ply07=sum(P3,	P10,	P13,	P14,	P1,	P2,	P5,	P6,	P8,	P9,	P12);
		mft07=sum(M1,	M2,	M3,	M6,	M7,	M10,	M12);
		omega07=sum(P10,P14);
		lcn307=sum(P10,	P13,	P14);
		pfn307=sum(P3,	P10,	P13,	P14);
		pfn607=sum(P1,	P2,	P5,	P6,	P8,	P9,	P12);
		trn07=sum(T1,	T2,	trans18_1,	trans18_2,	T10);
		pf18307=sum(P3,P2);
		mf16107=sum(M3,T2);
		mf18107=sum(M6,M7,trans18_1);
		mf20107=sum(M10,T10);
		pf18207=sum(P1,trans18_2);

run;

						 
		/***biomarker***/
		%macro bio(dat,bio); 

					data &dat.; set &dat. ;
								bt&bio.=mean(b1&bio.,b2&bio.);

								if b1&bio.=0 then b1l&bio.=log (0.0001);else b1l&bio.=	log(b1&bio.); 
								if b2&bio.=0 then b2l&bio.=log (0.0001);else b2l&bio.=	log(b2&bio.); 
								btl&bio=mean(b1l&bio., b2l&bio.); run;


					/****probit rank  scale of raw biomarkers***/
					proc rank data=&dat. out=&dat. nplus1;
								var  	b1&bio.  b2&bio.;
								ranks 	b1r&bio. b2r&bio.; run;

					data &dat.; set &dat.;
					 			b1prl&bio.=probit(b1r&bio.);
								b2prl&bio.=probit(b2r&bio.);
								btprl&bio=mean(b1prl&bio,b2prl&bio); run;

					/*get residuals of log of biomarkers*/
					proc reg data=&dat.; model b1l&bio.=  age1 height1 bmi1n weight1blood smoke1a horm1a perend1a fasting1a ; 
										output out=&dat. RESIDUAL=b1ep&bio.;run;/*get residuals of adjusted log-biomarker*/
					 
					proc reg data=&dat.; model b2l&bio.=  age1 height1 bmi1n weight2blood smoke2a horm2a perend2a fasting2a ; 
										output out=&dat. RESIDUAL=b2ep&bio.;run;/*get residuals of adjusted log-biomarker*/


					data &dat.; set &dat.; btep&bio=mean(b1ep&bio.,b2ep&bio.);run;


					/****rank  scale of residual of log of biomarkers***/
					proc rank data=&dat. out=&dat. nplus1;
								var 	b1ep&bio.  b2ep&bio. ;
								ranks 	b1rep&bio. b2rep&bio. ; run;

					/*** probit of the rank***/
					data &dat.; set &dat.;
								b1prep&bio.=probit(b1rep&bio.); 
								b2prep&bio.=probit(b2rep&bio.); 
								btprep&bio=mean(b1prep&bio,b2prep&bio); run;

		%mend;

%bio(&datall.,sft07);
%bio(&datall.,mft07);
%bio(&datall.,P3);


%bio(&datall.,P1);
%bio(&datall.,ply07);
%bio(&datall.,trn07);
%bio(&datall.,ugtoco);

%bio(&datall.,lcn307);
%bio(&datall.,folate);



/***biomarker***//*further adjust for blood lipid */

			%macro caro(dat,bio); 

						data &dat.; set &dat. ;
									bt&bio.=mean(b1&bio.,b2&bio.);

									if b1&bio.=0 then b1l&bio.=log (0.0001);else b1l&bio.=	log(b1&bio.); 
									if b2&bio.=0 then b2l&bio.=log (0.0001);else b2l&bio.=	log(b2&bio.); 
									btl&bio=mean(b1l&bio., b2l&bio.); run;


						/****probit rank  scale of raw biomarkers***/
						proc rank data=&dat. out=&dat. nplus1;
									var  	b1&bio.  b2&bio.;
									ranks 	b1r&bio. b2r&bio.; run;

						data &dat.; set &dat.;
						 			b1prl&bio.=probit(b1r&bio.);
									b2prl&bio.=probit(b2r&bio.);
									btprl&bio=mean(b1prl&bio,b2prl&bio); run;

						/*get residuals of log of biomarkers*/
						proc reg data=&dat.; model b1l&bio.=  age1 height1 bmi1n weight1blood smoke1a horm1a perend1a fasting1a b1tg b1chol b1hdlc /*&bio._supp*/; 
											output out=&dat. RESIDUAL=b1ep&bio.;run;/*get residuals of adjusted log-biomarker*/
						 
						proc reg data=&dat.; model b2l&bio.=  age1 height1 bmi1n weight2blood smoke2a horm2a perend2a fasting2a b2tg b2chol b2hdlc /*&bio._supp*/; 
											output out=&dat. RESIDUAL=b2ep&bio.;run;/*get residuals of adjusted log-biomarker*/


						data &dat.; set &dat.; btep&bio=mean(b1ep&bio.,b2ep&bio.);run;


						/****rank  scale of residual of log of biomarkers***/
						proc rank data=&dat. out=&dat. nplus1;
									var 	b1ep&bio.  b2ep&bio. ;
									ranks 	b1rep&bio. b2rep&bio. ; run;

						/*** probit of the rank***/
						data &dat.; set &dat.;
									b1prep&bio.=probit(b1rep&bio.); 
									b2prep&bio.=probit(b2rep&bio.); 
									btprep&bio=mean(b1prep&bio,b2prep&bio); run;

			%mend;


%caro(&datall.,lut);

%caro(&datall.,bcryp);
%caro(&datall.,lyco);
%caro(&datall.,acar);
%caro(&datall.,bcar);
%caro(&datall.,rae);
%caro(&datall.,e02mg);


proc means data=&datall. n nmiss mean min max; run; 

%mend;


%data_bio(analysis2);
%data_bio(analysis3);
%data_bio(analysis4);
%data_bio(analysis5); 


