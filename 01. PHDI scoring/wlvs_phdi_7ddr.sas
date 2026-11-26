
%include "&codedir/wlvs_7ddr_to_ffq.sas";

/* --------------------------------------------------------------------------
 *  Scoring templates.  Three shapes cover all 15 PHDI components and 6 of
 *  the 11 AHEI components.  Cut-points are unchanged from the original.
 * ------------------------------------------------------------------------- */

/* positive: 0 at intake 0, &max. at intake >= &best. */
%macro pos(x=, s=, best=, max=10);
	if &x. = . then &s. = .;
	else do;
		&s. = &x. / (&best./&max.);
		     if &s. le 0    then &s. = 0;
		else if &s. ge &max. then &s. = &max.;
	end;
%mend;

/* positive with threshold: 0 at intake <= &lo., &max. at intake >= &hi. */
%macro posthr(x=, s=, lo=, hi=, max=10);
	if &x. = . then &s. = .;
	else do;
		     if &x. le &lo. then &s. = 0;
		else                     &s. = (&x. - &lo.)/((&hi. - &lo.)/&max.);
		     if &s. le 0    then &s. = 0;
		else if &s. ge &max. then &s. = &max.;
	end;
%mend;

/* reverse: &max. at intake <= &lo., 0 at intake >= &hi. */
%macro rev(x=, s=, lo=, hi=, max=10);
	if &x. = . then &s. = .;
	else do;
		     if &x. le &lo. then &s. = &max.;
		else                     &s. = (&hi. - &x.)/((&hi. - &lo.)/&max.);
		     if &s. le 0    then &s. = 0;
		else if &s. ge &max. then &s. = &max.;
	end;
%mend;

%macro rank_zeroinfl(dat=, var=, out=, rankby=);
	proc sort data=&dat.; by &rankby. id; run;

	proc rank data=&dat.(where=(&var. > 0)) group=4 out=_zi;
		%if %superq(rankby) ne %then by &rankby.;;
		var &var.;
		ranks &out._c;
	run;
	data _zi;
		set _zi;
		keep id &rankby. &out._c;
	run;
	proc sort data=_zi; by &rankby. id; run;

	data &dat.;
		merge &dat.(in=a) _zi;
		by &rankby. id;
		if a;
		     if &var. = .   then &out. = .;      /* missing stays missing   */
		else if &var. le 0  then &out. = 0;      /* non-consumers -> lowest */
		else                     &out. = &out._c + 1;
		drop &out._c;
	run;
	proc datasets lib=work nolist; delete _zi; quit;
%mend;


%macro allscores(indat=, out=, rankby=);

/* ==========================================================================
 *  STEP 1 -- DERIVED INTAKES.  Every ratio is built here, from the MEANS,
 *  never averaged as a daily ratio.
 * ========================================================================== */
data _s;
	set &indat.;

	/* --- nutrients, renamed to the working names -------------------- */
	calor7ddrn   = calor_fs_dr;
	epadha7ddrn  = f205_fs_dr+f226_fs_dr;      /* linear: safe either way */
	epadha7ddrmg = epadha7ddrn*1000;
	trans7ddrn   = trn07_fo_dr;
	sodium7ddrn  = sodium_fs_dr;
	alcohol7ddrn = alco_fo_dr;
	vfat7ddrn    = fat_fs_dr - afat7ddrg;            /* linear: safe            */
	sfiber7ddrn  = sum(wsdf_fo_dr, wsdf_so_dr);      /* linear: safe            */

	/* --- RATIOS: mean(numerator) / mean(denominator) ---------------- */
	/* NOTE the names: pufapct and transpct, NOT pufapct7ddrn/transpct7ddrn.
	   mlvs_analysis.sas renames pufapct_week1 and transpct_week1 in its big
	   rename block, and a RENAME of a variable that does not exist is a hard
	   ERROR, so these names are part of the contract.                      */
	msratio7ddrn = monfat_fs_dr / satfat_fs_dr;
	pufapct      = (poly_fs_dr - epadha7ddrn)*9/calor7ddrn*100;
		if pufapct < 0 then pufapct = 0;
	transpct     = trans7ddrn*9/calor7ddrn*100;

	/* raw (pre-adjustment) whole grain, preserved before %caladj below */
	wholegrn7ddrg_raw = wholegrn7ddrg;

	/* --- PHDI component intakes ------------------------------------- */
	phd_stch  = stch7ddrg;
	phd_veg   = vegt7ddrg;
	phd_frt   = fruit7ddrg;
	phd_dai   = dprot7ddrg*100/3.28;
	phd_rmt   = rpmeat7ddrg;
	phd_plt   = plt7ddrg;
	phd_egg   = egg7ddrg;
	phd_fsh   = fish7ddrg;
	phd_nut   = nuts7ddrg;
	phd_lgm   = nonsoylegume7ddrg;
	phd_soy   = soyfood7ddrg;

	phd_unsat = 100*(vfat7ddrn - trans7ddrn)*9/calor7ddrn;
		if phd_unsat ne . and phd_unsat le 0 then phd_unsat = 0;
	phd_sat   = 100*sum(dfat7ddrg, trans7ddrn)*9/calor7ddrn;
	phd_addsu = 100*sum(addsug_fo_dr, jcesug7ddrg)*4/calor7ddrn;

	/* --- whole grain: inputs to the residual model ------------------ */
	/*if wholegrn7ddrg le 0 then log_wg = log(0.0001);
	else                       log_wg = log(wholegrn7ddrg);
	log_cal = log(calor7ddrn);*/
run;

/*%caladj(data=_s, logscale=T, outdat=_s, var=log_wg, adjvar=phd_whgrn,
        cal=log_cal, basecal=2500);
run;*/


/* ==========================================================================
 *  STEP 2 -- PHDI  (15 components, 0-140)
 * ========================================================================== */
data _s;
	set _s;

	/* mlvs_analysis.sas renames wholegrn7ddrg_week1 -> wholegrn_week1 and
	   compares it with ahei2010_whgrnffq1, which is energy-adjusted on the FFQ
	   side.  Point it at the adjusted value so the two are comparable; the
	   unadjusted person-level mean stays available as wholegrn7ddrg_raw.    */
	phd_whgrn = wholegrn7ddrg;

	%pos   (x=phd_whgrn, s=phd_whgrnI, best=75);          /* whole grains   >=75 g  -- FEMALE value */
	%rev   (x=phd_stch,  s=phd_stchI,  lo=50,  hi=200);   /* starchy veg    <=50 g  */
	%pos   (x=phd_veg,   s=phd_vegI,   best=300);         /* vegetables    >=300 g  */
	%pos   (x=phd_frt,   s=phd_frtI,   best=200);         /* fruit         >=200 g  */
	%rev   (x=phd_dai,   s=phd_daiI,   lo=250, hi=1000);  /* dairy         <=250 g  */
	%rev   (x=phd_rmt,   s=phd_rmtI,   lo=14,  hi=100);   /* red/proc meat  <=14 g  */
	%rev   (x=phd_plt,   s=phd_pltI,   lo=29,  hi=100);   /* poultry        <=29 g  */
	%rev   (x=phd_egg,   s=phd_eggI,   lo=13,  hi=120);   /* eggs           <=13 g  */
	%pos   (x=phd_fsh,   s=phd_fshI,   best=28);          /* fish           >=28 g  */
	%pos   (x=phd_nut,   s=phd_nutI,   best=50);          /* nuts           >=50 g  */
	%pos   (x=phd_lgm,   s=phd_lgmI,   best=100, max=5);  /* legumes  >=100 g, max 5*/
	%pos   (x=phd_soy,   s=phd_soyI,   best=50,  max=5);  /* soy       >=50 g, max 5*/
	%posthr(x=phd_unsat, s=phd_unsatI, lo=3.5, hi=21);    /* unsat fat     >=21 %E  */
	%rev   (x=phd_sat,   s=phd_satI,   lo=0,   hi=10);    /* sat + trans      0 %E  */
	%rev   (x=phd_addsu, s=phd_addsuI, lo=5,   hi=25);    /* added sugar    <=5 %E  */

	/* sum() scores a missing component as 0 points; count them so any
	   incomplete record can be excluded rather than silently deflated. */
	phdi_ncomp = n(phd_whgrnI, phd_stchI, phd_vegI, phd_frtI, phd_daiI,
	               phd_rmtI,   phd_pltI,  phd_eggI, phd_fshI, phd_nutI,
	               phd_lgmI,   phd_soyI,  phd_unsatI, phd_satI, phd_addsuI);

	phdi = sum(phd_whgrnI, phd_stchI, phd_vegI, phd_frtI, phd_daiI,
	           phd_rmtI,   phd_pltI,  phd_eggI, phd_fshI, phd_nutI,
	           phd_lgmI,   phd_soyI,  phd_unsatI, phd_satI, phd_addsuI);


/* ==========================================================================
 *  STEP 3 -- AHEI  (11 components, 0-110).  All 11 now come from the means;
 *  the original scored 7 of them daily and 4 from means.
 * ========================================================================== */

	%rev(x=redproc7ddrs, s=meataI, lo=0.07, hi=1.5);   /* #1  red/proc meat  */
	%pos(x=nutleg7ddrs,  s=nutI,   best=1);            /* #2  nuts + legumes */
	%rev(x=ssbfrt7ddrs,  s=ssbI,   lo=0, hi=1);        /* #3  SSB + juice    */
	%pos(x=vegt7ddrs,    s=tvegI,  best=5);            /* #4  vegetables     */
	%pos(x=fruit7ddrs,   s=frtI,   best=4);            /* #5  fruit          */

	/* #6 PUFA excl. EPA/DHA: 0 at <=2 %E, 10 at >=10 %E */
	%posthr(x=pufapct, s=ppolyI, lo=2, hi=10);

	/* #7 trans fat: 10 at <=0.5 %E, 0 at >=4 %E */
	%rev(x=transpct, s=tranI, lo=0.5, hi=4);

	/* #8 alcohol: non-monotone step function, drinks/day */
	     if alc7ddrs = .                then nETOHI = .;
	else if alc7ddrs eq 0               then nETOHI = 2.5;
	else if 0   lt alc7ddrs lt 0.5      then nETOHI = 5.0;
	else if 0.5 le alc7ddrs le 1.5      then nETOHI = 10;
	else if 1.5 lt alc7ddrs le 2.0      then nETOHI = 5.0;
	else if 2.0 lt alc7ddrs lt 2.5      then nETOHI = 2.5;
	else if        alc7ddrs ge 2.5      then nETOHI = 0;

	/* #9 EPA + DHA: 0 at 0, 10 at >=250 mg/d */
	%pos(x=epadha7ddrmg, s=omegI, best=250);

	/* #10 whole grain: same calorie-adjusted variable as PHDI, by design */
	%pos(x=phd_whgrn, s=wgI, best=75);   /* AHEI whole grain: 75 g for females */
run;

/* #11 sodium: 11 groups, reversed so low intake scores high */
proc sort data=_s; by &rankby. id; run;
proc rank data=_s group=11 out=_s descending;
	%if %superq(rankby) ne %then by &rankby.;;
	var sodium7ddrn;
	ranks naqr;
run;

data _s; set _s;
	AHEI_noal = sum(0, meataI, nutI, ssbI, tvegI, frtI, ppolyI, tranI,
	                   omegI, wgI, naqr);
	AHEI      = sum(AHEI_noal, nETOHI);

	/* as with PHDI, sum() scores a missing component as 0 points */
	ahei_ncomp = n(meataI, nutI, ssbI, tvegI, frtI, ppolyI, tranI,
	               omegI, wgI, naqr, nETOHI);
run;


/* ==========================================================================
 *  STEP 4 -- aMed, PDI, DASH.  All rank-based.
 *
 *  IMPORTANT: on the two-row-per-person replicate file the ranks are formed
 *  WITHIN week (by &rankby.), so week 1 and week 2 are each ranked against
 *  their own distribution.  That is what you want for replicates.  On the
 *  14-day file there is no BY and everyone is ranked once.
 * ========================================================================== */

/* ---- aMed (median splits) ---------------------------------------------- */
proc rank data=_s group=2 out=_a;
	%if %superq(rankby) ne %then by &rankby.;;
	var   fruit_j7ddrs vegt7ddrs wholegrn7ddrs legume7ddrs nuts7ddrs
	      fish7ddrs redproc7ddrs msratio7ddrn;
	ranks fruit_juicem vegtablem wholegrnm legumem nutsm
	      fishm meatm msratiom;
run;

data _a; set _a;
	meatmr  = 1 - meatm;
	alcohI  = 0; if 10 =< alcohol7ddrn =< 25 then alcohI = 1;
	amed      = alcohI + msratiom + fishm + meatmr + wholegrnm + legumem
	                   + fruit_juicem + nutsm + vegtablem;
	amed_noal =          msratiom + fishm + meatmr + wholegrnm + legumem
	                   + fruit_juicem + nutsm + vegtablem;
run;

/* ---- PDI / hPDI / uPDI (quintiles) ------------------------------------- */
/* SSB is zero-inflated -- ssbq is overwritten by %rank_zeroinfl below.
   It stays in this VAR list only so the array structure is unchanged.      */
proc rank data=_a group=5 out=_p;
	%if %superq(rankby) ne %then by &rankby.;;
	var   dairy7ddrs legume7ddrs fruit7ddrs wholegrn7ddrs refinegrn7ddrs
	      sweet7ddrs miscmeat7ddrs fish7ddrs but7ddrs egg7ddrs pot7ddrs
	      vegoil7ddrs nuts7ddrs vegt7ddrs fruitj7ddrs cofftea7ddrs
	      ssb7ddrs meat7ddrs;
	ranks dairyq legumeq fruitq wholegrnq refinegrnq
	      sweetq miscmeatq fishq butq eggq potq
	      vegoilq nutsq vegtq fruitjq cofteaq
	      ssbq meatq;
run;

%rank_zeroinfl(dat=_p, var=ssb7ddrs, out=ssbq, rankby=&rankby.);

data _p; set _p;
	array q   {18} dairyq legumeq fruitq wholegrnq refinegrnq sweetq miscmeatq
	               fishq butq eggq potq vegoilq nutsq vegtq fruitjq cofteaq
	               ssbq meatq;
	array pos {18} dairy_p legume_p fruit_p wholegrn_p refinegrn_p sweet_p
	               miscmeat_p fish_p but_p egg_p pot_p vegoil_p nuts_p vegt_p
	               fruitj_p coftea_p ssb_p meat_p;
	array neg {18} dairy_n legume_n fruit_n wholegrn_n refinegrn_n sweet_n
	               miscmeat_n fish_n but_n egg_n pot_n vegoil_n nuts_n vegt_n
	               fruitj_n coftea_n ssb_n meat_n;

	do i = 1 to 18;
		if q{i} = . then do; pos{i} = .; neg{i} = .; end;
		else do; pos{i} = q{i} + 1; neg{i} = 5 - q{i}; end;
	end;

	tplant = wholegrn_p+fruit_p+vegt_p+nuts_p+legume_p+vegoil_p+coftea_p+
	         fruitj_p+refinegrn_p+pot_p+ssb_p+sweet_p;
	hplant = wholegrn_p+fruit_p+vegt_p+nuts_p+legume_p+vegoil_p+coftea_p;
	uplant = fruitj_p+refinegrn_p+pot_p+ssb_p+sweet_p;
	animal = but_p+dairy_p+egg_p+fish_p+meat_p+miscmeat_p;

	pdi  = tplant + but_n+dairy_n+egg_n+fish_n+meat_n+miscmeat_n;
	hpdi = hplant + fruitj_n+refinegrn_n+pot_n+ssb_n+sweet_n
	              + but_n+dairy_n+egg_n+fish_n+meat_n+miscmeat_n;
	updi = wholegrn_n+fruit_n+vegt_n+nuts_n+legume_n+vegoil_n+coftea_n
	              + uplant
	              + but_n+dairy_n+egg_n+fish_n+meat_n+miscmeat_n;
	drop i;
run;

/* Diagnostic: every one of these must show all five groups 0-4 populated.
   Any variable showing four or fewer is zero-inflated like SSB was and needs
   %rank_zeroinfl too.  Check this rather than assuming SSB is the only one. */
title "PDI: groups populated per variable -- each must show 0,1,2,3,4";
proc freq data=_p;
	tables dairyq legumeq fruitq wholegrnq refinegrnq sweetq miscmeatq fishq
	       butq eggq potq vegoilq nutsq vegtq fruitjq cofteaq ssbq meatq
	     / missing nocum nopercent;
run;
title;

/* ---- DASH (quintiles) --------------------------------------------------- */
proc rank data=_p group=5 out=_d;
	%if %superq(rankby) ne %then by &rankby.;;
	var   vegt7ddrs nutleg7ddrs lfdairy7ddrs sodium7ddrn redproc7ddrs
	      fruit7ddrs wholegrn7ddrs ssb7ddrs msratio7ddrn;
	ranks vgdq ntdq mkdq nadq mtdq frdq whdq sofdq msrq;
run;

/* DASH ranks the same zero-inflated ssb7ddrs into sofdq and had no override
   in the original program at all, so this bias has been sitting in DASH
   unremarked.  Same fix, same variable.                                    */
%rank_zeroinfl(dat=_d, var=ssb7ddrs, out=sofdq, rankby=&rankby.);

data &out.; set _d;
	array good {6} vgdq ntdq mkdq whdq frdq msrq;
	array gsc  {6} vgq  ntq  mkq  whq  frq  msq;
	array bad  {3} nadq mtdq sofdq;
	array bsc  {3} naq  mtq  sofq;

	do i = 1 to 6;
		if good{i} = . then gsc{i} = .; else gsc{i} = good{i} + 1;
	end;
	do i = 1 to 3;
		if bad{i}  = . then bsc{i} = .; else bsc{i} = 5 - bad{i};
	end;

	dash  = vgq + ntq + mkq + frq + naq + mtq + whq + sofq;
	dasho = dash + msq;
	drop i;
run;

proc sort data=&out.; by id &rankby.; run;

title "&out.: score distributions";
proc means data=&out. n nmiss mean std min max maxdec=2;
	var phdi phdi_ncomp AHEI_noal AHEI amed amed_noal pdi hpdi updi dash dasho;
run;
title;

%mend allscores;



%macro suffix_vars(indat=, outdat=, suffix=);
	%local rn;
	proc sql noprint;
		select cats(name, '=', name, "&suffix.")
		into :rn separated by ' '
		from dictionary.columns
		where libname = 'WORK'
		  and memname = %upcase("&indat.")
		  and upcase(name) not in ('ID','WEEK','NDAYS','_TYPE_','_FREQ_','TIME');
	quit;

	data &outdat.;
		set &indat.(rename=(&rn.));
	run;
	proc sort data=&outdat.; by id; run;
%mend;


/* ---- contract check: every stem %analysis is called with must exist ------ */
%let ANALYSIS_STEMS =
	phdi        phd_whgrnI  phd_stchI   phd_vegI    phd_frtI    phd_daiI
	phd_rmtI    phd_pltI    phd_eggI    phd_fshI    phd_nutI    phd_lgmI
	phd_soyI    phd_unsatI  phd_satI    phd_addsuI
	phd_whgrn   phd_stch    phd_veg     phd_frt     phd_dai     phd_rmt
	phd_plt     phd_egg     phd_fsh     phd_nut     phd_lgm     phd_soy
	phd_unsat   phd_sat     phd_addsu
	ahei        ahei_noal   wgI         tvegI       frtI        nutI
	meataI      omegI       ppolyI      tranI       naqr        ssbI
	nETOHI
	tplant      hplant      uplant      animal      pdi         hpdi
	updi        dash        dasho       amed        amed_noal
;

/* variables mlvs_analysis.sas RENAMES; a rename of a missing variable is an
   ERROR, so these are just as mandatory as the %analysis stems above.       */
%let RENAME_STEMS =
	sodium7ddrn  wholegrn7ddrg  epadha7ddrmg  alc7ddrs   transpct   pufapct
	fruit7ddrs   ssbfrt7ddrs    nutleg7ddrs   redproc7ddrs  vegt7ddrs
	calor7ddrn
;

%macro check_contract(dat=, suffix=, stems=);
	data _req;
		length want $32;
		do i = 1 to countw("&stems.");
			want = upcase(cats(scan("&stems.", i), "&suffix."));
			output;
		end;
		drop i;
	run;
	proc sql;
		title "CONTRACT CHECK &dat. (&suffix.) -- any row here breaks %nrstr(%analysis)";
		select want as missing_variable format=$32.
		from _req
		where want not in (select upcase(name) from dictionary.columns
		                   where libname='WORK' and memname=%upcase("&dat."));
		title;
	quit;
	proc datasets lib=work nolist; delete _req; quit;
%mend;



/* --- 14-day pooled: THE validation reference ---------------------------- */
%allscores(indat=ddr_mean14, out=scores14);
%suffix_vars(indat=scores14, outdat=ddr_week14, suffix=_week14);

/* --- 7-day scores: the two replicates the pairwise ICC needs ------------- */
%allscores(indat=ddr_meanwk, out=scoreswk, rankby=week);

data _w1; set scoreswk; where week=1; drop week; run;
data _w2; set scoreswk; where week=2; drop week; run;
%suffix_vars(indat=_w1, outdat=ddr_week1, suffix=_week1);
%suffix_vars(indat=_w2, outdat=ddr_week2, suffix=_week2);

/* --- verify all three files satisfy the naming contract ------------------ */
%check_contract(dat=ddr_week1,  suffix=_week1,  stems=&ANALYSIS_STEMS. &RENAME_STEMS.);
%check_contract(dat=ddr_week2,  suffix=_week2,  stems=&ANALYSIS_STEMS. &RENAME_STEMS.);
%check_contract(dat=ddr_week14, suffix=_week14, stems=&ANALYSIS_STEMS. &RENAME_STEMS.);

proc datasets lib=work nolist; delete _w1 _w2 _s _a _p _d; quit;