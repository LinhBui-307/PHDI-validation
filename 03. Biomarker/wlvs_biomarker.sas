

%macro corr95ci(cohort,dat, varr1, a,def, varr2, biomarker);

	data corrci_spear corrci_pearson ; stop; run;

	%let count=%sysfunc(countw(&a.));/* Count the number of values in the string */

	%do q = 1 %to &count;/* Loop through the total number of values */
	     %let phd1 =%qscan(&a,&q,%str( ));
		 %let phd 	=%sysfunc(cats(&varr1.,&phd1.));
		 
			/***validity****/
			
			data x1 x2 y1 y2 ; stop; run;

			proc corr data=&dat. outs=x1 Spearman FISHER(biasadj=no);
					  var &phd. &varr2.&biomarker.; run;

			%corrci(data=&dat., corr=x1, out=y1);
			
			proc corr data=&dat. outp=x2 Pearson FISHER(biasadj=no);
					  var &phd. &varr2.&biomarker.; run;

			%corrci(data=&dat., corr=x2, out=y2);
			
			ods exclude all;/* suppress display to open ODS destinations */
			data y1; length var1 var2 $32 biomarker diet def type $12; set y1; type="spearman"; biomarker="&biomarker."; diet="&phd1."; def="&def."; run;
			data y2; length var1 var2 $32 biomarker diet def type $12; set y2; type="pearson"; biomarker="&biomarker."; diet="&phd1."; def="&def."; run;
			
			data corrci_spear; set corrci_spear y1; run;
			data corrci_pearson; set corrci_pearson y2; run;
			ods exclude none;  /* restore normal display of tables */

		

	%end;

	proc export data=corrci_spear	 outfile= "&cohort._corr_bio_Spearman.xlsx"	dbms=xlsx replace; sheet="Spearman_&biomarker._&def."; run;
	proc export data=corrci_pearson	 outfile= "&cohort._corr_bio_Pearson.xlsx"	dbms=xlsx replace; sheet="Pearson_&biomarker._&def." ; run;


%mend;



%let phdscore 	= phdi 			phd_whgrnI 	phd_stchI 	phd_vegI 	phd_frtI 
				  phd_daiI 		phd_rmtI 	phd_pltI 	phd_eggI 	phd_fshI 
				  phd_nutI 		phd_lgmI 	phd_soyI 	phd_unsatI 	phd_satI 	phd_addsuI ;

%let phdgram 	= phd_whgrn 	phd_stch 	phd_veg 	phd_frt 
				  phd_dai 		phd_rmt 	phd_plt 	phd_egg 	phd_fsh 
				  phd_nut 		phd_lgm 	phd_soy 	phd_unsat 	phd_sat 	phd_addsu ;


/*Score*/
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=sft07);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=mft07);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=P3);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=lcn307);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=P1);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=ply07);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=trn07);

%corr95ci(cohort=wlvs, dat= analysis2, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=folate);

%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=lut);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=bcryp);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=lyco);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=acar);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=bcar);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=rae);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=e02mg);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=ugtoco);

/*Gram*/
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=sft07);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=mft07);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=P3);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=lcn307);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=P1);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=ply07);
%corr95ci(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=trn07);

%corr95ci(cohort=wlvs, dat= analysis2, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=folate);

%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=lut);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=bcryp);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=lyco);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=acar);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=bcar);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=rae);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=e02mg);
%corr95ci(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=ugtoco);



/*total PHDI and deattenuated correlation*/
%macro corr95ci_total(cohort,dat, varr1, def, varr2, biomarker);

	data corrci_spear corrci_pearson icc_blood_ffq2 ; stop; run;

	%let count=%sysfunc(countw(&biomarker.));/* Count the number of values in the string */

	%do q = 1 %to &count;/* Loop through the total number of values */
	     %let bio1 =%qscan(&biomarker,&q,%str( ));
		 %let bio 	=%sysfunc(cats(&varr2.,&bio1.)); /*concatenate names of varr2 (should have been b1ep but mlvs lack data of first blood) and bio1 into a variable name, use sysfunc to remove space between the two components*/
		 %let bio_b2 	=%sysfunc(cats(b2ep,&bio1.)); 
			/***validity****/
			
			data x1 x2 y1 y2 ; stop; run;

			proc corr data=&dat. outs=x1 Spearman FISHER(biasadj=no); /*Spearman*/
					  var &varr1. &bio.; run;
			%corrci(data=&dat., corr=x1, out=y1);
			
			proc corr data=&dat. outp=x2 Pearson FISHER(biasadj=no); /*Pearson*/
					  var &varr1. &bio.; run;
			%corrci(data=&dat., corr=x2, out=y2);
			
			ods exclude all;/* suppress display to open ODS destinations */
			data y1; length var1 var2 $32 biomarker diet def type $12; set y1; type="spearman"; biomarker="&bio."; diet="&varr1."; def="&def."; run;
			data y2; length var1 var2 $32 biomarker diet def type $12; set y2; type="pearson"; biomarker="&bio."; diet="&varr1."; def="&def."; run;

			data corrci_spear; 	set corrci_spear y1; run;
			data corrci_pearson; set corrci_pearson y2; run;
			
			ods exclude none;  /* restore normal display of tables */

			/*Deattenuated*/
			data &dat._icc_blood_ffq2; set &dat.;where &varr1. ne . and &bio. ne . and &bio_b2. ne .; run;

			%pairwise_week(dataset=&dat._icc_blood_ffq2, singlvar=&varr1., multvars=&bio. &bio_b2., out=icc_blood_ffq2);

	%end;

%mend;



%let biolist 	= sft07 mft07 P3 lcn307 P1 ply07 trn07 folate lut bcryp lyco acar bcar rae e02mg ugtoco;
%let fattyacid 	= sft07 mft07 P3 lcn307 P1 ply07 trn07 ;
%let folate 	= folate;
%let carotenoid = lut bcryp lyco acar bcar rae e02mg ugtoco;


%corr95ci_total(cohort=wlvs, dat= analysis5, varr1=q2eppphdi, def=score, varr2=b1ep, biomarker=%str(&fattyacid.));

		data corrci_spear1; 	set corrci_spear; run;
		data corrci_pearson1; 	set corrci_pearson; run;
		data icc_blood1; 		set icc_blood_ffq2; run;

%corr95ci_total(cohort=wlvs, dat= analysis2, varr1=q2eppphdi, def=score, varr2=b1ep, biomarker=%str(&folate.));

		data corrci_spear2; 	set corrci_spear; run;
		data corrci_pearson2; 	set corrci_pearson; run;
		data icc_blood2; 		set icc_blood_ffq2; run;

%corr95ci_total(cohort=wlvs, dat= analysis4, varr1=q2eppphdi, def=score, varr2=b1ep, biomarker=%str(&carotenoid.));

		data corrci_spear3; 	set corrci_spear; run;
		data corrci_pearson3; 	set corrci_pearson; run;
		data icc_blood3; 		set icc_blood_ffq2; run;

/*combine*/
		data corrci_spear; 		set corrci_spear1-corrci_spear3; run;
		data corrci_pearson; 	set corrci_pearson1-corrci_pearson3; run;
		data icc_blood; 		set icc_blood1-icc_blood3; 		run;

		proc export data=corrci_spear	outfile= "wlvs_corr_bio_Spearman.xlsx"	dbms=xlsx replace; sheet="Spearman_total_score"; run;
		proc export data=corrci_pearson	outfile= "wlvs_corr_bio_Pearson.xlsx"	dbms=xlsx replace; sheet="Pearson_total_score"; run;
		proc export data=icc_blood	 	outfile= "wlvs_corr_bio_icc.xlsx"	dbms=xlsx replace; sheet="ICC_total_score" ; run;





/****************************************************************************************************************/
/****************************************************************************************************************/
								/*Among non-supplement users*/
/****************************************************************************************************************/
/****************************************************************************************************************/


data analysis2; set analysis2; rename fol98_supp_use= folate_supp_use; run;

%let biolist = lcn307 folate bcar rae e02mg; 

	

%macro corr95ci_supp(cohort,dat, varr1, a,def, varr2, biomarker);

	data &dat._&biomarker.; set &dat.; 
							if  &biomarker._supp_use=1 then delete;	run; /*subgroup to non-users (i.e. remove users)*/


	data corrci_spear corrci_pearson ; stop; run;

	%let count=%sysfunc(countw(&a.));/* Count the number of values in the string */

	%do q = 1 %to &count;/* Loop through the total number of values */
	     %let phd1 =%qscan(&a,&q,%str( ));
		 %let phd 	=%sysfunc(cats(&varr1.,&phd1.));
		 
			/***validity****/
		 
			
			data x1 x2 y1 y2 ; stop; run;


			proc corr data=&dat._&biomarker. outs=x1 Spearman FISHER(biasadj=no);
					  var &phd. &varr2.&biomarker.; run;

			%corrci(data=&dat._&biomarker., corr=x1, out=y1); 
			
			proc corr data=&dat._&biomarker. outp=x2 Pearson FISHER(biasadj=no);
					  var &phd. &varr2.&biomarker.; run;

			%corrci(data=&dat._&biomarker., corr=x2, out=y2);
			
			ods exclude all;/* suppress display to open ODS destinations */
			data y1; length var1 var2 $32 biomarker diet def type $12; set y1; type="spearman"; biomarker="&biomarker."; diet="&phd1."; def="&def."; run;
			data y2; length var1 var2 $32 biomarker diet def type $12; set y2; type="pearson"; biomarker="&biomarker."; diet="&phd1."; def="&def."; run;
			
			data corrci_spear; set corrci_spear y1; run;
			data corrci_pearson; set corrci_pearson y2; run;
			
			ods exclude none;  /* restore normal display of tables */

			

	%end;

	proc export data=corrci_spear	 outfile= "&cohort._corr_bio_Spearman.xlsx"	dbms=xlsx replace; sheet="Supp_Spearman_&biomarker._&def."; run;
	proc export data=corrci_pearson	 outfile= "&cohort._corr_bio_Pearson.xlsx"	dbms=xlsx replace; sheet="Supp_Pearson_&biomarker._&def." ; run;


%mend;


%corr95ci_supp(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=lcn307);
%corr95ci_supp(cohort=wlvs, dat= analysis2, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=folate);
%corr95ci_supp(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=bcar);
%corr95ci_supp(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=rae);
%corr95ci_supp(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdscore.), def=score, varr2=b1ep, biomarker=e02mg);

%corr95ci_supp(cohort=wlvs, dat= analysis5, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=lcn307);
%corr95ci_supp(cohort=wlvs, dat= analysis2, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=folate);
%corr95ci_supp(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=bcar);
%corr95ci_supp(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=rae);
%corr95ci_supp(cohort=wlvs, dat= analysis4, varr1=q2epp, a=%str(&phdgram.), def=gram, varr2=b1ep, biomarker=e02mg);




/*total PHDI*/
%macro corr95ci_supp_total(cohort,dat, varr1, def, varr2, biomarker);

	data bio_supp corrci_spear corrci_pearson icc_blood_ffq2 ; stop; run;
	
	%let count=%sysfunc(countw(&biomarker.));/* Count the number of values in the string */

	%do q = 1 %to &count;/* Loop through the total number of values */
	     %let bio1 =%qscan(&biomarker,&q,%str( ));
		 %let bio1_supp_use = %sysfunc(cats(&bio1.,_supp_use)); 
		 %let bio 			=%sysfunc(cats(&varr2.,&bio1.)); /*concatenate names of varr1 and phd1 into a variable name, use sysfunc to remove space between the two components*/
 		 %let bio_b2		=%sysfunc(cats(b2ep,&bio1.));

		data bio_supp ; set &dat.; 
							if  &bio1_supp_use. = 1 then delete;	run; /*subgroup to non-users (i.e. remove users)*/
							
		/***validity****/
		 		
			data x1 x2 y1 y2 ; stop; run;

			proc corr data=bio_supp outs=x1 Spearman FISHER(biasadj=no);
					  var &varr1. &bio.; run;

			%corrci(data=bio_supp, corr=x1, out=y1);
			
			proc corr data=bio_supp outp=x2 pearson FISHER(biasadj=no);
					  var &varr1. &bio.; run;

			%corrci(data=bio_supp, corr=x2, out=y2);
			
			ods exclude all;/* suppress display to open ODS destinations */
			data y1; length var1 var2 $32 biomarker diet def type $12; set y1; type="spearman"; biomarker="&bio."; diet="&varr1."; def="&def."; run;
			data y2; length var1 var2 $32 biomarker diet def type $12; set y2; type="pearson"; biomarker="&bio."; diet="&varr1."; def="&def."; run;
			
			data corrci_spear; set corrci_spear y1; run;
			data corrci_pearson; set corrci_pearson y2; run;
			ods exclude none;  /* restore normal display of tables */


		/*Deattenuated*/
			data &dat._icc_blood_ffq2; set bio_supp ;where &varr1. ne . and &bio. ne . and &bio_b2. ne .; run;

			%pairwise_week(dataset=&dat._icc_blood_ffq2, singlvar=&varr1., multvars=&bio. &bio_b2., out=icc_blood_ffq2);


	%end;


%mend;



%let biosupp 	= lcn307  folate bcar   rae e02mg ;
%let fa_supp 		= lcn307 ;
%let folate_supp 	= folate;
%let caro_supp 		= bcar rae e02mg ;



%corr95ci_supp_total(cohort=wlvs, dat= analysis5, varr1=q2eppphdi, def=score, varr2=b1ep, biomarker=%str(&fa_supp.));

		data corrci_spear1; set corrci_spear; run;
		data corrci_pearson1; set corrci_pearson; run;
		data icc_blood1; 	set icc_blood_ffq2; run;

%corr95ci_supp_total(cohort=wlvs, dat= analysis2, varr1=q2eppphdi, def=score, varr2=b1ep, biomarker=%str(&folate_supp.));

		data corrci_spear2; set corrci_spear; run;
		data corrci_pearson2; set corrci_pearson; run;
		data icc_blood2; 	set icc_blood_ffq2; run;

%corr95ci_supp_total(cohort=wlvs, dat= analysis4, varr1=q2eppphdi, def=score, varr2=b1ep, biomarker=%str(&caro_supp.));

		data corrci_spear3; set corrci_spear; run;
		data corrci_pearson3; set corrci_pearson; run;
		data icc_blood3; 	set icc_blood_ffq2; run;


		data corrci_spear; set corrci_spear1-corrci_spear3; run;
		data corrci_pearson; set corrci_pearson1-corrci_pearson3; run;
		data icc_blood; 	set icc_blood1-icc_blood3; 		run;

		proc export data=corrci_spear	outfile= "wlvs_corr_bio_Spearman.xlsx"	dbms=xlsx replace; sheet="Supp_Spearman_total_score"; run;
		proc export data=corrci_pearson	outfile= "wlvs_corr_bio_Pearson.xlsx"	dbms=xlsx replace; sheet="Supp_Pearson_total_score"; run;
		proc export data=icc_blood	 	outfile= "wlvs_corr_bio_icc.xlsx"	dbms=xlsx replace; sheet="Supp_ICC_total_score" ; run;

