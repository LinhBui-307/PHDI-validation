

/*Notice the difference from Men LVS's code: PHDI and AHEI scoring for Whole grains: best >= 75 g for women*/


/********** Read raw frequency data **************************************/
data ffq2; set finalffq.wlvsffq2_raw; run;
			proc sort data=ffq2 nodupkey  dupout = dups; by id; run;
			proc print data = dups; run;



/********** Read nutrient data **************************************/
data ffq2nut;
			set finalffq.wlvsffq2_excl_nts 
			(keep=id 
			calor_fs_ffq2 /*calorie*/
			dprot_fs_ffq2 /*dairy protein*/
			vfat_fs_ffq2 /*vegetable fat*/
			dfat_fs_ffq2 /*dairy fat*/
			trn07_fs_ffq2 /*transfat*/
			addsug_fs_ffq2 /*added sugar*/
			jcesug_fs_ffq2 /*sugar from fruit juice*/); 
			
			proc sort data=ffq2nut nodupkey  dupout = dups;  by id; run;



/********** Read nutrient data **************************************/
/* ==========================================================================
 *  REVISED: energy-adjust whole grain here, to 2500 kcal, exactly as the
 *  7DDR side does.  Previously this read a_whgrn_fs_ffq2 -- the "antilog"
 *  variable, already residual-adjusted upstream but to an unknown base energy.
 *  In MLVS that base turned out to differ, leaving the two sides on scales
 *  about 27% apart while the same 75 g cut-point was applied to both.
 *
 *  CHECK FIRST: proc contents data=finalffq.wlvsffq2_excl_nts; run;
 *  -- confirm the raw variable is whgrn_fs_ffq2.
 *  NOTE: %caladj comes from the channing autocall library, whose filename /
 *  options statements are inside the comment block at the top of this program.
 *  If run standalone, uncomment them or %caladj will not resolve.
 * ========================================================================== */
data ffq2ant;
			set finalffq.wlvsffq2_excl_nts (keep=id whgrn_fs_ffq2 calor_fs_ffq2);

			if whgrn_fs_ffq2 le 0 then log_whgrn_fs_ffq2 = log(0.0001);
			else                            log_whgrn_fs_ffq2 = log(whgrn_fs_ffq2);
			log_calor_fs_ffq2 = log(calor_fs_ffq2);
run;
proc sort data=ffq2ant nodupkey dupout = dups_ant2; by id; run;

%caladj(data=ffq2ant, logscale=T, outdat=ffq2ant,
        var=log_whgrn_fs_ffq2, adjvar=phd_whgrn_ffq2,
        cal=log_calor_fs_ffq2, basecal=2500);
run;

/********** Convert frequency to serving/day**************************/

data servffq2;
			set ffq2(
			rename =(
			 /*Vegetables*/
			 tom_ffq2	=	tomffq2d
			 tom_j_ffq2	=	tojffq2d				 
			 tom_s_ffq2	=	tosauffq2d
			 salsa_ffq2	=	salsaffq2d
			 st_beans_ffq2	=	sbeanffq2d
			 peas_ffq2	=	peasffq2d
			 broc_ffq2	=	broccffq2d
			 caul_ffq2	=	cauliffq2d
			 cabb_ffq2	=	cabbffq2d
			 brusl_ffq2	=	brussffq2d
			 carrot_r_ffq2	=	rcarffq2d
			 carrot_c_ffq2	=	ccarffq2d
			 corn_ffq2		=	cornffq2d
			 mix_veg_ffq2	=	mixvffq2d
			 swt_pot_ffq2	=	yamffq2d
			 yel_sqs_ffq2	=	osquaffq2d
			 zuke_ffq2		=	eggplffq2d
			 kale_ffq2		=	kaleffq2d
			 spin_raw_ffq2	=	rspinffq2d
			 spin_ckd_ffq2	=	cspinffq2d
			 ice_let_ffq2	=	ilettffq2d
			 rom_let_ffq2	=	rlettffq2d
			 celery_ffq2	=	celffq2d
			 peppers_ffq2	=	grpepffq2d
			 onions_ffq2	=	oniogffq2d
			 onions1_ffq2	=	oniovffq2d

			 /*Fruits*/
			 raisgrp_ffq2	=	raisffq2d
			 prun_ffq2		=	pruneffq2d
			 prun_j_ffq2	=	prunjffq2d /*Prune juice*/
			 ban_ffq2		=	banffq2d
			 cant_ffq2		=	cantffq2d
			 avocado_ffq2	=	avoffq2d
			 apple_ffq2		=	applffq2d
			 a_j_ffq2		=	ajffq2d   /*Apple juice*/
			 orang_ffq2		=	oranffq2d
			 o_j_ffq2		=	ojffq2d   /*Orange juice*/
			 o_j_ca_d_ffq2	=	ojcaffq2d /*Orange juice with Ca and D*/
			 grfrt_ffq2		=	grfrffq2d
			 straw_ffq2		=	strawffq2d
			 blue_ffq2		=	bluebffq2d
			 peaches_ffq2	=	peachffq2d
			 apricot_ffq2	=	apricffq2d
			 oth_f_j_ffq2	=	othjffq2d /*Fruit juice*/

			 /*Beverages*/
			 tea_decaf_ffq2	=	dteaffq2d
			 tea_ffq2	=	teaffq2d
			 decaf_ffq2	=	decafffq2d
			 coff_ffq2	=	coffffq2d
			 coke_ffq2	=	colaffq2d
			 soda_nocaf_ffq2	=	otsugffq2d
			 dietsoda_caf_ffq2	=	lccafffq2d
			 dietsoda_nocaf_ffq2=	lcnocffq2d
			 punch_ffq2	=	punchffq2d
			 h2o_ffq2	=	h2offq2d
			 beer_ffq2	=	beerffq2d
			 beer_lite_ffq2	=	lbeerffq2d
			 r_wine_ffq2	=	rwineffq2d
			 w_wine_ffq2	=	wwineffq2d
			 liq_ffq2		=	liqffq2d

			 /*Soy food*/
			 soymilk_fort_ffq2	=	soyffq2d
			 tofu_ffq2			=	tofuffq2d

			 /*Legumes*/
			 beans_ffq2	=	beanffq2d

			 /*Nuts*/
			 p_bu_ffq2	=	pbutffq2d
			 nuts_ffq2	=	pnutffq2d
			 walnuts_ffq2	=	wnutffq2d
			 oth_nuts_ffq2	=	onutffq2d 
			 /*flax_ffq2		=	fxsdffq2d*/

			 /*Eggs*/
			 eggs_ffq2		=	eggffq2d
			 eggs_omega_ffq2=	eggomffq2d

			/*Red/processed meat*/
			 hotdog_ffq2	=	bfdogffq2d
			 bacon_ffq2		=	baconffq2d
			 bologna_ffq2	=	pmsanffq2d
			 proc_mts_ffq2	=	procmffq2d
			 hamb_ffq2		=	hambffq2d
			 xtrlean_hamburg_ffq2	=	hamblffq2d
			 sand_bf_ham_ffq2		=	bmixffq2d
			 pork_ffq2	=	pmainffq2d
			 beef_ffq2	=	bmainffq2d

			 /*Chicken*/
			 chix_dog_ffq2	=	ctdogffq2d
			 chix_no_sand_ffq2	=	chksaffq2d
			 chix_sk_ffq2	=	chwiffq2d
			 chix_no_ffq2	=	chwoffq2d
			 
			 /*Fish/seafoods*/
			 tuna_ffq2			=	ctunaffq2d
			 fr_fish_kids_ffq2	=	bfshffq2d
			 shrimp_ckd_ffq2	=	shrimffq2d
			 dk_fish_ffq2		=	dkfshffq2d
			 oth_fish_ffq2		=	ofishffq2d

			 /*Liver*/
			 liver_ffq2		=	livbffq2d
			 chix_liver_ffq2=	livcffq2d

			 /*Dairy*/
			 skim_kids_ffq2	=	skimffq2d
			 milk2_ffq2	=	m1or2ffq2d
			 milk_ffq2	=	wholeffq2d
			 cream_ffq2	=	creamffq2d
			 cof_wht_ffq2		=	cofwhffq2d
			 yogurt_frozen_ffq2	=	sherbffq2d
			 ice_cr_ffq2	=	icecrffq2d
			 yog_plain_ffq2	=	plyogffq2d
			 yog_ffq2		=	flyogffq2d
			 cot_ch_ffq2	=	cotchffq2d
			 cr_ch_ffq2		=	crmchffq2d
			 oth_ch_ffq2	=	otchffq2d

			 /*Added sat fat*/
			 bu_ffq2		=	butffq2d
			 margarine_ffq2	=	margffq2d
			 spread_bu_ffq2 =   sbutffq2d

			/*Whole grain*/
			 cold_cer_ffq2	=	cerffq2d
			 oatmeal_bran_ffq2	=	oatffq2d
			 ckd_cer_ffq2	=	ckcerffq2d
			 
			 rye_br_ffq2	=	ryebrffq2d
			 dk_br_ffq2		=	dkbrffq2d
 			 br_rice_ffq2	=	briceffq2d
			 oat_bran_ffq2  =   oatbrffq2d
			 bran_ffq2		=	branffq2d
			 tortillas_ffq2	=	tortffq2d
			 popc_ffq2		=	popcffq2d
			 popc_ff_ffq2	=	ffpopffq2d

			/*refined grain*/
			 wh_br_ffq2		=	whbrffq2d /*white bread*/
			 crax_ffq2		=	crackffq2d
			 eng_muff_ffq2	=	englffq2d
			 muff_ffq2		=	muffffq2d
			 pancak_ffq2	=	pcakeffq2d
			
			 wh_rice_ffq2	=	wriceffq2d
			 pasta_ffq2		=	pastaffq2d
			 /*crispix_ffq2	=	crsbrffq2d*/
			 
			 pizza_ffq2		=	pizzaffq2d
			 coox_brn_rf_ffq2	=	coknfffq2d
			 coox_brn_ffq2		=	cokrffq2d
			 coox_brn_home_ffq2	=	cokhffq2d
			 donut_ffq2		=	donutffq2d
			 cakehr_ffq2	=	cakeffq2d
			 pie_comm_ffq2	=	piehrffq2d
			 s_roll_lf_ffq2	=	srolfffq2d
			 s_roll_h_ffq2	=	srolhffq2d
			 s_roll_c_ffq2	=	srolrffq2d
			 pretzel_ffq2	=	pretzffq2d

			 /*Tubers*/
			 ff_pot_ffq2	=	friesffq2d
			 pot_ffq2		=	potffq2d
			 pot_chip_ffq2	=	pchipffq2d


			 /*Sweets*/
			 choc_ffq2		=	mchocffq2d
			 choc_dark_ffq2	=	dchocffq2d
			 candy_nuts_ffq2=	cdywffq2d
			 candy_ffq2		=	cdywoffq2d
			 
			 jam_ffq2		=	jamffq2d
			 
			 
			 /*condiments*/
			 chow_ffq2		=	chowdffq2d
			 catsup_ffq2	=	ketchffq2d
			 mayo_d_ffq2	=	lmayoffq2d
			 mayo_ffq2		=	mayoffq2d

			 /*Added unsat oils*/
			 olive_oil_ffq2	=	ooilffq2d
			 o_v_ffq2		=	dressffq2d

			 /*Artificial sweets*/
			 splenda_ffq2	=	splndffq2d
			 othsweet_ffq2	=	otswtffq2d

				)
			)

			;


			array rawffq2{*}

					/*Vegetables*/
					tomffq2d tojffq2d tosauffq2d salsaffq2d sbeanffq2d peasffq2d broccffq2d cauliffq2d cabbffq2d brussffq2d rcarffq2d ccarffq2d cornffq2d 
					mixvffq2d yamffq2d osquaffq2d eggplffq2d kaleffq2d cspinffq2d rspinffq2d ilettffq2d rlettffq2d celffq2d grpepffq2d oniogffq2d oniovffq2d

					/*Fruit and Fruit juices*/
					raisffq2d pruneffq2d banffq2d cantffq2d avoffq2d applffq2d oranffq2d grfrffq2d strawffq2d bluebffq2d peachffq2d apricffq2d              
					prunjffq2d ajffq2d ojffq2d ojcaffq2d othjffq2d 
					
					/*beverages*/
					colaffq2d otsugffq2d punchffq2d lccafffq2d lcnocffq2d h2offq2d dteaffq2d teaffq2d decafffq2d coffffq2d beerffq2d lbeerffq2d rwineffq2d wwineffq2d liqffq2d      

					/*Soy*/ 
					soyffq2d tofuffq2d 

					/*Legumes*/
					beanffq2d 

					/*Nuts*/
					pbutffq2d pnutffq2d wnutffq2d onutffq2d /*fxsdffq2d     */               
					
					/*red/processed meat*/
					bfdogffq2d ctdogffq2d baconffq2d procmffq2d pmsanffq2d hambffq2d hamblffq2d bmixffq2d pmainffq2d bmainffq2d 

					/*Chicken*/
					chksaffq2d chwiffq2d chwoffq2d /*livbffq2d livcffq2d*/ 

					/*Fish/seafood*/
					bfshffq2d dkfshffq2d ofishffq2d ctunaffq2d shrimffq2d      
 
					/*Dairy*/
					skimffq2d m1or2ffq2d wholeffq2d creamffq2d cofwhffq2d plyogffq2d flyogffq2d sherbffq2d icecrffq2d cotchffq2d crmchffq2d otchffq2d            

					/*Eggs*/
					eggffq2d eggomffq2d    

					/*Sat fat*/
					butffq2d margffq2d  sbutffq2d

					/*Whole grain*/
					cerffq2d oatffq2d ckcerffq2d  ryebrffq2d dkbrffq2d briceffq2d oatbrffq2d branffq2d tortffq2d popcffq2d ffpopffq2d

					/*Tubers*/
					friesffq2d potffq2d pchipffq2d

					/*Refined grains*/

					whbrffq2d englffq2d muffffq2d crackffq2d /*crsbrffq2d*/ pcakeffq2d  wriceffq2d pastaffq2d   pizzaffq2d       
					coknfffq2d cokhffq2d cokrffq2d /*brwnffq2d*/ donutffq2d cakeffq2d piehrffq2d srolfffq2d srolhffq2d srolrffq2d pretzffq2d 

					/*added unsat oils*/
					ooilffq2d dressffq2d 

					/*sweets and condiments*/
					mchocffq2d dchocffq2d cdywffq2d cdywoffq2d  
					jamffq2d  chowdffq2d ketchffq2d lmayoffq2d mayoffq2d splndffq2d otswtffq2d;

		

			array servffq2{*}

					/*Vegetables*/
					tom_sffq2 toj_sffq2 tosau_sffq2 salsa_sffq2 sbean_sffq2 peas_sffq2 brocc_sffq2 cauli_sffq2 cabb_sffq2 bruss_sffq2 rcar_sffq2 ccar_sffq2 corn_sffq2 
					mixv_sffq2 yam_sffq2 osqua_sffq2 eggpl_sffq2 kale_sffq2 cspin_sffq2 rspin_sffq2 ilett_sffq2 rlett_sffq2 cel_sffq2 grpep_sffq2 oniog_sffq2 oniov_sffq2

					/*Fruit and Fruit juices*/
					rais_sffq2 prune_sffq2 ban_sffq2 cant_sffq2 avo_sffq2 appl_sffq2 oran_sffq2 grfr_sffq2 straw_sffq2 blueb_sffq2 peach_sffq2 apric_sffq2              
					prunj_sffq2 aj_sffq2 oj_sffq2 ojca_sffq2 othj_sffq2 

					/*beverages*/
					cola_sffq2 otsug_sffq2 punch_sffq2 lccaf_sffq2 lcnoc_sffq2 h2o_sffq2 dtea_sffq2 tea_sffq2 decaf_sffq2 coff_sffq2 beer_sffq2 lbeer_sffq2 rwine_sffq2 wwine_sffq2 liq_sffq2      

					/*Soy*/
					soy_sffq2 tofu_sffq2 
					/*Legumes*/
					bean_sffq2 

					/*Nut*/
					pbut_sffq2 pnut_sffq2 wnut_sffq2 onut_sffq2 /*fxsd_sffq2  */                 

					/*red/processed meat*/
					bfdog_sffq2 ctdog_sffq2 bacon_sffq2 procm_sffq2 pmsan_sffq2 hamb_sffq2 hambl_sffq2 bmix_sffq2 pmain_sffq2 bmain_sffq2 

					/*Chicken*/
					chksa_sffq2 chwi_sffq2 chwo_sffq2 /*livb_sffq2 livc_sffq2*/ 

					/*Fish/seafood*/
					bfsh_sffq2 dkfsh_sffq2 ofish_sffq2 ctuna_sffq2 shrim_sffq2 

					/*Dairy*/ 
					skim_sffq2 m1or2_sffq2 whole_sffq2 cream_sffq2 cofwh_sffq2 plyog_sffq2 flyog_sffq2 sherb_sffq2 icecr_sffq2  cotch_sffq2 crmch_sffq2 otch_sffq2            

					/*Eggs*/
					egg_sffq2 eggom_sffq2

					/*Sat fat*/ 
					but_sffq2 marg_sffq2 sbut_sffq2

					/*Whole grain*/
					cer_sffq2 oat_sffq2 ckcer_sffq2  ryebr_sffq2 dkbr_sffq2 brice_sffq2 oatbr_sffq2 bran_sffq2 tort_sffq2 popc_sffq2 ffpop_sffq2


					/*Tubers*/ 
					fries_sffq2 pot_sffq2 pchip_sffq2

					/*Refined grains*/
					whbr_sffq2 engl_sffq2 muff_sffq2 crack_sffq2 /*crsbr_sffq2*/ pcake_sffq2  wrice_sffq2 pasta_sffq2   pizza_sffq2  
					coknf_sffq2 cokh_sffq2 cokr_sffq2 /*brwn_sffq2*/ donut_sffq2 cake_sffq2 piehr_sffq2 srolf_sffq2 srolh_sffq2 srolr_sffq2 pretz_sffq2
 

					/*added unsat oils*/
					ooil_sffq2 dress_sffq2

					/*sweets and condiments*/
					
					mchoc_sffq2 dchoc_sffq2 cdyw_sffq2 cdywo_sffq2            
					jam_sffq2    chowd_sffq2 ketch_sffq2 lmayo_sffq2 mayo_sffq2  splnd_sffq2 otswt_sffq2;



			do i=1 to DIM(rawffq2);
				 if rawffq2(i)=0 then servffq2(i)=0;
			else if rawffq2(i)=1 then servffq2(i)=0.07;
			else if rawffq2(i)=2 then servffq2(i)=0.14;
			else if rawffq2(i)=3 then servffq2(i)=0.43;
			else if rawffq2(i)=4 then servffq2(i)=0.79;
			else if rawffq2(i)=5 then servffq2(i)=1;
			else if rawffq2(i)=6 then servffq2(i)=2.5;
			else if rawffq2(i)=7 then servffq2(i)=4.5;
			else if rawffq2(i)=8 then servffq2(i)=6;
			else if rawffq2(i) in (9,.) then servffq2(i)=.;
			end;

				 if livbffq2d=1 then livb_sffq2=0;
			else if livbffq2d=2 then livb_sffq2=0.06;
			else if livbffq2d=3 then livb_sffq2=0.03;
			else if livbffq2d=4 then livb_sffq2=0.08;
			else if livbffq2d=5 then livb_sffq2=0.14;
			else if livbffq2d in (6,.) then livb_sffq2=.;

				 if livcffq2d=1 then livc_sffq2=0;
			else if livcffq2d=2 then livc_sffq2=0.06;
			else if livcffq2d=3 then livc_sffq2=0.03;
			else if livcffq2d=4 then livc_sffq2=0.08;
			else if livcffq2d=5 then livc_sffq2=0.14;
			else if livcffq2d in (6,.) then livc_sffq2=.;

			*celery;
			cel_sffq2=cel_sffq2*0.33;
			*mushroom;
			*onion as a garnish; 
			oniog_sffq2=oniog_sffq2*0.33;
			*peanut butter;
			pbut_sffq2 = pbut_sffq2/2;
			*pork as a main dish;
			pmain_sffq2 = pmain_sffq2*(5/3);
			*beef as a main dish;
			bmain_sffq2 = bmain_sffq2*(5/3);

			run;




data servffq2;
			set servffq2;

			label 
			id		=	"Participant ID number"
			tom_sffq2		=	"Tomatoes (2 slices)"
			toj_sffq2		=	"Tomato juice (small glass)"
			tosau_sffq2	=	"Tomato sauce (1/2 cup)"
			salsa_sffq2	=	"Salsa, picante or taco sauce (1/4 cup)"
			sbean_sffq2	=	"String beans (1/2 cup)"
			peas_sffq2	=	"Peas or lima beans (1/2 cup)"
			brocc_sffq2	=	"Broccoli (1/2 cup)"
			cauli_sffq2	=	"Cauliflower (1/2 cup)"
			cabb_sffq2	=	"Cabbage or coleslaw (1/2 cup)"
			bruss_sffq2	=	"Brussels sprouts (1/2 cup)"
			rcar_sffq2	=	"Carrots, raw (1/2 carrot or 2-4 sticks)"
			ccar_sffq2	=	"Carrots, cooked (1/2 cup) or juice (2-3 oz)"
			corn_sffq2	=	"Corn (1 ear or 1/2 cup)"
			mixv_sffq2	=	"Mixed vegetables (1/2 cup)"
			yam_sffq2		=	"Yams or sweet potatoes (1/2 cup)"
			osqua_sffq2	=	"Winter squash, orange (1/2 cup)"
			eggpl_sffq2	=	"Eggplant, zucchini or other summer squash (1/2 cup)"
			kale_sffq2	=	"Kale, mustard green or chard (1/2 cup)"
			rspin_sffq2	=	"Spinach, raw (serving)"
			cspin_sffq2	=	"Spinach, cooked (1/2 cup)"
			ilett_sffq2	=	"Iceberg or head lettuce (serving)"
			rlett_sffq2	=	"Romaine or leaf lettuce (serving)"
			cel_sffq2		=	"Celery (2-3 sticks)"
			grpep_sffq2	=	"Green, yellow or red peppers (3 slices)"
			oniog_sffq2	=	"Onion as a garnish (1 slice)"
			oniov_sffq2	=	"Onion as a vegetable (1/2 cup)"
			rais_sffq2	=	"Raisins (1oz or small pack) or grapes (1/2 cup)"
			prune_sffq2	=	"Prunes or dried plums (6 fruit or 1/4 cup)"
			prunj_sffq2	=	"Prunes juice (small glass)"
			ban_sffq2		=	"Bananas (1)"
			cant_sffq2	=	"Cantaloupe (1/4)"
			avo_sffq2		=	"Avocado (1/2 fruit or 1/2 cup)"
			appl_sffq2	=	"Fresh apples or pears (1)"
			aj_sffq2		=	"Apple juice or cider (small glass)"
			oran_sffq2	=	"Oranges (1)"
			oj_sffq2		=	"Orange juice, not calcium fortified (small glass)"
			ojca_sffq2	=	"Orange juice, calcium fortified (small glass)"
			grfr_sffq2	=	"Grapefruit (1/2) or juice (small glass)"
			straw_sffq2	=	"Strawberries (1/2 cup fresh, frozen or canned)"
			blueb_sffq2	=	"Blueberries (1/2 cup fresh, frozen or canned)"
			peach_sffq2	=	"Peaches or plums (1 fresh, 1/2 cup canned)"
			apric_sffq2	=	"Apricots (1 fresh, 1/2 cup canned or 5 dried)"
			othj_sffq2	=	"Other fruit juices (small glass)"
			dtea_sffq2	=	"Herbal or decaf tea (8 oz)"
			tea_sffq2		=	"Tea with caffeine (8 oz)"
			decaf_sffq2	=	"Decaffeinated coffee (8 oz)"
			coff_sffq2	=	"Coffee (8 oz)"
			cola_sffq2	=	"Carbonated beverage with sugar, with caffeine (1 glass, bottle or can)"
			otsug_sffq2	=	"Carbonated beverage with sugar, caffeine-free (1 glass, bottle or can)"
			lccaf_sffq2	=	"Carbonated beverage low-calorie, with caffeine (1 glass, bottle or can)"
			lcnoc_sffq2	=	"Carbonated beverage low-calorie, caffeine-free (1 glass, bottle or can)"
			punch_sffq2	=	"Non-carbonated beverage, punch, lemonade, sugared iced tea or other (1 glass)"
			h2o_sffq2		=	"Plain or carbonated Water (1 cup or glass)"
			beer_sffq2	=	"Beer (1 glass, bottle or can)"
			lbeer_sffq2	=	"Light beer (1 glass, bottle or can)"
			rwine_sffq2	=	"Red wine (5 oz)"
			wwine_sffq2	=	"White wine (5 oz)"
			liq_sffq2		=	"Liquor (1 drink or shot)"
			soy_sffq2		=	"Soy milk (8 oz)"
			tofu_sffq2	=	"Tofu, soybeans or other soy protein"
			bean_sffq2	=	"Beans or lentils (1/2 cup)"
			pbut_sffq2	=	"Peanut butter (1 Tbs)"
			pnut_sffq2	=	"Peanuts (1 oz)"
			wnut_sffq2	=	"Walnuts (1 oz)"
			onut_sffq2 	=	"Other Nuts (1 oz)"
			/*fxsd_sffq2  =   "Flaxseed (1 Tbs)" newly added*/
			egg_sffq2		=	"Eggs (1)"
			eggom_sffq2	=	"Omega fortified including yolk (1)"
			bfdog_sffq2	=	"Hot dogs, beef or pork (1)"
			ctdog_sffq2	=	"Chicken or turkey hot dogs (1)"
			chksa_sffq2	=	"Chicken/Turkey Sandw/Frozen Dinner"
			chwi_sffq2	=	"Chicken or turkey, with skin (3 oz)"
			chwo_sffq2	=	"Chicken or turkey, without skin (3 oz)"
			bacon_sffq2	=	"Bacon (2 slices)"
			pmsan_sffq2	=	"Salami, Bologna, or other processed meat sandwiches"
			procm_sffq2	=	"Other processed meats (2 oz or 2 small links)"
			hamb_sffq2	=	"Hamburger, regular (1 patty)"
			hambl_sffq2	=	"Hamburger, lean or extra lean (1 patty)"
			bmix_sffq2	=	"Beef pork lamb sandwich or mixed dish"
			pmain_sffq2	=	"Pork as a main dish (4-6 oz)"
			bmain_sffq2	=	"Beef or lamb as a main dish (4-6 oz)"

			ctuna_sffq2	=	"Canned tuna (2-3 oz)"
			bfsh_sffq2	=	"Breaded fish cakes, pieces or sticks (1 serving)"
			shrim_sffq2	=	"Shrimp, Lobster, Scallops as main dish"
			dkfsh_sffq2	=	"Dark meat fish (3-5 oz)"
			ofish_sffq2	=	"Other fish (3-5 oz)"

			livb_sffq2	=	"Beef, calf or pork liver (4 oz)"
			livc_sffq2	=	"Chicken or turkey liver (1 oz)"
			skim_sffq2	=	"Skim milk (8 oz)"
			m1or2_sffq2	=	"1% or 2% milk (8 oz)"
			whole_sffq2	=	"Whole milk (8 oz)"
			cream_sffq2	=	"Cream (1 Tbs)"
			cofwh_sffq2	=	"Non-dairy coffee whitener (1 Tbs)"
			sherb_sffq2	=	"Sherbet, frozen yogurt or non-fat ice cream (1 cup)"
			icecr_sffq2	=	"Ice cream (1 cup)"
			but_sffq2		=	"Butter (pat)"
			marg_sffq2	=	"Margarine (pat)"
			sbut_sffq2  =   "Spreadable Butter"
			plyog_sffq2	=	"Yogurt, low-carb, plain, or artificially sweetened (1 cup)"
			flyog_sffq2	=	"Yogurt, other sweetened (1 cup)"
			cotch_sffq2	=	"Cottage or ricotta cheese (1/2 cup)"
			crmch_sffq2	=	"Cream cheese (1 oz)"
			otch_sffq2	=	"Other cheese (1 slice or 1 oz)"
			cer_sffq2		=	"Cold breakfast cereal (1 cup)"
			oat_sffq2		=	"Cooked oatmeal or oat bran (1 cup)"
			ckcer_sffq2	=	"Other cooked breakfast cereal (1 cup)"
			whbr_sffq2	=	"White bread (1 slice)"
			ryebr_sffq2	=	"Rye/Pumpernickel (1 slice)"
			dkbr_sffq2	=	"Whole wheat/Oat/Other Grain (1 slice)"
			crack_sffq2	=	"Crackers (6)"
			engl_sffq2	=	"English muffins, bagels or rolls (1)"
			muff_sffq2	=	"Muffins or biscuits (1)"
			pcake_sffq2	=	"Pancakes or waffles (2 pieces)"
			brice_sffq2	=	"Brown rice (1 cup)"
			wrice_sffq2	=	"White rice (1 cup)"
			pasta_sffq2	=	"Pasta (1 cup)"
			/*crsbr_sffq2	=	"Crispbreads (1 slice)"*/
			tort_sffq2	=	"Tortillas (1)"
			fries_sffq2	=	"French fried potatoes (6 oz)"
			pot_sffq2		=	"Potatoes, baked, boiled or mashed (1 cup)"
			pchip_sffq2	=	"Potato or corn chips (1 oz)"
			pizza_sffq2	=	"Pizza (2 slices)"
			mchoc_sffq2	=	"Chocolate (bar or packet), milk"
			dchoc_sffq2	=	"Chocolate, dark"
			cdyw_sffq2	=	"Candy bars"
			cdywo_sffq2	=	"Candy withoutChocolate (1 oz)"
			coknf_sffq2	=	"Cookies, fat free or reduced (1)"
			cokr_sffq2	=	"Cookies, ready-made (1)"
			cokh_sffq2	=	"Cookies, home-baked (1)"
			/*brwn_sffq2	=	"Brownies (1)"*/
			donut_sffq2	=	"Doughnuts (1)"
			cake_sffq2	=	"Cake, homemade or ready-made (1 slice)"
			piehr_sffq2	=	"Pie, home-baked or bought (1 slice)"
			srolf_sffq2	=	"Sweet roll/Coffee Cake, fat free or reduced fat (1 serving)"
			srolh_sffq2	=	"Sweet roll/Coffee Cake, homemade (1 serving)"
			srolr_sffq2	=	"Sweet roll/Coffee Cake, readymade (1 serving)"
			jam_sffq2		=	"Jams, jellies, preserves, honey (1 Tbs)"
			popc_sffq2	=	"Popcorn, regular (3 cup)"
			ffpop_sffq2	=	"Popcorn, fat Free (3 cup)"
			oatbr_sffq2	=	"Oat Bran (1 Tbs)"
			bran_sffq2	=	"Other Bran (1 Tbs)"
			pretz_sffq2	=	"Pretzels (small packet or serving)"
			chowd_sffq2	=	"Chowder or cream soup (1 cup)"
			ketch_sffq2	=	"Ketchup or red chilis sauce (1 Tbs)"
			lmayo_sffq2	=	"Low fat mayonnaise (1 Tbs)"
			mayo_sffq2	=	"Regular mayonnaise (1 Tbs)"
			ooil_sffq2	=	"Olive oil added to food (1 Tbs)"
			dress_sffq2	=	"Salad dressing (1-2 Tbs)"
			splnd_sffq2	=	"Splenda (1 packet)"
			otswt_sffq2	=	"Other Artificial Sweetener (1 packet)";
			run;


			proc sort data=servffq2 nodupkey  dupout = dups; by id; run;



/*treat . as 0 (non-user) - Per email conversation with Walter on July 17, 2019: 
From Walter: Basically, the large majority of blanks were non-use, and treating them as zero was the best way to calculate nutrients 
(we tried some imputation methods that were not really better).  So, I think that is the best way to go for calculating the AHEI.    
The exception to this would be if we are doing an analysis on a specific food or a few foods (eg red meat or SSBs)
in that case we usually delete those with missing data for those items to minimize misclassification without losing very many participants*/

			data servffq2;set servffq2;array Nums[*] _numeric_;do i = 1 to dim(Nums);if Nums[i] = . then Nums[i] = 0;end;drop i;run;


/***********************************************************/
/*            convert ser/day to g/day                     */
/***********************************************************/

data phdi_ffq2;
			merge servffq2 ffq2nut(in=a) ffq2ant;
			by id;if a ;if first.id; 

				/* French Fries */
				fries_sffq2_g = fries_sffq2*170; /* French fried potatoes (6 oz) */


				/* Potatoes, baked, boiled */
				pot_sffq2_g = pot_sffq2*177; /* Potatoes, baked, boiled or mashed (1 cup) */

				/* Potato chips or corn/tortilla chips */
				pchip_sffq2_g = pchip_sffq2*28; /* Potato or corn chips (1 oz) */

				/* Tomatoes */
				tom_sffq2_g = tom_sffq2*40;  /* Tomatoes (2 slices) */

				/* Tomato juice or V-8 juice */
				toj_sffq2_g = toj_sffq2*182; /* Tomato juice (small glass) */

				/* Tomato sauce */
				tosau_sffq2_g = tosau_sffq2*128; /* Tomato sauce (1/2 cup) */

				/* Salsa, picante or taco sauce */
				salsa_sffq2_g = salsa_sffq2*64; /* Salsa, picante or taco sauce (1/4 cup) */

				/* String beans */
				sbean_sffq2_g = sbean_sffq2 *68; /* String beans (1/2 cup) */

				/* Peas or lima beans */
				peas_sffq2_g = peas_sffq2*81; /* Peas or lima beans (1/2 cup) */

				/* Broccoli */ 
				brocc_sffq2_g = brocc_sffq2*78; /* Broccoli (1/2 cup) */

				/* Cauliflower */
				cauli_sffq2_g = cauli_sffq2*62; /* Cauliflower (1/2 cup) */

				/* Coleslaw, cabbage */
				cabb_sffq2_g = cabb_sffq2*70; /* Cabbage or coleslaw (1/2 cup) */

				/* Brussels sprouts */ 
				bruss_sffq2_g = bruss_sffq2*78; /* Brussels sprouts (1/2 cup) */

				/* Carrots, raw */
				rcar_sffq2_g = rcar_sffq2*36; /* Carrots, raw (1/2 carrot or 2-4 sticks)   */

				/* Carrots, cooked */
				ccar_sffq2_g = ccar_sffq2*78; /* Carrots, cooked (1/2 cup) or juice (2-3 oz) */

				/* Corn */
				corn_sffq2_g = corn_sffq2*82; /* Corn (1 ear or 1/2 cup) */

				/* Mixed or stir fry vegetables */
				mixv_sffq2_g = mixv_sffq2*91; /* Mixed vegetables (1/2 cup) */

				/* Yams or sweet potatoes */
				yam_sffq2_g = yam_sffq2*110;  /* Yams or sweet potatoes (1/2 cup) */

				/* Winter Squash */
				osqua_sffq2_g = osqua_sffq2*102;  /* Winter squash, orange (1/2 cup) */

				/* Eggplant, zucchini or other summer squash */
				eggpl_sffq2_g = eggpl_sffq2*90;  /* Eggplant, zucchini or other summer squash (1/2 cup) */

				/* Kale, mustard greens or chard */
				kale_sffq2_g = kale_sffq2*68;  /* Kale, mustard green or chard (1/2 cup) */

				/* Spinach, raw */
				rspin_sffq2_g = rspin_sffq2*30;  /* Spinach, raw (serving) */

				/* Spinach, cooked */
				cspin_sffq2_g = cspin_sffq2*90;  /* Spinach, cooked (1/2 cup) */

				/* Iceberg or head lettuce */
				ilett_sffq2_g = ilett_sffq2*89;  /* Iceberg or head lettuce (serving) */

				/* Romaine or leaf lettuce */
				rlett_sffq2_g = rlett_sffq2*85;  /* Romaine or leaf lettuce (serving) */

				/* Celery */
				cel_sffq2_g = cel_sffq2*20;  /* Celery (2-3 sticks) */

				/* Peppers: green, yellow or red */
				grpep_sffq2_g = grpep_sffq2*20;  /* Green, yellow or red peppers (2 rings or 1/4 small) */


				/* Onions as a cooked vegetable or rings */
				oniov_sffq2_g = oniov_sffq2*58;   /* Onion as a vegetable (1/2 cup) */

				/* Onions as ganish */ /*not used for PHDI as AHEI*/

				/* Raisins or grapes */
				rais_sffq2_g = rais_sffq2*58;  /* Raisins (1 oz or small pack) or grapes (1/2 cup) */

				/* Prunes or dried plums */
				prune_sffq2_g = prune_sffq2*59;   /* Prunes or dried plums (6 fruit or 1/4 cup) */

				/* Bananas */
				ban_sffq2_g = ban_sffq2*118;  /* Bananas (1) */

				/* Cantaloupe */ 
				cant_sffq2_g = cant_sffq2*138;  /* Cantaloupe (1/4) */

				/* Avocado */
				avo_sffq2_g = avo_sffq2*100;  /* Avocado (1/2 fruit or 1/2 cup) */

				/* Fresh apples or pears */
				appl_sffq2_g = appl_sffq2*181; /* Fresh apples or pears (1) */



				/* Oranges */
				oran_sffq2_g = oran_sffq2*131;  /* Oranges (1) */

				/* Grapefruit */
				grfr_sffq2_g = grfr_sffq2*128;  /* Grapefruit (1/2) or juice (small glass) */

				/* Strawberries, fresh, frozen or canned */
				straw_sffq2_g = straw_sffq2*76;  /* Strawberries (1/2 cup fresh, frozen or canned) */

				/* Blueberries, fresh, frozen or canned */
				blueb_sffq2_g = blueb_sffq2*74;  /* Blueberries (1/2 cup fresh, frozen or canned) */

				/* Peaches, apricots or plums, fresh or canned */     
				peach_sffq2_g = peach_sffq2*117;  /* Peaches or plums (1 fresh, 1/2 cup canned)  */        


				apric_sffq2_g = apric_sffq2*39;  /* Apricots  (1 fresh, 1/2 cup canned or 5 dried) */


				/* Hot dogs */
				bfdog_sffq2_g = bfdog_sffq2*46;  /* Hot dogs, beef or pork (1) */

				ctdog_sffq2_g = ctdog_sffq2*51;  /* Chicken or turkey hot dogs (1) */

				/* Bacon */
				bacon_sffq2_g = bacon_sffq2*16; /* Bacon (2 slices) */

				/* Salami, Bologna, Processed meat sandwiches */
				pmsan_sffq2_g = pmsan_sffq2*56; /* Salami, Bologna, or other processed meat sandwiches */

				/* Other processed meats */
				procm_sffq2_g = procm_sffq2*54; /* Other processed meats (2 oz or 2 small links) */

				/* Hamburgers */
				hamb_sffq2_g = hamb_sffq2*85; /* Hamburger, regular (1 patty) */ 

				hambl_sffq2_g = hambl_sffq2*85;  /* Hamburger, lean or extra lean (1 patty) */

				/* Beef, pork, or lamb as a sandwich or mixed dish */
				bmix_sffq2_g = bmix_sffq2*85; /* Beef pork lamb sandwich or mixed dish */

				/* Beef, pork, or lamb as main dish */ /* was adjusted by 5/3 in serving/day data */
				pmain_sffq2_g = pmain_sffq2*(3/5)*141;  /* Pork as a main dish (4-6 oz) */

				/* Beef, pork, or lamb as main dish */ /* was adjusted by 5/3 in serving/day data */
				bmain_sffq2_g = bmain_sffq2*(3/5)*140;  /* Beef or lamb as a main dish (4-6 oz) */

				/* Chicken/turkey sandwich or frozen dinner */
				chksa_sffq2_g = chksa_sffq2*85;  /* Chicken/Turkey Sandw/Frozen Dinner */

				/* Other chicken or turkey, with skin -including ground */
				/* was adjusted by 5/3 to standardize the serving size to 3oz for:
				NHS: 1980, 1984, 1986, 1990, 1994
				NHS2: 1991 and 1995 */

				chwi_sffq2_g = chwi_sffq2*85;   /* Chicken or turkey, with skin (3 oz) */


				/* Other chicken or turkey, without skin */
				chwo_sffq2_g = chwo_sffq2*85;   /* Chicken or turkey, without skin (3 oz) */


				/* Eggs */
				egg_sffq2_g = egg_sffq2*50; /* Eggs (1) */ 
				eggom_sffq2_g = eggom_sffq2*50; /* Omega fortified including yolk (1) */



				/* Canned tuna fish */
				ctuna_sffq2_g = ctuna_sffq2*99;  /* Canned tuna (2-3 oz) */

				/* Breaded fish cakes, pieces, or fish sticks */
				bfsh_sffq2_g = bfsh_sffq2*91;  /* Breaded fish cakes, pieces or sticks (1 serving) */

				/* Shellfish e.g., shrimp, lobster, scallops, clams as main dish */
				shrim_sffq2_g = shrim_sffq2*85;  /* Shrimp, Lobster, Scallops as main dish */

				/* Dark meat fish, e.g., tuna steak, mackerel, salmon, sardines, bluefish, swordfish */
				dkfsh_sffq2_g = dkfsh_sffq2*113; /* Dark meat fish (3-5 oz) */

				/*Other fish, e.g., cod, haddock, halibut */
				ofish_sffq2_g = ofish_sffq2*113; /* Other fish (3-5 oz) */

				/* Peanut butter */ /* was adjusted by 0.5 in serving/day data */
				pbut_sffq2_g = pbut_sffq2*2*16;  /* Peanut butter (1 Tbs) */

				/* Peanuts */
				pnut_sffq2_g = pnut_sffq2*28;  /* Peanuts (1 oz) */

				/* Walnuts */
				wnut_sffq2_g = wnut_sffq2*28;  /* Walnuts (1 oz) */

				/* Other nuts */
				onut_sffq2_g = onut_sffq2*28;  /* Other Nuts (1 oz) */

				/* Seeds */
				/*fxsd_sffq2_g = fxsd_sffq2*7;   Flaxseed (1 Tbs) */

				/* Beans or lentils, baked, dried or soup */
				bean_sffq2_g = bean_sffq2*116;  /* Beans or lentils (1/2 cup) */

				/* soy milk */
				soy_sffq2_g = soy_sffq2*240;  /* Soy milk (8 oz) */

				/* Tofu, soy burger, soybeans, miso or other soy protein */
				tofu_sffq2_g = tofu_sffq2*95;  /* Tofu, soybeans or other soy protein */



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

				phd_veg_ffq2=sum(tom_sffq2_g, toj_sffq2_g, tosau_sffq2_g, salsa_sffq2_g, sbean_sffq2_g, peas_sffq2_g, brocc_sffq2_g, cauli_sffq2_g, cabb_sffq2_g, bruss_sffq2_g, rcar_sffq2_g, ccar_sffq2_g, corn_sffq2_g, mixv_sffq2_g, yam_sffq2_g, osqua_sffq2_g, eggpl_sffq2_g, kale_sffq2_g, rspin_sffq2_g, cspin_sffq2_g, ilett_sffq2_g, rlett_sffq2_g, cel_sffq2_g, grpep_sffq2_g, oniov_sffq2_g);

				/*Starchy Vegetables:
				French fried potatoes (6 oz)
				Potatoes, baked, boiled or mashed (1 cup)
				Potato or corn chips (1 oz) */
				phd_stch_ffq2=sum(0,fries_sffq2_g, pot_sffq2_g, pchip_sffq2_g);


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

				phd_frt_ffq2=sum(rais_sffq2_g, prune_sffq2_g, ban_sffq2_g, cant_sffq2_g, avo_sffq2_g, appl_sffq2_g, oran_sffq2_g, grfr_sffq2_g, straw_sffq2_g, blueb_sffq2_g, peach_sffq2_g, apric_sffq2_g);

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

				phd_dai_ffq2=dprot_fs_ffq2*100/3.28 ;

				/*Red and processed meat:
				Hot dogs(beef)
				Hot dogs(chicken or turkey)
				Bacon
				Processed meat
				Hamburgers (regular or lean)
				Beef, pork, or lamb as a sandwich or mixed dish
				Beef, pork, or lamb as main dish*/

				phd_rmt_ffq2=sum(bfdog_sffq2_g, ctdog_sffq2_g, bacon_sffq2_g, pmsan_sffq2_g, procm_sffq2_g, hamb_sffq2_g, hambl_sffq2_g, bmix_sffq2_g, pmain_sffq2_g, bmain_sffq2_g);

				/*Poultry:
				Chicken/turkey sandwich or frozen dinner
				Other chicken or turkey, with skin -including ground
				Other chicken or turkey, without skin */

				phd_plt_ffq2=sum(chksa_sffq2_g, chwi_sffq2_g, chwo_sffq2_g);

				/*Eggs:
				Whole Eggs
				Egg white
				Omega fortified including yolk*/

				phd_egg_ffq2=sum(egg_sffq2_g, eggom_sffq2_g);

				/*Fish/Shellfish:
				Canned tuna fish
				Breaded fish cakes, pieces, or fish sticks
				Shellfish e.g., shrimp, lobster, scallops, clams as main dish
				Dark meat fish, e.g., tuna steak, mackerel, salmon, sardines, bluefish, swordfish
				Other fish, e.g., cod, haddock, halibut*/

				phd_fsh_ffq2=sum(ctuna_sffq2_g, bfsh_sffq2_g, shrim_sffq2_g, dkfsh_sffq2_g, ofish_sffq2_g);

				/*Nuts 
				Peanut butter
				Peanuts
				Walnuts
				Other nuts
				*/

				phd_nut_ffq2=sum(pbut_sffq2_g, pnut_sffq2_g, wnut_sffq2_g, onut_sffq2_g/*, fxsd_sffq2_g*/);

				/*Legumes: 
				Beans or lentils, baked, dried or soup
				Hummus */

				phd_lgm_ffq2=sum(bean_sffq2_g);

				/* Soy: 
				Soy milk
				Tofu, soy burger, soybeans, miso or other soy protein */

				phd_soy_ffq2=sum(soy_sffq2_g, tofu_sffq2_g);

				/*Added unsat fat excluding transfat: total added unsaturated fat = total vegetable fat - total transfat
				Olive oil added to food (1 Tbs)
				Salad dressing (1-2 Tbs) */

				phd_unsat_ffq2	=100*(vfat_fs_ffq2 - trn07_fs_ffq2)*9/calor_fs_ffq2;

				/*Added sat fat and transfat: total added sat fat = dairy fat + total transfat
				Butter (pat)
				Spreadable Butter (pat)
				Margarine (pat) */

				phd_sat_ffq2=100*sum(dfat_fs_ffq2, trn07_fs_ffq2)*9/calor_fs_ffq2;

				/*added sugar from all sweeteners and from fruit juice */

				phd_addsu_ffq2 =100*sum(addsug_fs_ffq2,jcesug_fs_ffq2)*4/calor_fs_ffq2;



				/***********************************************************/
				/*                      assign scores                      */
				/***********************************************************/

				/*Whole grains: best >= 75 g for women. worst = 0 g*/
				phd_whgrn_ffq2 = whgrn_fs_ffq2;

				array phd_whgrna {*} phd_whgrn_ffq2;
				array phd_whgrnIa {*} phd_whgrnI_ffq2;

				do i=1 to dim(phd_whgrna);

				if phd_whgrna(i)=. then phd_whgrnIa(i)=.;
				else if phd_whgrna(i) eq 0 then phd_whgrnIa(i)=0;
				else if phd_whgrna(i) gt 0 then do;
					phd_whgrnIa(i) = phd_whgrna(i)/(75/10);
					end;
					
				if (phd_whgrnIa(i) ne . and phd_whgrnIa(i) le 0) then phd_whgrnIa(i)  = 0;
				else if phd_whgrnIa(i) ge 10 then phd_whgrnIa(i) = 10;

				end;


				/*Starchy vegetables: best <= 50 g. worst >=200 g*/

				array phd_stcha {*}  phd_stch_ffq2;
				array phd_stchIa {*} phd_stchI_ffq2;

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

				array phd_vega {*} phd_veg_ffq2;
				array phd_vegIa {*} phd_vegI_ffq2;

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

				array phd_frta {*} phd_frt_ffq2;
				array phd_frtIa {*} phd_frtI_ffq2;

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

				array phd_daia {*} phd_dai_ffq2;
				array phd_daiIa {*} phd_daiI_ffq2;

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

				array phd_rmta {*} phd_rmt_ffq2;
				array phd_rmtIa {*} phd_rmtI_ffq2;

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

				array phd_plta {*} phd_plt_ffq2;
				array phd_pltIa {*} phd_pltI_ffq2;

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
				array phd_egga {*} phd_egg_ffq2;
				array phd_eggIa {*} phd_eggI_ffq2;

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
				array phd_fsha {*} phd_fsh_ffq2;
				array phd_fshIa {*} phd_fshI_ffq2;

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

				array phd_nuta {*} phd_nut_ffq2;
				array phd_nutIa {*} phd_nutI_ffq2;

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
				array phd_lgma {*} phd_lgm_ffq2;
				array phd_lgmIa {*} phd_lgmI_ffq2;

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
				array phd_soya {*} phd_soy_ffq2;
				array phd_soyIa {*} phd_soyI_ffq2;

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

				array phd_unsata {*} phd_unsat_ffq2;
				array phd_unsatIa {*} phd_unsatI_ffq2;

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
				array phd_sata {*} phd_sat_ffq2;
				array phd_satIa {*} phd_satI_ffq2;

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

				array phd_addsua {*} phd_addsu_ffq2;
				array phd_addsuIa {*} phd_addsuI_ffq2;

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
				phd_ffq2=sum(phd_whgrnI_ffq2, phd_stchI_ffq2, phd_vegI_ffq2, phd_frtI_ffq2, phd_daiI_ffq2, phd_rmtI_ffq2, phd_pltI_ffq2, phd_eggI_ffq2, phd_fshI_ffq2, phd_nutI_ffq2, phd_lgmI_ffq2, phd_soyI_ffq2, phd_unsatI_ffq2, phd_satI_ffq2, phd_addsuI_ffq2);
				phdi_ffq2=phd_ffq2 ;
				run;

proc means  data=phdi_ffq2 N Nmiss mean std min p5 p10 p25 p50 p75 p90 p95 max; 
			var fries_sffq2_g  pot_sffq2_g  pchip_sffq2_g phd_stch_ffq2 phd_stchI_ffq2 ;run;
					
data phdi_ffq2; 
			set phdi_ffq2; 
			keep id
			phd_whgrn_ffq2 phd_stch_ffq2 phd_veg_ffq2 phd_frt_ffq2 phd_dai_ffq2 phd_rmt_ffq2 phd_plt_ffq2 phd_egg_ffq2 phd_fsh_ffq2 phd_nut_ffq2 phd_lgm_ffq2 phd_soy_ffq2 phd_unsat_ffq2 phd_sat_ffq2 phd_addsu_ffq2
			phd_whgrnI_ffq2 phd_stchI_ffq2 phd_vegI_ffq2 phd_frtI_ffq2 phd_daiI_ffq2 phd_rmtI_ffq2 phd_pltI_ffq2 phd_eggI_ffq2 phd_fshI_ffq2 phd_nutI_ffq2 phd_lgmI_ffq2 phd_soyI_ffq2 phd_unsatI_ffq2 phd_satI_ffq2 phd_addsuI_ffq2 
			phd_ffq2 phdi_ffq2; run;

proc sort data=phdi_ffq2 out=phdi_ffq2 nodupkey dupout=dups; by id; run;
proc means data=phdi_ffq2 n nmiss mean std min p5 p10 p25 median p75 p90 p95 max maxdec=3; run;

