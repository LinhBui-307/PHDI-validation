
%include "&codedir/mlvs_clean.sas";


options nomlogic;
options nomprint;

data analysIs1; set analysIs1;

		height=height1meter*100;


		if multvit_ffq2=. then multvit_ffq2=1;
		if multvit_ffq2=2 then mvt=1; else  mvt=0;

		if vitamin_a_ffq2=. then vitamin_a_ffq2=1;
		if vitamin_a_ffq2>1 then vita=1;else vita=0;

		if vitamin_e_ffq2=. then vitamin_e_ffq2=1;
		if vitamin_e_ffq2>1 then vite=1 ; else vite=0;

		if bcar_ffq2=. then bcar=0;else if bcar_ffq2=1 then bcar=1;

		if omega_3_epa_ffq2=. then fishoil=0 ;else if omega_3_epa_ffq2=1 then fishoil=1 ;
		if folic_acid_ffq2=. then folic_su=0; else if folic_acid_ffq2=1 then folic_su=1;


		fol98_fs=1*fol98_fs_ffq2;
		fol98_fo=1*fol98_fo_ffq2;
		folic_fo=1*folic_fo_ffq2;
		fdfol_fs=1*fdfol_fs_ffq2;


proc catalog catalog=work.formats;
     delete MN_NAME.format;
quit;


%macro describe(dat,a);

%let listvar = 
				/*diet score - energy adjusted*/
				&a._ffq2_ad 	&a._ffq2
				/*basic*/
				age1  white nses_10 weight1kg height  bmi1  
				/*Energy*/
				calor_ffq2 carb pro fat 

				/*fat*/
				MUFA_ffq2  PUFA_ffq2 trans_ffq2 sat_ffq2

				/*lifestyle*/
				smoke2 alcoffq2n exercise2 mvt fishoil

				/*PHDI components*/
				phd_whgrn_ffq2 phd_stch_ffq2 phd_veg_ffq2 phd_frt_ffq2 phd_dai_ffq2 phd_rmt_ffq2 phd_plt_ffq2 phd_egg_ffq2 phd_fsh_ffq2 phd_nut_ffq2 phd_lgm_ffq2 phd_soy_ffq2 phd_unsat_ffq2 phd_sat_ffq2 phd_addsu_ffq2
				phd_whgrnI_ffq2 phd_stchI_ffq2 phd_vegI_ffq2 phd_frtI_ffq2 phd_daiI_ffq2 phd_rmtI_ffq2 phd_pltI_ffq2 phd_eggI_ffq2 phd_fshI_ffq2 phd_nutI_ffq2 phd_lgmI_ffq2 phd_soyI_ffq2 phd_unsatI_ffq2 phd_satI_ffq2 phd_addsuI_ffq2 

				/*other variable*/
				prot_fs_ffq2 tfat_fs_ffq2 carbo_fs_ffq2 
				bcar /*beta carotene*/ vite vita 

				fol98_fs fol98_fo folate_supp folic_fo fdfol_fs folic_su
				dfe_fo_ffq2 dfe_fs_ffq2

				ALA_ffq2 LCFA_fo_ffq2 LCFA_fs_ffq2 Linoleic_ffq2 
				
				lut_fo_ffq2 	lut_fs_ffq2  
				bcryp_fo_ffq2 	bcryp_fs_ffq2 
				lyco_fo_ffq2  	lyco_fs_ffq2 
				acar_fo_ffq2 	acar_fs_ffq2 
				bcar_fo_ffq2 	bcar_fs_ffq2 
				rae_fo_ffq2 	rae_fs_ffq2 
				e02mg_fo_ffq2 	e02mg_fs_ffq2
				ugtoco_fs_ffq2 /*gamma tocopherol*/
				uttoco_fs_ffq2 /** mg Total Tocopherols without supplement USDA 2008 ***/ ;

		data &a.;
		set analysIs1 (keep=  id &a._ffq2_quar_ad &a._ffq2_quar &listvar. ); run;

		/*Total study sample*/
		%table1(data=&a.,
				ageadj=F,
				noexp =T,
				varlist= &listvar. ,
				mdn =&a._ffq2_ad &a._ffq2,
				cat= white smoke2  exercise2 mvt fishoil /*folic_su*/ bcar vite vita ,
				landscape=F, dec=1,
				file=Table1_&dat._total_&a.);

		/*by energy-adjusted quartiles of PHDI*/
		%table1(data=&a.,
				ageadj=F,
				exposure=&a._ffq2_quar_ad,
				varlist= &listvar. ,
				mdn =&a._ffq2_ad,
				cat= white smoke2  exercise2 mvt fishoil /*folic_su*/ bcar vite vita ,
				landscape=F, dec=1,
				file=Table1_&dat._enad_&a.);

		/*by  quartiles of PHDI*/
		%table1(data=&a.,
				ageadj=F,
				exposure=&a._ffq2_quar,
				varlist= &listvar. ,
				mdn = &a._ffq2,
				cat= white smoke2  exercise2 mvt fishoil /*folic_su*/ bcar vite vita ,
				landscape=F, dec=1,
				file=Table1_&dat._&a.);

%mend;

%describe(mlvs,phdi);


/*
%describe(amed);
%describe(dasho);
%describe(dash);
%describe(ahei_noal);
%describe(ahei);

%describe(pdi);
%describe(hpdi);
%describe(updi);*/
