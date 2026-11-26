

/***************************************************************************


Adapted from the following program by Stephanie Chiuve and Linh Bui

Conversion factors from servings per day to grams per day
&nhs_nutrient/misc/ffq.help 
h86.gramwt
h90.gramwt
h94.gramwt
h98.gramwt
h02.gramwt
h06.gramwt
h10.gramwt



Do not include WEB ONLY questions in dietary score derivation 
**************************************************************************
filename hpstools "&hpfs_sas/hpstools/sasautos";
filename nhstools "&nhs_sas/nhstools/sasautos";
filename channing "&channing_sys/sasautos";
libname  library  "&nhs_sas/formats";
libname readfmt "&hpfs_sas/formats";
options mautosource sasautos=(hpstools nhstools channing);
options  ls=200 ps=78 nocenter date;*/

/*OPTION NOFMTERR;
options mprint mlogic;
filename hpstools "&hpfs_sas/hpstools/sasautos";
filename channing "&channing_sys/sasautos";
libname readfmt "&hpfs_sas/formats";
options mautosource sasautos=(channing hpstools);
options fmtsearch=(readfmt) nofmterr;*/

libname finalffq "&mlvs_data/data_for_analysis/diet_ffq/sas_data/";



/********** Read raw frequency data **************************************/
data ffq1; set finalffq.mlvsffq1_raw; run;
			proc sort data=ffq1 nodupkey  dupout = dups; by id; run;
			
			proc print data = dups; run;



/********** Read nutrient data **************************************/
data ffq1nut;
			set finalffq.mlvsffq1_excl_nts 
			(keep=id 
			calor_fs_ffq1 /*calorie*/
			dprot_fs_ffq1 /*dairy protein*/
			vfat_fs_ffq1 /*vegetable fat*/
			dfat_fs_ffq1 /*dairy fat*/
			trn07_fs_ffq1 /*transfat*/
			addsug_fs_ffq1 /*added sugar*/
			jcesug_fs_ffq1 /*sugar from fruit juice*/
			whgrn_fs_ffq1 /*whole grain, RAW grams -- adjusted below*/); 
			
			proc sort data=ffq1nut nodupkey  dupout = dups_nut;  by id; run;



/********** Read nutrient data **************************************/
data ffq1ant;
			set ffq1nut (keep=id whgrn_fs_ffq1 calor_fs_ffq1);

			/* same zero handling as the 7DDR: log(0) is undefined, so
			   non-consumers get a small positive floor before the log      */
			if whgrn_fs_ffq1 le 0 then log_whgrn_fs_ffq1 = log(0.0001);
			else                       log_whgrn_fs_ffq1 = log(whgrn_fs_ffq1);

			log_calor_fs_ffq1 = log(calor_fs_ffq1);
run;
proc sort data=ffq1ant nodupkey dupout = dups_ant; by id; run;

/* identical call to the 7DDR side: log scale, residual method, base 2500 kcal */
%caladj(data=ffq1ant, logscale=T, outdat=ffq1ant,
        var=log_whgrn_fs_ffq1, adjvar=phd_whgrn_ffq1,
        cal=log_calor_fs_ffq1, basecal=2500);
run;


/********** Convert frequency to serving/day**************************/

data servffq1;
			set ffq1(
			rename =(
			 /*Vegetables*/
			 tom_ffq1		=	tomffq1d
			 tom_j_ffq1		=	tojffq1d				 
			 tom_s_ffq1		=	tosauffq1d
			 salsa_ffq1		=	salsaffq1d
			 st_beans_ffq1	=	sbeanffq1d
			 peas_ffq1		=	peasffq1d
			 broc_ffq1		=	broccffq1d
			 caul_ffq1		=	cauliffq1d
			 cabb_ffq1		=	cabbffq1d
			 brusl_ffq1		=	brussffq1d
			 carrot_r_ffq1	=	rcarffq1d
			 carrot_c_ffq1	=	ccarffq1d
			 corn_ffq1		=	cornffq1d
			 mix_veg_ffq1	=	mixvffq1d
			 swt_pot_ffq1	=	yamffq1d
			 yel_sqs_ffq1	=	osquaffq1d
			 zuke_ffq1		=	eggplffq1d
			 kale_ffq1		=	kaleffq1d
			 spin_raw_ffq1	=	rspinffq1d
			 spin_ckd_ffq1	=	cspinffq1d
			 ice_let_ffq1	=	ilettffq1d
			 rom_let_ffq1	=	rlettffq1d
			 celery_ffq1	=	celffq1d
			 peppers_ffq1	=	grpepffq1d
			 onions_ffq1	=	oniogffq1d
			 onions1_ffq1	=	oniovffq1d

			 /*Fruits*/
			 raisgrp_ffq1	=	raisffq1d
			 prun_ffq1		=	pruneffq1d
			 prun_j_ffq1	=	prunjffq1d /*Prune juice*/
			 ban_ffq1		=	banffq1d
			 cant_ffq1		=	cantffq1d
			 avocado_ffq1	=	avoffq1d
			 apple_ffq1		=	applffq1d
			 a_j_ffq1		=	ajffq1d   /*Apple juice*/
			 orang_ffq1		=	oranffq1d
			 o_j_ffq1		=	ojffq1d   /*Orange juice*/
			 o_j_ca_d_ffq1	=	ojcaffq1d /*Orange juice*/
			 grfrt_ffq1		=	grfrffq1d
			 straw_ffq1		=	strawffq1d
			 blue_ffq1		=	bluebffq1d
			 peaches_ffq1	=	peachffq1d
			 apricot_ffq1	=	apricffq1d
			 oth_f_j_ffq1	=	othjffq1d /*Fruit juice*/

			 /*Beverages*/
			 tea_decaf_ffq1	=	dteaffq1d
			 tea_ffq1		=	teaffq1d
			 decaf_ffq1		=	decafffq1d
			 coff_ffq1		=	coffffq1d
			 coke_ffq1		=	colaffq1d
			 soda_nocaf_ffq1	=	otsugffq1d
			 dietsoda_caf_ffq1	=	lccafffq1d
			 dietsoda_nocaf_ffq1=	lcnocffq1d
			 punch_ffq1		=	punchffq1d
			 h2o_ffq1		=	h2offq1d
			 beer_ffq1		=	beerffq1d
			 beer_lite_ffq1	=	lbeerffq1d
			 r_wine_ffq1	=	rwineffq1d
			 w_wine_ffq1	=	wwineffq1d
			 liq_ffq1		=	liqffq1d

			 /*Soy food*/
			 soymilk_fort_ffq1	=	soyffq1d
			 tofu_ffq1			=	tofuffq1d

			 /*Legumes*/
			 beans_ffq1		=	beanffq1d

			 /*Nuts*/
			 p_bu_ffq1		=	pbutffq1d
			 nuts_ffq1		=	pnutffq1d
			 walnuts_ffq1	=	wnutffq1d
			 oth_nuts_ffq1	=	onutffq1d 
			 /*flax_ffq1		=	fxsdffq1d*/

			 /*Eggs*/
			 eggs_ffq1		=	eggffq1d
			 eggs_omega_ffq1=	eggomffq1d

			/*Red/processed meat*/
			 hotdog_ffq1	=	bfdogffq1d
			 bacon_ffq1		=	baconffq1d
			 bologna_ffq1	=	pmsanffq1d
			 proc_mts_ffq1	=	procmffq1d
			 hamb_ffq1		=	hambffq1d
			 xtrlean_hamburg_ffq1	=	hamblffq1d
			 sand_bf_ham_ffq1		=	bmixffq1d
			 pork_ffq1		=	pmainffq1d
			 beef_ffq1		=	bmainffq1d

			 /*Chicken*/
			 chix_dog_ffq1	=	ctdogffq1d
			 chix_no_sand_ffq1	=	chksaffq1d
			 chix_sk_ffq1	=	chwiffq1d
			 chix_no_ffq1	=	chwoffq1d
			 
			 /*Fish/seafoods*/
			 tuna_ffq1			=	ctunaffq1d
			 fr_fish_kids_ffq1	=	bfshffq1d
			 shrimp_ckd_ffq1	=	shrimffq1d
			 dk_fish_ffq1		=	dkfshffq1d
			 oth_fish_ffq1		=	ofishffq1d

			 /*Liver*/
			 liver_ffq1		=	livbffq1d
			 chix_liver_ffq1=	livcffq1d

			 /*Dairy*/
			 skim_kids_ffq1	=	skimffq1d
			 milk2_ffq1		=	m1or2ffq1d
			 milk_ffq1		=	wholeffq1d
			 cream_ffq1		=	creamffq1d
			 cof_wht_ffq1		=	cofwhffq1d
			 yogurt_frozen_ffq1	=	sherbffq1d
			 ice_cr_ffq1	=	icecrffq1d
			 yog_plain_ffq1	=	plyogffq1d
			 yog_ffq1		=	flyogffq1d
			 cot_ch_ffq1	=	cotchffq1d
			 cr_ch_ffq1		=	crmchffq1d
			 oth_ch_ffq1	=	otchffq1d

			 /*Added sat fat*/
			 bu_ffq1		=	butffq1d
			 margarine_ffq1	=	margffq1d
			 spread_bu_ffq1 =   sbutffq1d

			/*Whole grain*/
			 cold_cer_ffq1	=	cerffq1d
			 oatmeal_bran_ffq1	=	oatffq1d
			 ckd_cer_ffq1	=	ckcerffq1d
			
			 rye_br_ffq1	=	ryebrffq1d
			 dk_br_ffq1		=	dkbrffq1d
 			 br_rice_ffq1	=	briceffq1d
			 oat_bran_ffq1  =   oatbrffq1d
			 bran_ffq1		=	branffq1d
			 tortillas_ffq1	=	tortffq1d
			 popc_ffq1		=	popcffq1d
			 popc_ff_ffq1	=	ffpopffq1d

			/*refined grain*/
			 wh_br_ffq1		=	whbrffq1d /*white bread*/
			 crax_ffq1		=	crackffq1d
			 eng_muff_ffq1	=	englffq1d
			 muff_ffq1		=	muffffq1d
			 pancak_ffq1	=	pcakeffq1d
			
			 wh_rice_ffq1	=	wriceffq1d
			 pasta_ffq1		=	pastaffq1d
			 /*crispix_ffq1	=	crsbrffq1d*/
			 
			 pizza_ffq1		=	pizzaffq1d
			 coox_brn_rf_ffq1	=	coknfffq1d
			 coox_brn_ffq1		=	cokrffq1d
			 coox_brn_home_ffq1	=	cokhffq1d
			 donut_ffq1		=	donutffq1d
			 cakehr_ffq1	=	cakeffq1d
			 pie_comm_ffq1	=	piehrffq1d
			 s_roll_lf_ffq1	=	srolfffq1d
			 s_roll_h_ffq1	=	srolhffq1d
			 s_roll_c_ffq1	=	srolrffq1d
			 pretzel_ffq1	=	pretzffq1d

			 /*Tubers*/
			 ff_pot_ffq1	=	friesffq1d
			 pot_ffq1		=	potffq1d
			 pot_chip_ffq1	=	pchipffq1d


			 /*Sweets*/
			 choc_ffq1		=	mchocffq1d
			 choc_dark_ffq1	=	dchocffq1d
			 candy_nuts_ffq1=	cdywffq1d
			 candy_ffq1		=	cdywoffq1d
			 
			 
			 jam_ffq1		=	jamffq1d
			 
			 
			 /*condiments*/
			 chow_ffq1		=	chowdffq1d
			 catsup_ffq1	=	ketchffq1d
			 mayo_d_ffq1	=	lmayoffq1d
			 mayo_ffq1		=	mayoffq1d

			 /*Added unsat oils*/
			 olive_oil_ffq1	=	ooilffq1d
			 o_v_ffq1		=	dressffq1d

			 /*Artificial sweets*/
			 splenda_ffq1	=	splndffq1d
			 othsweet_ffq1	=	otswtffq1d

				)
			)

			;


			array rawffq1{*}

					/*Vegetables*/
					tomffq1d tojffq1d tosauffq1d salsaffq1d sbeanffq1d peasffq1d broccffq1d cauliffq1d cabbffq1d brussffq1d rcarffq1d ccarffq1d cornffq1d 
					mixvffq1d yamffq1d osquaffq1d eggplffq1d kaleffq1d cspinffq1d rspinffq1d ilettffq1d rlettffq1d celffq1d grpepffq1d oniogffq1d oniovffq1d

					/*Fruit and Fruit juices*/
					raisffq1d pruneffq1d banffq1d cantffq1d avoffq1d applffq1d oranffq1d grfrffq1d strawffq1d bluebffq1d peachffq1d apricffq1d              
					prunjffq1d ajffq1d ojffq1d ojcaffq1d othjffq1d 
					
					/*beverages*/
					colaffq1d otsugffq1d punchffq1d lccafffq1d lcnocffq1d h2offq1d dteaffq1d teaffq1d decafffq1d coffffq1d beerffq1d lbeerffq1d rwineffq1d wwineffq1d liqffq1d      

					/*Soy*/ 
					soyffq1d tofuffq1d 

					/*Legumes*/
					beanffq1d 

					/*Nuts*/
					pbutffq1d pnutffq1d wnutffq1d onutffq1d /*fxsdffq1d     */               
					
					/*red/processed meat*/
					bfdogffq1d ctdogffq1d baconffq1d procmffq1d pmsanffq1d hambffq1d hamblffq1d bmixffq1d pmainffq1d bmainffq1d 

					/*Chicken*/
					chksaffq1d chwiffq1d chwoffq1d /*livbffq1d livcffq1d*/ 

					/*Fish/seafood*/
					bfshffq1d dkfshffq1d ofishffq1d ctunaffq1d shrimffq1d      
 
					/*Dairy*/
					skimffq1d m1or2ffq1d wholeffq1d creamffq1d cofwhffq1d plyogffq1d flyogffq1d sherbffq1d icecrffq1d cotchffq1d crmchffq1d otchffq1d            

					/*Eggs*/
					eggffq1d eggomffq1d    

					/*Sat fat*/
					butffq1d margffq1d  sbutffq1d

					/*Whole grain*/
					cerffq1d oatffq1d ckcerffq1d  ryebrffq1d dkbrffq1d briceffq1d oatbrffq1d branffq1d tortffq1d  popcffq1d ffpopffq1d

					/*Tubers*/
					friesffq1d potffq1d pchipffq1d

					/*Refined grains*/

					whbrffq1d englffq1d muffffq1d crackffq1d /*crsbrffq1d*/ pcakeffq1d  wriceffq1d pastaffq1d  pizzaffq1d       
					coknfffq1d cokhffq1d cokrffq1d /*brwnffq1d*/ donutffq1d cakeffq1d piehrffq1d srolfffq1d srolhffq1d srolrffq1d pretzffq1d 

					/*added unsat oils*/
					ooilffq1d dressffq1d 

					/*sweets and condiments*/
					mchocffq1d dchocffq1d cdywffq1d cdywoffq1d  
					jamffq1d  chowdffq1d ketchffq1d lmayoffq1d mayoffq1d splndffq1d otswtffq1d;

		

			array servffq1{*}

					/*Vegetables*/
					tom_sffq1 toj_sffq1 tosau_sffq1 salsa_sffq1 sbean_sffq1 peas_sffq1 brocc_sffq1 cauli_sffq1 cabb_sffq1 bruss_sffq1 rcar_sffq1 ccar_sffq1 corn_sffq1 
					mixv_sffq1 yam_sffq1 osqua_sffq1 eggpl_sffq1 kale_sffq1 cspin_sffq1 rspin_sffq1 ilett_sffq1 rlett_sffq1 cel_sffq1 grpep_sffq1 oniog_sffq1 oniov_sffq1

					/*Fruit and Fruit juices*/
					rais_sffq1 prune_sffq1 ban_sffq1 cant_sffq1 avo_sffq1 appl_sffq1 oran_sffq1 grfr_sffq1 straw_sffq1 blueb_sffq1 peach_sffq1 apric_sffq1              
					prunj_sffq1 aj_sffq1 oj_sffq1 ojca_sffq1 othj_sffq1 

					/*beverages*/
					cola_sffq1 otsug_sffq1 punch_sffq1 lccaf_sffq1 lcnoc_sffq1 h2o_sffq1 dtea_sffq1 tea_sffq1 decaf_sffq1 coff_sffq1 beer_sffq1 lbeer_sffq1 rwine_sffq1 wwine_sffq1 liq_sffq1      

					/*Soy*/
					soy_sffq1 tofu_sffq1 
					/*Legumes*/
					bean_sffq1 

					/*Nut*/
					pbut_sffq1 pnut_sffq1 wnut_sffq1 onut_sffq1 /*fxsd_sffq1     */              

					/*red/processed meat*/
					bfdog_sffq1 ctdog_sffq1 bacon_sffq1 procm_sffq1 pmsan_sffq1 hamb_sffq1 hambl_sffq1 bmix_sffq1 pmain_sffq1 bmain_sffq1 

					/*Chicken*/
					chksa_sffq1 chwi_sffq1 chwo_sffq1 /*livb_sffq1 livc_sffq1*/ 

					/*Fish/seafood*/
					bfsh_sffq1 dkfsh_sffq1 ofish_sffq1 ctuna_sffq1 shrim_sffq1 

					/*Dairy*/ 
					skim_sffq1 m1or2_sffq1 whole_sffq1 cream_sffq1 cofwh_sffq1 plyog_sffq1 flyog_sffq1 sherb_sffq1 icecr_sffq1  cotch_sffq1 crmch_sffq1 otch_sffq1            

					/*Eggs*/
					egg_sffq1 eggom_sffq1

					/*Sat fat*/ 
					but_sffq1 marg_sffq1 sbut_sffq1

					/*Whole grain*/
					cer_sffq1 oat_sffq1 ckcer_sffq1 ryebr_sffq1 dkbr_sffq1 brice_sffq1 oatbr_sffq1 bran_sffq1 tort_sffq1 popc_sffq1 ffpop_sffq1 

					/*Tubers*/ 
					fries_sffq1 pot_sffq1 pchip_sffq1

					/*Refined grains*/
					whbr_sffq1 engl_sffq1 muff_sffq1 crack_sffq1 /*crsbr_sffq1*/ pcake_sffq1   wrice_sffq1 pasta_sffq1   pizza_sffq1  
					coknf_sffq1 cokh_sffq1 cokr_sffq1 /*brwn_sffq1*/ donut_sffq1 cake_sffq1 piehr_sffq1 srolf_sffq1 srolh_sffq1 srolr_sffq1 pretz_sffq1
 

					/*added unsat oils*/
					ooil_sffq1 dress_sffq1

					/*sweets and condiments*/
					
					mchoc_sffq1 dchoc_sffq1 cdyw_sffq1 cdywo_sffq1            
					jam_sffq1    chowd_sffq1 ketch_sffq1 lmayo_sffq1 mayo_sffq1  splnd_sffq1 otswt_sffq1;



			do i=1 to DIM(rawffq1);
				 if rawffq1(i)=0 then servffq1(i)=0;
			else if rawffq1(i)=1 then servffq1(i)=0.07;
			else if rawffq1(i)=2 then servffq1(i)=0.14;
			else if rawffq1(i)=3 then servffq1(i)=0.43;
			else if rawffq1(i)=4 then servffq1(i)=0.79;
			else if rawffq1(i)=5 then servffq1(i)=1;
			else if rawffq1(i)=6 then servffq1(i)=2.5;
			else if rawffq1(i)=7 then servffq1(i)=4.5;
			else if rawffq1(i)=8 then servffq1(i)=6;
			else if rawffq1(i) in (9,.) then servffq1(i)=.;
			end;

				 if livbffq1d=1 then livb_sffq1=0;
			else if livbffq1d=2 then livb_sffq1=0.06;
			else if livbffq1d=3 then livb_sffq1=0.03;
			else if livbffq1d=4 then livb_sffq1=0.08;
			else if livbffq1d=5 then livb_sffq1=0.14;
			else if livbffq1d in (6,.) then livb_sffq1=.;

				 if livcffq1d=1 then livc_sffq1=0;
			else if livcffq1d=2 then livc_sffq1=0.06;
			else if livcffq1d=3 then livc_sffq1=0.03;
			else if livcffq1d=4 then livc_sffq1=0.08;
			else if livcffq1d=5 then livc_sffq1=0.14;
			else if livcffq1d in (6,.) then livc_sffq1=.;

			*celery;
			cel_sffq1=cel_sffq1*0.33;
			*mushroom;
			*onion as a garnish; 
			oniog_sffq1=oniog_sffq1*0.33;
			*peanut butter;
			pbut_sffq1 = pbut_sffq1/2;
			*pork as a main dish;
			pmain_sffq1 = pmain_sffq1*(5/3);
			*beef as a main dish;
			bmain_sffq1 = bmain_sffq1*(5/3);

			run;




data servffq1;
			set servffq1;

			label 
			id		=	"Participant ID number"
			tom_sffq1		=	"Tomatoes (2 slices)"
			toj_sffq1		=	"Tomato juice (small glass)"
			tosau_sffq1	=	"Tomato sauce (1/2 cup)"
			salsa_sffq1	=	"Salsa, picante or taco sauce (1/4 cup)"
			sbean_sffq1	=	"String beans (1/2 cup)"
			peas_sffq1	=	"Peas or lima beans (1/2 cup)"
			brocc_sffq1	=	"Broccoli (1/2 cup)"
			cauli_sffq1	=	"Cauliflower (1/2 cup)"
			cabb_sffq1	=	"Cabbage or coleslaw (1/2 cup)"
			bruss_sffq1	=	"Brussels sprouts (1/2 cup)"
			rcar_sffq1	=	"Carrots, raw (1/2 carrot or 2-4 sticks)"
			ccar_sffq1	=	"Carrots, cooked (1/2 cup) or juice (2-3 oz)"
			corn_sffq1	=	"Corn (1 ear or 1/2 cup)"
			mixv_sffq1	=	"Mixed vegetables (1/2 cup)"
			yam_sffq1		=	"Yams or sweet potatoes (1/2 cup)"
			osqua_sffq1	=	"Winter squash, orange (1/2 cup)"
			eggpl_sffq1	=	"Eggplant, zucchini or other summer squash (1/2 cup)"
			kale_sffq1	=	"Kale, mustard green or chard (1/2 cup)"
			rspin_sffq1	=	"Spinach, raw (serving)"
			cspin_sffq1	=	"Spinach, cooked (1/2 cup)"
			ilett_sffq1	=	"Iceberg or head lettuce (serving)"
			rlett_sffq1	=	"Romaine or leaf lettuce (serving)"
			cel_sffq1		=	"Celery (2-3 sticks)"
			grpep_sffq1	=	"Green, yellow or red peppers (3 slices)"
			oniog_sffq1	=	"Onion as a garnish (1 slice)"
			oniov_sffq1	=	"Onion as a vegetable (1/2 cup)"
			rais_sffq1	=	"Raisins (1oz or small pack) or grapes (1/2 cup)"
			prune_sffq1	=	"Prunes or dried plums (6 fruit or 1/4 cup)"
			prunj_sffq1	=	"Prunes juice (small glass)"
			ban_sffq1		=	"Bananas (1)"
			cant_sffq1	=	"Cantaloupe (1/4)"
			avo_sffq1		=	"Avocado (1/2 fruit or 1/2 cup)"
			appl_sffq1	=	"Fresh apples or pears (1)"
			aj_sffq1		=	"Apple juice or cider (small glass)"
			oran_sffq1	=	"Oranges (1)"
			oj_sffq1		=	"Orange juice, not calcium fortified (small glass)"
			ojca_sffq1	=	"Orange juice, calcium fortified (small glass)"
			grfr_sffq1	=	"Grapefruit (1/2) or juice (small glass)"
			straw_sffq1	=	"Strawberries (1/2 cup fresh, frozen or canned)"
			blueb_sffq1	=	"Blueberries (1/2 cup fresh, frozen or canned)"
			peach_sffq1	=	"Peaches or plums (1 fresh, 1/2 cup canned)"
			apric_sffq1	=	"Apricots (1 fresh, 1/2 cup canned or 5 dried)"
			othj_sffq1	=	"Other fruit juices (small glass)"
			dtea_sffq1	=	"Herbal or decaf tea (8 oz)"
			tea_sffq1		=	"Tea with caffeine (8 oz)"
			decaf_sffq1	=	"Decaffeinated coffee (8 oz)"
			coff_sffq1	=	"Coffee (8 oz)"
			cola_sffq1	=	"Carbonated beverage with sugar, with caffeine (1 glass, bottle or can)"
			otsug_sffq1	=	"Carbonated beverage with sugar, caffeine-free (1 glass, bottle or can)"
			lccaf_sffq1	=	"Carbonated beverage low-calorie, with caffeine (1 glass, bottle or can)"
			lcnoc_sffq1	=	"Carbonated beverage low-calorie, caffeine-free (1 glass, bottle or can)"
			punch_sffq1	=	"Non-carbonated beverage, punch, lemonade, sugared iced tea or other (1 glass)"
			h2o_sffq1		=	"Plain or carbonated Water (1 cup or glass)"
			beer_sffq1	=	"Beer (1 glass, bottle or can)"
			lbeer_sffq1	=	"Light beer (1 glass, bottle or can)"
			rwine_sffq1	=	"Red wine (5 oz)"
			wwine_sffq1	=	"White wine (5 oz)"
			liq_sffq1		=	"Liquor (1 drink or shot)"
			soy_sffq1		=	"Soy milk (8 oz)"
			tofu_sffq1	=	"Tofu, soybeans or other soy protein"
			bean_sffq1	=	"Beans or lentils (1/2 cup)"
			pbut_sffq1	=	"Peanut butter (1 Tbs)"
			pnut_sffq1	=	"Peanuts (1 oz)"
			wnut_sffq1	=	"Walnuts (1 oz)"
			onut_sffq1 	=	"Other Nuts (1 oz)"
			/*fxsd_sffq1  =   "Flaxseed (1 Tbs)" newly added*/
			egg_sffq1		=	"Eggs (1)"
			eggom_sffq1	=	"Omega fortified including yolk (1)"
			bfdog_sffq1	=	"Hot dogs, beef or pork (1)"
			ctdog_sffq1	=	"Chicken or turkey hot dogs (1)"
			chksa_sffq1	=	"Chicken/Turkey Sandw/Frozen Dinner"
			chwi_sffq1	=	"Chicken or turkey, with skin (3 oz)"
			chwo_sffq1	=	"Chicken or turkey, without skin (3 oz)"
			bacon_sffq1	=	"Bacon (2 slices)"
			pmsan_sffq1	=	"Salami, Bologna, or other processed meat sandwiches"
			procm_sffq1	=	"Other processed meats (2 oz or 2 small links)"
			hamb_sffq1	=	"Hamburger, regular (1 patty)"
			hambl_sffq1	=	"Hamburger, lean or extra lean (1 patty)"
			bmix_sffq1	=	"Beef pork lamb sandwich or mixed dish"
			pmain_sffq1	=	"Pork as a main dish (4-6 oz)"
			bmain_sffq1	=	"Beef or lamb as a main dish (4-6 oz)"

			ctuna_sffq1	=	"Canned tuna (2-3 oz)"
			bfsh_sffq1	=	"Breaded fish cakes, pieces or sticks (1 serving)"
			shrim_sffq1	=	"Shrimp, Lobster, Scallops as main dish"
			dkfsh_sffq1	=	"Dark meat fish (3-5 oz)"
			ofish_sffq1	=	"Other fish (3-5 oz)"

			livb_sffq1	=	"Beef, calf or pork liver (4 oz)"
			livc_sffq1	=	"Chicken or turkey liver (1 oz)"

			skim_sffq1	=	"Skim milk (8 oz)"
			m1or2_sffq1	=	"1% or 2% milk (8 oz)"
			whole_sffq1	=	"Whole milk (8 oz)"
			cream_sffq1	=	"Cream (1 Tbs)"
			cofwh_sffq1	=	"Non-dairy coffee whitener (1 Tbs)"
			sherb_sffq1	=	"Sherbet, frozen yogurt or non-fat ice cream (1 cup)"
			icecr_sffq1	=	"Ice cream (1 cup)"
			but_sffq1		=	"Butter (pat)"
			marg_sffq1	=	"Margarine (pat)"
			sbut_sffq1  =   "Spreadable Butter"
			plyog_sffq1	=	"Yogurt, low-carb, plain, or artificially sweetened (1 cup)"
			flyog_sffq1	=	"Yogurt, other sweetened (1 cup)"
			cotch_sffq1	=	"Cottage or ricotta cheese (1/2 cup)"
			crmch_sffq1	=	"Cream cheese (1 oz)"
			otch_sffq1	=	"Other cheese (1 slice or 1 oz)"
			cer_sffq1		=	"Cold breakfast cereal (1 cup)"
			oat_sffq1		=	"Cooked oatmeal or oat bran (1 cup)"
			ckcer_sffq1	=	"Other cooked breakfast cereal (1 cup)"
			whbr_sffq1	=	"White bread (1 slice)"
			ryebr_sffq1	=	"Rye/Pumpernickel (1 slice)"
			dkbr_sffq1	=	"Whole wheat/Oat/Other Grain (1 slice)"
			crack_sffq1	=	"Crackers (6)"
			engl_sffq1	=	"English muffins, bagels or rolls (1)"
			muff_sffq1	=	"Muffins or biscuits (1)"
			pcake_sffq1	=	"Pancakes or waffles (2 pieces)"
			brice_sffq1	=	"Brown rice (1 cup)"
			wrice_sffq1	=	"White rice (1 cup)"
			pasta_sffq1	=	"Pasta (1 cup)"
			/*crsbr_sffq1	=	"Crispbreads (1 slice)"*/
			tort_sffq1	=	"Tortillas (1)"
			fries_sffq1	=	"French fried potatoes (6 oz)"
			pot_sffq1		=	"Potatoes, baked, boiled or mashed (1 cup)"
			pchip_sffq1	=	"Potato or corn chips (1 oz)"
			pizza_sffq1	=	"Pizza (2 slices)"
			mchoc_sffq1	=	"Chocolate (bar or packet), milk"
			dchoc_sffq1	=	"Chocolate, dark"
			cdyw_sffq1	=	"Candy bars"
			cdywo_sffq1	=	"Candy withoutChocolate (1 oz)"
			coknf_sffq1	=	"Cookies, fat free or reduced (1)"
			cokr_sffq1	=	"Cookies, ready-made (1)"
			cokh_sffq1	=	"Cookies, home-baked (1)"
			/*brwn_sffq1	=	"Brownies (1)"*/
			donut_sffq1	=	"Doughnuts (1)"
			cake_sffq1	=	"Cake, homemade or ready-made (1 slice)"
			piehr_sffq1	=	"Pie, home-baked or bought (1 slice)"
			srolf_sffq1	=	"Sweet roll/Coffee Cake, fat free or reduced fat (1 serving)"
			srolh_sffq1	=	"Sweet roll/Coffee Cake, homemade (1 serving)"
			srolr_sffq1	=	"Sweet roll/Coffee Cake, readymade (1 serving)"
			jam_sffq1		=	"Jams, jellies, preserves, honey (1 Tbs)"
			popc_sffq1	=	"Popcorn, regular (3 cup)"
			ffpop_sffq1	=	"Popcorn, fat Free (3 cup)"
			oatbr_sffq1	=	"Oat Bran (1 Tbs)"
			bran_sffq1	=	"Other Bran (1 Tbs)"
			pretz_sffq1	=	"Pretzels (small packet or serving)"
			chowd_sffq1	=	"Chowder or cream soup (1 cup)"
			ketch_sffq1	=	"Ketchup or red chilis sauce (1 Tbs)"
			lmayo_sffq1	=	"Low fat mayonnaise (1 Tbs)"
			mayo_sffq1	=	"Regular mayonnaise (1 Tbs)"
			ooil_sffq1	=	"Olive oil added to food (1 Tbs)"
			dress_sffq1	=	"Salad dressing (1-2 Tbs)"
			splnd_sffq1	=	"Splenda (1 packet)"
			otswt_sffq1	=	"Other Artificial Sweetener (1 packet)";
			run;


			proc sort data=servffq1 nodupkey  dupout = dups; by id; run;


/*treat . as 0 (non-user) - Per email conversation with Walter on July 17, 2019: 
From Walter: Basically, the large majority of blanks were non-use, and treating them as zero was the best way to calculate nutrients 
(we tried some imputation methods that were not really better).  So, I think that is the best way to go for calculating the AHEI.    
The exception to this would be if we are doing an analysis on a specific food or a few foods (eg red meat or SSBs)
in that case we usually delete those with missing data for those items to minimize misclassification without losing very many participants*/

			data servffq1;set servffq1;array Nums[*] _numeric_;do i = 1 to dim(Nums);if Nums[i] = . then Nums[i] = 0;end;drop i;run;


/***********************************************************/
/*            convert ser/day to g/day                     */
/***********************************************************/

data phdi_ffq1;
			merge servffq1 ffq1nut(in=a) ffq1ant;
			by id;if a ;if first.id; 

				/* French Fries */
				fries_sffq1_g = fries_sffq1*170; /* French fried potatoes (6 oz) */


				/* Potatoes, baked, boiled */
				pot_sffq1_g = pot_sffq1*177; /* Potatoes, baked, boiled or mashed (1 cup) */

				/* Potato chips or corn/tortilla chips */
				pchip_sffq1_g = pchip_sffq1*28; /* Potato or corn chips (1 oz) */

				/* Tomatoes */
				tom_sffq1_g = tom_sffq1*40;  /* Tomatoes (2 slices) */

				/* Tomato juice or V-8 juice */
				toj_sffq1_g = toj_sffq1*182; /* Tomato juice (small glass) */

				/* Tomato sauce */
				tosau_sffq1_g = tosau_sffq1*128; /* Tomato sauce (1/2 cup) */

				/* Salsa, picante or taco sauce */
				salsa_sffq1_g = salsa_sffq1*64; /* Salsa, picante or taco sauce (1/4 cup) */

				/* String beans */
				sbean_sffq1_g = sbean_sffq1 *68; /* String beans (1/2 cup) */

				/* Peas or lima beans */
				peas_sffq1_g = peas_sffq1*81; /* Peas or lima beans (1/2 cup) */

				/* Broccoli */ 
				brocc_sffq1_g = brocc_sffq1*78; /* Broccoli (1/2 cup) */

				/* Cauliflower */
				cauli_sffq1_g = cauli_sffq1*62; /* Cauliflower (1/2 cup) */

				/* Coleslaw, cabbage */
				cabb_sffq1_g = cabb_sffq1*70; /* Cabbage or coleslaw (1/2 cup) */

				/* Brussels sprouts */ 
				bruss_sffq1_g = bruss_sffq1*78; /* Brussels sprouts (1/2 cup) */

				/* Carrots, raw */
				rcar_sffq1_g = rcar_sffq1*36; /* Carrots, raw (1/2 carrot or 2-4 sticks)   */

				/* Carrots, cooked */
				ccar_sffq1_g = ccar_sffq1*78; /* Carrots, cooked (1/2 cup) or juice (2-3 oz) */

				/* Corn */
				corn_sffq1_g = corn_sffq1*82; /* Corn (1 ear or 1/2 cup) */

				/* Mixed or stir fry vegetables */
				mixv_sffq1_g = mixv_sffq1*91; /* Mixed vegetables (1/2 cup) */

				/* Yams or sweet potatoes */
				yam_sffq1_g = yam_sffq1*110;  /* Yams or sweet potatoes (1/2 cup) */

				/* Winter Squash */
				osqua_sffq1_g = osqua_sffq1*102;  /* Winter squash, orange (1/2 cup) */

				/* Eggplant, zucchini or other summer squash */
				eggpl_sffq1_g = eggpl_sffq1*90;  /* Eggplant, zucchini or other summer squash (1/2 cup) */

				/* Kale, mustard greens or chard */
				kale_sffq1_g = kale_sffq1*68;  /* Kale, mustard green or chard (1/2 cup) */

				/* Spinach, raw */
				rspin_sffq1_g = rspin_sffq1*30;  /* Spinach, raw (serving) */

				/* Spinach, cooked */
				cspin_sffq1_g = cspin_sffq1*90;  /* Spinach, cooked (1/2 cup) */

				/* Iceberg or head lettuce */
				ilett_sffq1_g = ilett_sffq1*89;  /* Iceberg or head lettuce (serving) */

				/* Romaine or leaf lettuce */
				rlett_sffq1_g = rlett_sffq1*85;  /* Romaine or leaf lettuce (serving) */

				/* Celery */
				cel_sffq1_g = cel_sffq1*20;  /* Celery (2-3 sticks) */

				/* Peppers: green, yellow or red */
				grpep_sffq1_g = grpep_sffq1*20;  /* Green, yellow or red peppers (2 rings or 1/4 small) */


				/* Onions as a cooked vegetable or rings */
				oniov_sffq1_g = oniov_sffq1*58;   /* Onion as a vegetable (1/2 cup) */

				/* Onions as ganish */ /*not used for PHDI as AHEI*/

				/* Raisins or grapes */
				rais_sffq1_g = rais_sffq1*58;  /* Raisins (1 oz or small pack) or grapes (1/2 cup) */

				/* Prunes or dried plums */
				prune_sffq1_g = prune_sffq1*59;   /* Prunes or dried plums (6 fruit or 1/4 cup) */

				/* Bananas */
				ban_sffq1_g = ban_sffq1*118;  /* Bananas (1) */

				/* Cantaloupe */ 
				cant_sffq1_g = cant_sffq1*138;  /* Cantaloupe (1/4) */

				/* Avocado */
				avo_sffq1_g = avo_sffq1*100;  /* Avocado (1/2 fruit or 1/2 cup) */

				/* Fresh apples or pears */
				appl_sffq1_g = appl_sffq1*181; /* Fresh apples or pears (1) */



				/* Oranges */
				oran_sffq1_g = oran_sffq1*131;  /* Oranges (1) */

				/* Grapefruit */
				grfr_sffq1_g = grfr_sffq1*128;  /* Grapefruit (1/2) or juice (small glass) */

				/* Strawberries, fresh, frozen or canned */
				straw_sffq1_g = straw_sffq1*76;  /* Strawberries (1/2 cup fresh, frozen or canned) */

				/* Blueberries, fresh, frozen or canned */
				blueb_sffq1_g = blueb_sffq1*74;  /* Blueberries (1/2 cup fresh, frozen or canned) */

				/* Peaches, apricots or plums, fresh or canned */     
				peach_sffq1_g = peach_sffq1*117;  /* Peaches or plums (1 fresh, 1/2 cup canned)  */        


				apric_sffq1_g = apric_sffq1*39;  /* Apricots  (1 fresh, 1/2 cup canned or 5 dried) */


				/* Hot dogs */
				bfdog_sffq1_g = bfdog_sffq1*46;  /* Hot dogs, beef or pork (1) */

				ctdog_sffq1_g = ctdog_sffq1*51;  /* Chicken or turkey hot dogs (1) */

				/* Bacon */
				bacon_sffq1_g = bacon_sffq1*16; /* Bacon (2 slices) */

				/* Salami, Bologna, Processed meat sandwiches */
				pmsan_sffq1_g = pmsan_sffq1*56; /* Salami, Bologna, or other processed meat sandwiches */

				/* Other processed meats */
				procm_sffq1_g = procm_sffq1*54; /* Other processed meats (2 oz or 2 small links) */

				/* Hamburgers */
				hamb_sffq1_g = hamb_sffq1*85; /* Hamburger, regular (1 patty) */ 

				hambl_sffq1_g = hambl_sffq1*85;  /* Hamburger, lean or extra lean (1 patty) */

				/* Beef, pork, or lamb as a sandwich or mixed dish */
				bmix_sffq1_g = bmix_sffq1*85; /* Beef pork lamb sandwich or mixed dish */

				/* Beef, pork, or lamb as main dish */ /* was adjusted by 5/3 in serving/day data */
				pmain_sffq1_g = pmain_sffq1*(3/5)*141;  /* Pork as a main dish (4-6 oz) */

				/* Beef, pork, or lamb as main dish */ /* was adjusted by 5/3 in serving/day data */
				bmain_sffq1_g = bmain_sffq1*(3/5)*140;  /* Beef or lamb as a main dish (4-6 oz) */

				/* Chicken/turkey sandwich or frozen dinner */
				chksa_sffq1_g = chksa_sffq1*85;  /* Chicken/Turkey Sandw/Frozen Dinner */

				/* Other chicken or turkey, with skin -including ground */
				/* was adjusted by 5/3 to standardize the serving size to 3oz for:
				NHS: 1980, 1984, 1986, 1990, 1994
				NHS2: 1991 and 1995 */

				chwi_sffq1_g = chwi_sffq1*85;   /* Chicken or turkey, with skin (3 oz) */


				/* Other chicken or turkey, without skin */
				chwo_sffq1_g = chwo_sffq1*85;   /* Chicken or turkey, without skin (3 oz) */


				/* Eggs */
				egg_sffq1_g = egg_sffq1*50; /* Eggs (1) */ 
				eggom_sffq1_g = eggom_sffq1*50; /* Omega fortified including yolk (1) */



				/* Canned tuna fish */
				ctuna_sffq1_g = ctuna_sffq1*99;  /* Canned tuna (2-3 oz) */

				/* Breaded fish cakes, pieces, or fish sticks */
				bfsh_sffq1_g = bfsh_sffq1*91;  /* Breaded fish cakes, pieces or sticks (1 serving) */

				/* Shellfish e.g., shrimp, lobster, scallops, clams as main dish */
				shrim_sffq1_g = shrim_sffq1*85;  /* Shrimp, Lobster, Scallops as main dish */

				/* Dark meat fish, e.g., tuna steak, mackerel, salmon, sardines, bluefish, swordfish */
				dkfsh_sffq1_g = dkfsh_sffq1*113; /* Dark meat fish (3-5 oz) */

				/*Other fish, e.g., cod, haddock, halibut */
				ofish_sffq1_g = ofish_sffq1*113; /* Other fish (3-5 oz) */

				/* Peanut butter */ /* was adjusted by 0.5 in serving/day data */
				pbut_sffq1_g = pbut_sffq1*2*16;  /* Peanut butter (1 Tbs) */

				/* Peanuts */
				pnut_sffq1_g = pnut_sffq1*28;  /* Peanuts (1 oz) */

				/* Walnuts */
				wnut_sffq1_g = wnut_sffq1*28;  /* Walnuts (1 oz) */

				/* Other nuts */
				onut_sffq1_g = onut_sffq1*28;  /* Other Nuts (1 oz) */

				/* Seeds */
				/*fxsd_sffq1_g = fxsd_sffq1*7;   Flaxseed (1 Tbs) */

				/* Beans or lentils, baked, dried or soup */
				bean_sffq1_g = bean_sffq1*116;  /* Beans or lentils (1/2 cup) */

				/* soy milk */
				soy_sffq1_g = soy_sffq1*240;  /* Soy milk (8 oz) */

				/* Tofu, soy burger, soybeans, miso or other soy protein */
				tofu_sffq1_g = tofu_sffq1*95;  /* Tofu, soybeans or other soy protein */



				/***********************************************************/
				/*                      food groups                        */
				/***********************************************************/

				/*Vegetables: 
				Tomatoes 
				Tomato juice or V-8 juice 
				Tomato sauce 
				Salsa
				String beans 
				Peas or lima beans 
				Broccoli 
				Cauliflower 
				Cabbage or coleslaw 
				Brussels sprouts 
				Carrots(raw or cooked)
				Corn 
				Mixed or stir fry vegetables 
				Yams or sweet potatoes 
				Winter Squash
				Eggplant, zucchini or other summer squash 
				Kale, mustard greens or chard 
				Spinach(raw or cooked)
				Iceberg or head lettuce 
				Romaine or leaf lettuce 
				Celery 
				Peppers(green, yellow or red) 
				Onions as a cooked vegetable or rings 
				Beets - not greens 
				Mushrooms, fresh, cooked, or canned 
				Alfalfa sprouts 
				Sauerkraut */

				phd_veg_ffq1=sum(tom_sffq1_g, toj_sffq1_g, tosau_sffq1_g, salsa_sffq1_g, sbean_sffq1_g, peas_sffq1_g, brocc_sffq1_g, cauli_sffq1_g, cabb_sffq1_g, bruss_sffq1_g, rcar_sffq1_g, ccar_sffq1_g, corn_sffq1_g, mixv_sffq1_g, yam_sffq1_g, osqua_sffq1_g, eggpl_sffq1_g, kale_sffq1_g, rspin_sffq1_g, cspin_sffq1_g, ilett_sffq1_g, rlett_sffq1_g, cel_sffq1_g, grpep_sffq1_g, oniov_sffq1_g);

				/*Starchy Vegetables:
				French fried potatoes (6 oz)
				Potatoes, baked, boiled or mashed (1 cup)
				Potato or corn chips (1 oz) */
				phd_stch_ffq1=sum(0,fries_sffq1_g, pot_sffq1_g, pchip_sffq1_g);


				/*Fruits:
				Raisins or grapes
				Prunes or dried plums 
				Bananas 
				Cantaloupe 
				Avocado 
				Fresh apples or pears 
				Applesauce 
				Tangerines, clementines, mandarin oranges 
				Oranges 
				Grapefruit 
				Strawberries(fresh, frozen or canned)
				Blueberries(fresh, frozen or canned)
				Peaches, plums or apricots(fresh or canned)
				Peaches, plums or apricots(fresh or canned)
				Watermelon
				Figs
				Lemons
				Canned peaches or apricots
				Canned pears
				Other canned fruit
				Dried Cranberries
				Mixed dried fruit
				Other fruits*/

				phd_frt_ffq1=sum(rais_sffq1_g, prune_sffq1_g, ban_sffq1_g, cant_sffq1_g, avo_sffq1_g, appl_sffq1_g, oran_sffq1_g, grfr_sffq1_g, straw_sffq1_g, blueb_sffq1_g, peach_sffq1_g, apric_sffq1_g);

				/* Dairy foods:
				Skim milk
				1 or 2 % milk
				Whole milk
				Cream, e.g., coffee, sour 
				Ice cream, frozen yogurt, sherbet, sorbet or low-fat ice cream 
				Yogurt
				Sour cream
				Cheese
				Dairy coffee drink */

				/* = total milk equivalent = total dairy protein *100/3.28
				Ref: According to the ingredient table of 100 gr whole milk of USDA in this link
				https://fdc.nal.usda.gov/fdc-app.html#/food-details/1097512/nutrients
				there are about 3.28 g of protein. Therefore, roughly, total dairy protein*(100/3.28) = total milk equivalents in gram */

				phd_dai_ffq1=dprot_fs_ffq1*100/3.28 ;

				/*Red and processed meat:
				Hot dogs(beef)
				Hot dogs(chicken or turkey)
				Bacon
				Processed meat
				Hamburgers (regular or lean)
				Beef, pork, or lamb as a sandwich or mixed dish
				Beef, pork, or lamb as main dish*/

				phd_rmt_ffq1=sum(bfdog_sffq1_g, ctdog_sffq1_g, bacon_sffq1_g, pmsan_sffq1_g, procm_sffq1_g, hamb_sffq1_g, hambl_sffq1_g, bmix_sffq1_g, pmain_sffq1_g, bmain_sffq1_g);

				/*Poultry:
				Chicken/turkey sandwich or frozen dinner
				Other chicken or turkey, with skin -including ground
				Other chicken or turkey, without skin */

				phd_plt_ffq1=sum(chksa_sffq1_g, chwi_sffq1_g, chwo_sffq1_g);

				/*Eggs:
				Whole Eggs
				Egg white
				Omega fortified including yolk*/

				phd_egg_ffq1=sum(egg_sffq1_g, eggom_sffq1_g);

				/*Fish/Shellfish:
				Canned tuna fish
				Breaded fish cakes, pieces, or fish sticks
				Shellfish e.g., shrimp, lobster, scallops, clams as main dish
				Dark meat fish, e.g., tuna steak, mackerel, salmon, sardines, bluefish, swordfish
				Other fish, e.g., cod, haddock, halibut*/

				phd_fsh_ffq1=sum(ctuna_sffq1_g, bfsh_sffq1_g, shrim_sffq1_g, dkfsh_sffq1_g, ofish_sffq1_g);

				/*Nuts 
				Peanut butter
				Peanuts
				Walnuts
				Other nuts
				*/

				phd_nut_ffq1=sum(pbut_sffq1_g, pnut_sffq1_g, wnut_sffq1_g, onut_sffq1_g/*, fxsd_sffq1_g*/);

				/*Legumes: 
				Beans or lentils, baked, dried or soup
				Hummus */

				phd_lgm_ffq1=sum(bean_sffq1_g);

				/* Soy: 
				Soy milk
				Tofu, soy burger, soybeans, miso or other soy protein */

				phd_soy_ffq1=sum(soy_sffq1_g, tofu_sffq1_g);

				/*Added unsat fat excluding transfat: total added unsaturated fat = total vegetable fat - total transfat
				Olive oil added to food (1 Tbs)
				Salad dressing (1-2 Tbs) */

				phd_unsat_ffq1	=100*(vfat_fs_ffq1 - trn07_fs_ffq1)*9/calor_fs_ffq1;

				/*Added sat fat and transfat: total added sat fat = dairy fat + total transfat
				Butter (pat)
				Spreadable Butter (pat)
				Margarine (pat) */

				phd_sat_ffq1=100*sum(dfat_fs_ffq1, trn07_fs_ffq1)*9/calor_fs_ffq1;

				/*added sugar from all sweeteners and from fruit juice */

				phd_addsu_ffq1 =100*sum(addsug_fs_ffq1,jcesug_fs_ffq1)*4/calor_fs_ffq1;



				/***********************************************************/
				/*                      assign scores                      */
				/***********************************************************/

				/*Whole grains: best >= 90 g for men. worst = 0 g*/
				phd_whgrn_ffq1 = whgrn_fs_ffq1;

				array phd_whgrna {*} phd_whgrn_ffq1;
				array phd_whgrnIa {*} phd_whgrnI_ffq1;

				do i=1 to dim(phd_whgrna);

				if phd_whgrna(i)=. then phd_whgrnIa(i)=.;
				else if phd_whgrna(i) eq 0 then phd_whgrnIa(i)=0;
				else if phd_whgrna(i) gt 0 then do;
					phd_whgrnIa(i) = phd_whgrna(i)/(90/10);
					end;
					
				if (phd_whgrnIa(i) ne . and phd_whgrnIa(i) le 0) then phd_whgrnIa(i)  = 0;
				else if phd_whgrnIa(i) ge 10 then phd_whgrnIa(i) = 10;

				end;


				/*Starchy vegetables: best <= 50 g. worst >=200 g*/

				array phd_stcha {*}  phd_stch_ffq1;
				array phd_stchIa {*} phd_stchI_ffq1;

				do i=1 to dim(phd_stcha);

				if phd_stcha(i)=. then phd_stchIa(i)=.;
				else if phd_stcha(i) le 50 then phd_stchIa(i)=10;
				else if phd_stcha(i) gt 50 then do;
					phd_stchIa(i) = (200 - phd_stcha(i))/((200-50)/10);
					end;
					
				if (phd_stchIa(i) ne . and phd_stchIa(i) le 0) then phd_stchIa(i)  = 0;
				else if phd_stchIa(i) ge 10 then phd_stchIa(i) = 10;

				end;


				/*Total vegetables: BEST = 300+ WORST = 0*/

				array phd_vega {*} phd_veg_ffq1;
				array phd_vegIa {*} phd_vegI_ffq1;

				do i=1 to dim(phd_vega);

				if phd_vega(i)=. then phd_vegIa(i)=.;
				else if phd_vega(i) = 0 then phd_vegIa(i)=0;
				else if phd_vega(i) gt 0 then do;
				        phd_vegIa(i) = phd_vega(i)/30;
				        end;

				if (phd_vegIa(i) ne . and phd_vegIa(i) le 0) then phd_vegIa(i)  = 0;        
				else if phd_vegIa(i) ge 10 then phd_vegIa(i) = 10;

				end;


				/*Fruits: BEST = 200+ WORST = 0*/

				array phd_frta {*} phd_frt_ffq1;
				array phd_frtIa {*} phd_frtI_ffq1;

				do i=1 to dim(phd_frta);

				if phd_frta(i)=. then phd_frtIa(i)=.;
				else if phd_frta(i) = 0 then phd_frtIa(i)=0;
				else if phd_frta(i) gt 0 then do;
				        phd_frtIa(i) = phd_frta(i)/20;
				        end;
				        
				if (phd_frtIa(i) ne . and phd_frtIa(i) le 0) then phd_frtIa(i)  = 0;
				else if phd_frtIa(i) ge 10 then phd_frtIa(i) = 10;

				end;


				/*Dairy foods: best<=250 worst >=1000+ */

				array phd_daia {*} phd_dai_ffq1;
				array phd_daiIa {*} phd_daiI_ffq1;

				do i=1 to dim(phd_daia);

				if phd_daia(i)=. then phd_daiIa(i)=.;
				else if phd_daia(i) le 250 then phd_daiIa(i)=10;
				else if phd_daia(i) gt 250 then do;
				        phd_daiIa(i) = (1000-phd_daia(i))/((1000-250)/10);
				        end;
				        
				if (phd_daiIa(i) ne . and phd_daiIa(i) le 0) then phd_daiIa(i)  = 0;
				else if phd_daiIa(i) ge 10 then phd_daiIa(i) = 10;

				end;


				/*RED/PROCESSED MEAT: BEST <= 14 g/d WORST >= 100 g/day */

				array phd_rmta {*} phd_rmt_ffq1;
				array phd_rmtIa {*} phd_rmtI_ffq1;

				do i=1 to dim(phd_rmta);

				if phd_rmta(i)=. then phd_rmtIa(i)=.;
				else if phd_rmta(i) le 14 then phd_rmtIa(i)= 10;
				else if phd_rmta(i) gt 14 then do;
				        phd_rmtIa(i) = (100 - phd_rmta(i))/((100-14)/10);
				        end;
				   
				if (phd_rmtIa(i) ne . and  phd_rmtIa(i) le 0) then phd_rmtIa(i)= 0;
				else if phd_rmtIa(i) ge 10 then phd_rmtIa(i)= 10;

				end;


				/*Poultry: BEST <=29 WORST >=100 */

				array phd_plta {*} phd_plt_ffq1;
				array phd_pltIa {*} phd_pltI_ffq1;

				do i=1 to dim(phd_plta);

				if phd_plta(i)=. then phd_pltIa(i)=.;
				else if phd_plta(i) le 29 then phd_pltIa(i)= 10;
				else if phd_plta(i) gt 29 then do;
				        phd_pltIa(i) = (100 - phd_plta(i))/((100-29)/10);
				        end;
				   
				if (phd_pltIa(i) ne . and  phd_pltIa(i) le 0) then phd_pltIa(i)= 0;
				else if phd_pltIa(i) ge 10 then phd_pltIa(i)= 10;

				end;


				/*Eggs: BEST <=13 WORST >=120 */
				array phd_egga {*} phd_egg_ffq1;
				array phd_eggIa {*} phd_eggI_ffq1;

				do i=1 to dim(phd_egga);

				if phd_egga(i)=. then phd_eggIa(i)=.;
				else if phd_egga(i) le 13 then phd_eggIa(i)= 10;
				else if phd_egga(i) gt 13 then do;
				        phd_eggIa(i) = (120 - phd_egga(i))/((120-13)/10);
				        end;
				   
				if (phd_eggIa(i) ne . and  phd_eggIa(i) le 0) then phd_eggIa(i)= 0;
				else if phd_eggIa(i) ge 10 then phd_eggIa(i)= 10;

				end;


				/*Fish: BEST >=28 gram; WORST 0gr (equal 0) */
				array phd_fsha {*} phd_fsh_ffq1;
				array phd_fshIa {*} phd_fshI_ffq1;

				do i=1 to dim(phd_fsha);

				if phd_fsha(i)=. then phd_fshIa(i)=.;
				else if phd_fsha(i) eq 0 then phd_fshIa(i)= 0;
				else if phd_fsha(i) gt 0 then do;
				        phd_fshIa(i) = (phd_fsha(i)/(28/10));
				        end;
				   
				if (phd_fshIa(i) ne . and  phd_fshIa(i) le 0) then phd_fshIa(i)= 0;
				else if phd_fshIa(i) ge 10 then phd_fshIa(i)= 10;

				end;


				/*Nuts: BEST >=50 WORST = 0*/

				array phd_nuta {*} phd_nut_ffq1;
				array phd_nutIa {*} phd_nutI_ffq1;

				do i=1 to dim(phd_nuta);

				if phd_nuta(i)=. then phd_nutIa(i)=.;
				else if phd_nuta(i) eq 0 then phd_nutIa(i)=0;
				else if phd_nuta(i) gt 0 then do;
					phd_nutIa(i) = (phd_nuta(i)/5);
					end;

				if (phd_nutIa(i) ne . and phd_nutIa(i) le 0) then phd_nutIa(i) = 0;
				else if phd_nutIa(i) ge 10 then phd_nutIa(i) = 10;

				end;


				/*Legumes: BEST = >100 WORST = 0*/
				array phd_lgma {*} phd_lgm_ffq1;
				array phd_lgmIa {*} phd_lgmI_ffq1;

				do i=1 to dim(phd_lgma);

				if phd_lgma(i)=. then phd_lgmIa(i)=.;
				else if phd_lgma(i) eq 0 then phd_lgmIa(i)=0;
				else if phd_lgma(i) gt 0 then do;
					phd_lgmIa(i) = (phd_lgma(i)/20); /* scale to max 5 points */
					end;

				if (phd_lgmIa(i) ne . and phd_lgmIa(i) le 0) then phd_lgmIa(i) = 0;
				else if phd_lgmIa(i) ge 5 then phd_lgmIa(i) = 5; /* scale to max 5 points */

				end;


				/*Soy: BEST = >50 WORST = 0*/
				array phd_soya {*} phd_soy_ffq1;
				array phd_soyIa {*} phd_soyI_ffq1;

				do i=1 to dim(phd_soya);

				if phd_soya(i)=. then phd_soyIa(i)=.;
				else if phd_soya(i) eq 0 then phd_soyIa(i)=0;
				else if phd_soya(i) gt 0 then do;
					phd_soyIa(i) = (phd_soya(i)/10); /* scale to max 5 points */
					end;

				if (phd_soyIa(i) ne . and phd_soyIa(i) le 0) then phd_soyIa(i) = 0;
				else if phd_soyIa(i) ge 5 then phd_soyIa(i) = 5; /* scale to max 5 points */

				end;


				/*added unsaturated fat: Best: >=21% Worst: <=3.5% */

				array phd_unsata {*} phd_unsat_ffq1;
				array phd_unsatIa {*} phd_unsatI_ffq1;

				do i=1 to dim(phd_unsata);

				if phd_unsata(i)=. then phd_unsatIa(i)=.;
				else if phd_unsata(i) le 3.5 then phd_unsatIa(i) = 0;
				else if phd_unsata(i) gt 3.5 then do;
					phd_unsatIa(i) = (phd_unsata(i)-3.5)/((21-3.5)/10);
					end;
					
				if (phd_unsatIa(i) ne . and phd_unsatIa(i) le 0) then phd_unsatIa(i)=0;
				else if phd_unsatIa(i) ge 10 then phd_unsatIa(i)=10;

				end;


				/*added saturated fat and transfat: Best: 0% Worst: >=10% */
				array phd_sata {*} phd_sat_ffq1;
				array phd_satIa {*} phd_satI_ffq1;

				do i=1 to dim(phd_sata);

				if phd_sata(i)=. then phd_satIa(i)=.;
				else if phd_sata(i) = 0 then phd_satIa(i) = 10;
				else if phd_sata(i) gt 0 then do;
					phd_satIa(i) = (10- phd_sata(i))/1;
					end;
					
				if (phd_satIa(i) ne . and phd_satIa(i) le 0) then phd_satIa(i)=0;
				else if phd_satIa(i) ge 10 then phd_satIa(i)=10;

				end;


				/* added sugar + fruit juice: BEST <= 5% WORST >= 25% */

				array phd_addsua {*} phd_addsu_ffq1;
				array phd_addsuIa {*} phd_addsuI_ffq1;

				do i=1 to dim(phd_addsua);

				if phd_addsua(i)=. then phd_addsuIa(i)=.;
				else if phd_addsua(i) le 5 then phd_addsuIa(i) = 10;
				else if phd_addsua(i) gt 5 then do;
					phd_addsuIa(i) = (25 - phd_addsua(i))/((25-5)/10);
					end;

				if (phd_addsuIa(i) ne . and phd_addsuIa(i) le 0) then phd_addsuIa(i)  = 0;	
				else if phd_addsuIa(i) ge 10 then phd_addsuIa(i) = 10;

				end;

				/***********************************************************************************/
				/*                               PHDI score                                         */
				/***********************************************************************************/
				phd_ffq1=sum(phd_whgrnI_ffq1, phd_stchI_ffq1, phd_vegI_ffq1, phd_frtI_ffq1, phd_daiI_ffq1, phd_rmtI_ffq1, phd_pltI_ffq1, phd_eggI_ffq1, phd_fshI_ffq1, phd_nutI_ffq1, phd_lgmI_ffq1, phd_soyI_ffq1, phd_unsatI_ffq1, phd_satI_ffq1, phd_addsuI_ffq1);
				phdi_ffq1=phd_ffq1;
				run;

proc means  data=phdi_ffq1 N Nmiss mean std min p5 p10 p25 p50 p75 p90 p95 max; 
			var fries_sffq1_g  pot_sffq1_g  pchip_sffq1_g phd_stch_ffq1 phd_stchI_ffq1 ;run;
				
data phdi_ffq1; 
			set phdi_ffq1; 
			keep id
			phd_whgrn_ffq1 phd_stch_ffq1 phd_veg_ffq1 phd_frt_ffq1 phd_dai_ffq1 phd_rmt_ffq1 phd_plt_ffq1 phd_egg_ffq1 phd_fsh_ffq1 phd_nut_ffq1 phd_lgm_ffq1 phd_soy_ffq1 phd_unsat_ffq1 phd_sat_ffq1 phd_addsu_ffq1
			phd_whgrnI_ffq1 phd_stchI_ffq1 phd_vegI_ffq1 phd_frtI_ffq1 phd_daiI_ffq1 phd_rmtI_ffq1 phd_pltI_ffq1 phd_eggI_ffq1 phd_fshI_ffq1 phd_nutI_ffq1 phd_lgmI_ffq1 phd_soyI_ffq1 phd_unsatI_ffq1 phd_satI_ffq1 phd_addsuI_ffq1 
			phd_ffq1 phdi_ffq1; run;

proc sort data=phdi_ffq1 out=phdi_ffq1 nodupkey dupout=dups; by id; run;
proc means data=phdi_ffq1 n nmiss mean std min p5 p10 p25 median p75 p90 p95 max maxdec=3; run;
