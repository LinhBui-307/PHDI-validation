/* Paths are set in 00_config.sas. Run it (or %include it) first. */

/*****************************************************************************************************************************************
               1) Purposes of the analyses: diet and environmental attributes, 
                                            Energy-adjusted mean environmental attributes across quintiles of dietary patterns
                                            Energy-adjusted mean environmental attributes associated with food group intakes
               2) Study design:  cross-sectional study
               3) Endpoints: environmental attributes: greenhouse gas emission, land use, fertilizer use, blue water
               4) Main exposures: PHDI
               5) Covariates: energy
               6) Exclusion criteria: participants reported implausible SFFQ data (<600 or >3500 kcal/d for women)
               7) NHS2 Cycle: 2011
               8) Programmer: Linh Bui (adapted from program of Dong Wang)                                                                                                                          
******************************************************************************************************************************************/



/* Read FFQ file and nutrient file for 2011 */ 
			%n11_nts(keep=id calor11n);
			%nur11(keep= id
			/* whole grains */ cerbr11d /*Cereal Brand (PAPER ONLY: L24)*/ 
								cer11d ckcer11d oat11d dkbr11d brice11d ryebr11d wgerm11d oatbr11d popc11d ffpop11d tort11d crackww11d 
			/* fruits */ rais11d prune11d ban11d cant11d avo11d appl11d peach11d apric11d oran11d grfr11d straw11d blueb11d mdrfr11d 
			/* vegetables */ tom11d toj11d tosau11d tosou11d salsa11d brocc11d cabb11d cauli11d bruss11d rcar11d ccar11d mixv11d yam11d 
			                 osqua11d eggpl11d kale11d cspin11d rspin11d ilett11d rlett11d cel11d grpep11d oniog11d oniov11d corn11d garl11d
			/* nuts */ pbut11d pnut11d wnut11d onut11d flaxd11d
			/* legumes */ sbean11d tofu11d bean11d peas11d soy11d 
			/* veg oil */ ooil11d dress11d doliv11d doveg11d froil11d bkoil11d froliv11d bkoliv11d 
			/* tea-coffee */ tea11d dtea11d decaf11d coff11d 
			/* fruit juices */ aj11d oj11d ojca11d prunj11d othjf11d   
			/* refined grains */ whbr11d wrice11d crackot11d engl11d muff11d pcake11d pasta11d pretz11d
			/* potatoes */ fries11d pot11d pchip11d
			/* margarine/shortening */ marg11d frmar11d bkmar11d frsh11d bksh11d
			/* ssb */  cola11d otsug11d punch11d   
			/* sweets */ mchoc11d dchoc11d cdyw11d cdywo11d coknf11d cokh11d cokr11d donut11d cake11d piehr11d sroll11d jam11d
			/* diet bev */ lccaf11d lcnoc11d
			/* animal fats */ but11d spbut11d frbut11d bkbut11d frla11d bkla11d           
			/* dairy */ skim11d m1or211d whole11d sherb11d icecr11d plyog11d artyog11d flyog11d cream11d cotch11d crmch11d otch11d dcofdk11d
			/* eggs */ eggom11d egg11d
			/* fish */ ctuna11d bfsh11d dkfsh11d ofish11d shrim11d
			/* meat */ chwi11d chwo11d chksa11d bacon11d dog11d ctdog11d pmsan11d procm11d hamb11d hambl11d bmix11d pmain11d bmain11d livb11d livc11d
			/* misc animal food */ pizza11d chowd11d mayo11d lmayo11d  
			/* unsure */ cofwh11d h2o11d dnfat11d dlfat11d ketch11d sugar11d artswt11d slimf11d ensur11d brbar11d enbar11d hpbars11d
			artswt11d artyog11d beer11d crackot11d crackww11d dcofdk11d hpbars11d lbeer11d liq11d rwine11d wwine11d);                                       
			
			proc means data=n11_nts N mean std min max ; var calor11n; run; /*N=65,629*/
			proc means data=nur11 N mean std min max ;   var cerbr11d ban11d tom11d fries11d ; run; /*N=7376; 67633; 67574; 67526*/

/*Input environmental data for 2011*/
			data env;
			  merge nur11 (in=a) n11_nts (in=b); 
			by id;
			if a and b;

			array allfood{*} 
			/* whole grains */  cer11d ckcer11d oat11d dkbr11d brice11d ryebr11d wgerm11d oatbr11d popc11d ffpop11d tort11d crackww11d 
			/* fruits */ rais11d prune11d ban11d cant11d avo11d appl11d peach11d apric11d oran11d grfr11d straw11d blueb11d mdrfr11d 
			/* vegetables */ tom11d toj11d tosau11d tosou11d salsa11d brocc11d cabb11d cauli11d bruss11d rcar11d ccar11d mixv11d yam11d 
			                 osqua11d eggpl11d kale11d cspin11d rspin11d ilett11d rlett11d cel11d grpep11d oniog11d oniov11d corn11d garl11d
			/* nuts */ pbut11d pnut11d wnut11d onut11d flaxd11d
			/* legumes */ sbean11d tofu11d bean11d peas11d soy11d 
			/* veg oil */ ooil11d dress11d doliv11d doveg11d froil11d bkoil11d froliv11d bkoliv11d 
			/* tea-coffee */ tea11d dtea11d decaf11d coff11d 
			/* fruit juices */ aj11d oj11d ojca11d prunj11d othjf11d   
			/* refined grains */ whbr11d wrice11d crackot11d engl11d muff11d pcake11d pasta11d pretz11d
			/* potatoes */ fries11d pot11d pchip11d
			/* margarine/shortening */ marg11d frmar11d bkmar11d frsh11d bksh11d
			/* ssb */  cola11d otsug11d punch11d   
			/* sweets */ mchoc11d dchoc11d cdyw11d cdywo11d coknf11d cokh11d cokr11d donut11d cake11d piehr11d sroll11d jam11d
			/* diet bev */ lccaf11d lcnoc11d
			/* animal fats */ but11d spbut11d frbut11d bkbut11d frla11d bkla11d           
			/* dairy */ skim11d m1or211d whole11d sherb11d icecr11d plyog11d artyog11d flyog11d cream11d cotch11d crmch11d otch11d dcofdk11d
			/* eggs */ eggom11d egg11d
			/* fish */ ctuna11d bfsh11d dkfsh11d ofish11d shrim11d
			/* meat */ chwi11d chwo11d chksa11d bacon11d dog11d ctdog11d pmsan11d procm11d hamb11d hambl11d bmix11d pmain11d bmain11d livb11d livc11d
			/* misc animal food */ pizza11d chowd11d mayo11d lmayo11d  
			/* unsure */ cofwh11d h2o11d dnfat11d dlfat11d ketch11d sugar11d artswt11d slimf11d ensur11d brbar11d enbar11d hpbars11d
			artswt11d artyog11d beer11d crackot11d crackww11d dcofdk11d hpbars11d lbeer11d liq11d rwine11d wwine11d;


			  Do i=1 to DIM(allfood);
			     if allfood{i} =0 then allfood{i}=0.00;
			else if allfood{i} =1 then allfood{i}=0.07;
			else if allfood{i} =2 then allfood{i}=0.14;
			else if allfood{i} =3 then allfood{i}=0.43;
			else if allfood{i} =4 then allfood{i}=0.80;
			else if allfood{i} =5 then allfood{i}=1.00;
			else if allfood{i} =6 then allfood{i}=2.50;
			else if allfood{i} =7 then allfood{i}=4.50;
			else if allfood{i} =8 then allfood{i}=6.00;
			else allfood{i}=0.00;    
			end;

			aj11d_land=aj11d*0.000740138*217;
			appl11d_land=appl11d*0.0005331731*180.96;
			apric11d_land=apric11d*0.0060278122*39.07;
			artswt11d_land=artswt11d*0*1;
			artyog11d_land=artyog11d*0.0038755554*170;
			avo11d_land=avo11d*0.004264108*100;
			bacon11d_land=bacon11d*0.014413766*16;
			ban11d_land=ban11d*0.000602232*118;
			bean11d_land=bean11d*0.0022911813*115.47;
			beer11d_land=beer11d*0.002086319*356;
			bfsh11d_land=bfsh11d*0.0037312007*91;
			blueb11d_land=blueb11d*0.00209072*74;
			bmain11d_land=bmain11d*0.35363096*140;
			bmix11d_land=bmix11d*0.1997072347*84.54;
			brbar11d_land=brbar11d*0.0050098068*34;
			brice11d_land=brice11d*0.000700638*195;
			brocc11d_land=brocc11d*0.001508586*78;
			bruss11d_land=bruss11d*0.000810811*78;
			but11d_land=but11d*0.055280749*5;
			cabb11d_land=cabb11d*0.0020472264*70.23;
			cake11d_land=cake11d*0.0047953463*80.2;
			cant11d_land=cant11d*0.005897001*138;
			cauli11d_land=cauli11d*0.002148881*62;
			ccar11d_land=ccar11d*0.000469342*78;
			cdyw11d_land=cdyw11d*0.0154321697*57;
			cdywo11d_land=cdywo11d*0.0011517585*28;
			cel11d_land=cel11d*0.000289447*20;
			cer11d_land=cer11d*0.0017897808*40.96;
			chksa11d_land=chksa11d*0.0125638737*85;
			chowd11d_land=chowd11d*0.003333605*252;
			chwi11d_land=chwi11d*0.0117970338*85;
			chwo11d_land=chwo11d*0.0126186107*85;
			ckcer11d_land=ckcer11d*0.0035386837*240.6;
			coff11d_land=coff11d*0.000392963*237;
			cofwh11d_land=cofwh11d*0.0052260208*14;
			cokh11d_land=cokh11d*0.0113797089*18.96;
			coknf11d_land=coknf11d*0.0079444876*16.69;
			cokr11d_land=cokr11d*0.0057643111*19.98;
			cola11d_land=cola11d*0.000540895*368;
			corn11d_land=corn11d*0.018058607*82;
			cotch11d_land=cotch11d*0.00985633*113;
			crackot11d_land=crackot11d*0.0054961077*19.8;
			crackww11d_land=crackww11d*0.0064731078*20;
			cream11d_land=cream11d*0.0100306227*8;
			crmch11d_land=crmch11d*0.029198709*28;
			cspin11d_land=cspin11d*0.001184636*90;
			ctdog11d_land=ctdog11d*0.005784634*50.72;
			ctuna11d_land=ctuna11d*0*99;
			dchoc11d_land=dchoc11d*0.033722043*41;
			dcofdk11d_land=dcofdk11d*0.0037571853*480;
			decaf11d_land=decaf11d*0.000392963*239;
			dkbr11d_land=dkbr11d*0.0011320601*32.67;
			dkfsh11d_land=dkfsh11d*0.0000699506*113;
			dog11d_land=dog11d*0.5401338479*46.05;
			donut11d_land=donut11d*0.0046555464*42;
			dress11d_land=dress11d*0.0212951242*25;
			dtea11d_land=dtea11d*0.0000558308*237;
			egg11d_land=egg11d*0.004016528*50;
			eggom11d_land=eggom11d*0.004016528*50;
			eggpl11d_land=eggpl11d*0.001541021*90;
			enbar11d_land=enbar11d*0.0056569626*56;
			engl11d_land=engl11d*0.0024123085*69.61;
			ensur11d_land=ensur11d*0.0345575478*253;
			ffpop11d_land=ffpop11d*0.0027658041*26.16;
			flaxd11d_land=flaxd11d*0.005085193*7;
			flyog11d_land=flyog11d*0.0047539232*170;
			fries11d_land=fries11d*0.0018494139*170;
			garl11d_land=garl11d*0.00161469*1;
			grfr11d_land=grfr11d*0.001088302*128;
			grpep11d_land=grpep11d*0.000827398*20;
			h2o11d_land=h2o11d*0*237;
			hamb11d_land=hamb11d*0.60061785*85;
			hpbars11d_land=hpbars11d*0.0124202311*50;
			icecr11d_land=icecr11d*0.00910919*132;
			ilett11d_land=ilett11d*0.000376765*89;
			jam11d_land=jam11d*0.0008978535*20;
			kale11d_land=kale11d*0.0016856108*68;
			ketch11d_land=ketch11d*0.0013524524*15;
			lbeer11d_land=lbeer11d*0.003093507*354;
			lccaf11d_land=lccaf11d*0*355;
			lcnoc11d_land=lcnoc11d*0*355;
			liq11d_land=liq11d*0.016135489*42;
			livb11d_land=livb11d*0.271035616*114;
			livc11d_land=livc11d*0.014051129*28;
			lmayo11d_land=lmayo11d*0.0119957887*15.31;
			m1or211d_land=m1or211d*0.005084283*244;
			marg11d_land=marg11d*0.0086856873*4.75;
			mayo11d_land=mayo11d*0.0263053743*14;
			mchoc11d_land=mchoc11d*0.033722043*44;
			mdrfr11d_land=mdrfr11d*0.003614474*34;
			mixv11d_land=mixv11d*0.0062471668*91;
			muff11d_land=muff11d*0.0053130745*78.45;
			oat11d_land=oat11d*0.0018361309*231.02;
			oatbr11d_land=oatbr11d*0.0003276253*4.89;
			ofish11d_land=ofish11d*0.005412361*113;
			oj11d_land=oj11d*0.001930613*186;
			ojca11d_land=ojca11d*0.001930613*186;
			oniog11d_land=oniog11d*0.000477548*13.97;
			oniov11d_land=oniov11d*0.000477548*110;
			onut11d_land=onut11d*0.0079377838*28;
			ooil11d_land=ooil11d*0.01090851*13.5;
			oran11d_land=oran11d*0.000965307*131;
			osqua11d_land=osqua11d*0.000915784*102;
			otch11d_land=otch11d*0.048144*28;
			othjf11d_land=othjf11d*0.0026508215*188.66;
			otsug11d_land=otsug11d*0.000540895*370;
			pasta11d_land=pasta11d*0.0074233656*140;
			pbut11d_land=pbut11d*0.004360432*16;
			pcake11d_land=pcake11d*0.0040566064*76;
			pchip11d_land=pchip11d*0.0044665806*28;
			peach11d_land=peach11d*0.0007000174*116.5;
			peas11d_land=peas11d*0.0042079543*81.25;
			piehr11d_land=piehr11d*0.0024217575*123;
			pizza11d_land=pizza11d*0.0181394673*173.8;
			plyog11d_land=plyog11d*0.005688341*170;
			pmain11d_land=pmain11d*0.0168270474*140.78;
			pmsan11d_land=pmsan11d*0.350982071*56;
			pnut11d_land=pnut11d*0.003842754*28;
			popc11d_land=popc11d*0.0012998258*30.13;
			pot11d_land=pot11d*0.0009681506*177.41;
			pretz11d_land=pretz11d*0.0055919599*43;
			procm11d_land=procm11d*0.350982071*54;
			prune11d_land=prune11d*0.002316054*59.28;
			prunj11d_land=prunj11d*0.00078193*128;
			punch11d_land=punch11d*0.0025280814*377.57;
			rais11d_land=rais11d*0.0025141776*57.76;
			rcar11d_land=rcar11d*0.0005498*36;
			rlett11d_land=rlett11d*0.000843764*85;
			rspin11d_land=rspin11d*0.001184636*30;
			rwine11d_land=rwine11d*0.001567664*147;
			ryebr11d_land=ryebr11d*0.0065662478*32;
			salsa11d_land=salsa11d*0.0010197185*64;
			sbean11d_land=sbean11d*0.002947968*68;
			sherb11d_land=sherb11d*0.0009566597*143.42;
			shrim11d_land=shrim11d*0.0002721326*85;
			skim11d_land=skim11d*0.003941647*245;
			slimf11d_land=slimf11d*0.0082668082*325;
			soy11d_land=soy11d*0.0043773929*240;
			spbut11d_land=spbut11d*0.0403596348*3.7;
			sroll11d_land=sroll11d*0.0047706789*56.24;
			straw11d_land=straw11d*0.000418476*76;
			tea11d_land=tea11d*0.0000558308*237;
			tofu11d_land=tofu11d*0.0025632096*94.48;
			toj11d_land=toj11d*0.0004947719*182;
			tom11d_land=tom11d*0.000480571*40;
			tort11d_land=tort11d*0.0032692199*54.24;
			tosau11d_land=tosau11d*0.0020010138*128;
			tosou11d_land=tosou11d*0.0041151161*248;
			wgerm11d_land=wgerm11d*0.00025426*7;
			whbr11d_land=whbr11d*0.0048080129*25;
			whole11d_land=whole11d*0.006018*244;
			wnut11d_land=wnut11d*0.003221099*28;
			wrice11d_land=wrice11d*0.000447985*158;
			wwine11d_land=wwine11d*0.001774714*147;
			yam11d_land=yam11d*0.0018405549*110.32;

			aj11d_nr=aj11d*0.003990345*217;
			appl11d_nr=appl11d*0.0034017558*180.96;
			apric11d_nr=apric11d*0.05686998*39.07;
			artswt11d_nr=artswt11d*0*1;
			artyog11d_nr=artyog11d*0.0125144929*170;
			avo11d_nr=avo11d*0.030172608*100;
			bacon11d_nr=bacon11d*0.117502338*16;
			ban11d_nr=ban11d*0.006200169*118;
			bean11d_nr=bean11d*0.0246496767*115.47;
			beer11d_nr=beer11d*0.015149371*356;
			bfsh11d_nr=bfsh11d*0.0504055874*91;
			blueb11d_nr=blueb11d*0.017024641*74;
			bmain11d_nr=bmain11d*0.4242558113*140;
			bmix11d_nr=bmix11d*0.2846859284*84.54;
			brbar11d_nr=brbar11d*0.0992131992*34;
			brice11d_nr=brice11d*0.047486126*195;
			brocc11d_nr=brocc11d*0.03193931*78;
			bruss11d_nr=bruss11d*0.028510934*78;
			but11d_nr=but11d*0.162535323*5;
			cabb11d_nr=cabb11d*0.0107383841*70.23;
			cake11d_nr=cake11d*0.0398877829*80.2;
			cant11d_nr=cant11d*0.092947174*138;
			cauli11d_nr=cauli11d*0.051770669*62;
			ccar11d_nr=ccar11d*0.008627167*78;
			cdyw11d_nr=cdyw11d*0.0821441859*57;
			cdywo11d_nr=cdywo11d*0.0590949639*28;
			cel11d_nr=cel11d*0.009817945*20;
			cer11d_nr=cer11d*0.035826066*40.96;
			chksa11d_nr=chksa11d*0.1025204736*85;
			chowd11d_nr=chowd11d*0.0293518647*252;
			chwi11d_nr=chwi11d*0.0961357318*85;
			chwo11d_nr=chwo11d*0.1028308807*85;
			ckcer11d_nr=ckcer11d*0.074686726*240.6;
			coff11d_nr=coff11d*0.007151919*237;
			cofwh11d_nr=cofwh11d*0.0651848391*14;
			cokh11d_nr=cokh11d*0.0415858884*18.96;
			coknf11d_nr=coknf11d*0.0512620463*16.69;
			cokr11d_nr=cokr11d*0.0415185231*19.98;
			cola11d_nr=cola11d*0.029059467*368;
			corn11d_nr=corn11d*0.295453097*82;
			cotch11d_nr=cotch11d*0.028979379*113;
			crackot11d_nr=crackot11d*0.0306057473*19.8;
			crackww11d_nr=crackww11d*0.0527843192*20;
			cream11d_nr=cream11d*0.1120465002*8;
			crmch11d_nr=crmch11d*0.085849443*28;
			cspin11d_nr=cspin11d*0.020579069*90;
			ctdog11d_nr=ctdog11d*0.0348032782*50.72;
			ctuna11d_nr=ctuna11d*0*99;
			dchoc11d_nr=dchoc11d*0.064584206*41;
			dcofdk11d_nr=dcofdk11d*0.0194598108*480;
			decaf11d_nr=decaf11d*0.007151919*239;
			dkbr11d_nr=dkbr11d*0.0183073376*32.67;
			dkfsh11d_nr=dkfsh11d*0.0000693604*113;
			dog11d_nr=dog11d*0.6611281168*46.05;
			donut11d_nr=donut11d*0.0502229794*42;
			dress11d_nr=dress11d*0.0859862059*25;
			dtea11d_nr=dtea11d*0.00153102*237;
			egg11d_nr=egg11d*0.032725331*50;
			eggom11d_nr=eggom11d*0.032725331*50;
			eggpl11d_nr=eggpl11d*0.017250531*90;
			enbar11d_nr=enbar11d*0.0796708801*56;
			engl11d_nr=engl11d*0.0253673018*69.61;
			ensur11d_nr=ensur11d*0.1540973749*253;
			ffpop11d_nr=ffpop11d*0.0639281969*26.16;
			flaxd11d_nr=flaxd11d*0.059995418*7;
			flyog11d_nr=flyog11d*0.0276409266*170;
			fries11d_nr=fries11d*0.0296293079*170;
			garl11d_nr=garl11d*0.026750091*1;
			grfr11d_nr=grfr11d*0.015829361*128;
			grpep11d_nr=grpep11d*0.019887132*20;
			h2o11d_nr=h2o11d*0*237;
			hamb11d_nr=hamb11d*0.7205692994*85;
			hpbars11d_nr=hpbars11d*0.0561193369*50;
			icecr11d_nr=icecr11d*0.0286593215*132;
			ilett11d_nr=ilett11d*0.003959455*89;
			jam11d_nr=jam11d*0.0435506178*20;
			kale11d_nr=kale11d*0.0292818224*68;
			ketch11d_nr=ketch11d*0.0645322289*15;
			lbeer11d_nr=lbeer11d*0.022462861*354;
			lccaf11d_nr=lccaf11d*0*355;
			lcnoc11d_nr=lcnoc11d*0*355;
			liq11d_nr=liq11d*0.117164506*42;
			livb11d_nr=livb11d*0.325165069*114;
			livc11d_nr=livc11d*0.114504677*28;
			lmayo11d_nr=lmayo11d*0.04243353*15.31;
			m1or211d_nr=m1or211d*0.014948705*244;
			marg11d_nr=marg11d*0.0483062321*4.75;
			mayo11d_nr=mayo11d*0.0687023415*14;
			mchoc11d_nr=mchoc11d*0.064584206*44;
			mdrfr11d_nr=mdrfr11d*0.0357730155*34;
			mixv11d_nr=mixv11d*0.0860257478*91;
			muff11d_nr=muff11d*0.0303784075*78.45;
			oat11d_nr=oat11d*0.0610392977*231.02;
			oatbr11d_nr=oatbr11d*0.0085437671*4.89;
			ofish11d_nr=ofish11d*0.0001358028*113;
			oj11d_nr=oj11d*0.039248034*186;
			ojca11d_nr=ojca11d*0.039248034*186;
			oniog11d_nr=oniog11d*0.009904885*13.97;
			oniov11d_nr=oniov11d*0.009904885*110;
			onut11d_nr=onut11d*0.2322398959*28;
			ooil11d_nr=ooil11d*0.104142617*13.5;
			oran11d_nr=oran11d*0.019624017*131;
			osqua11d_nr=osqua11d*0.009600059*102;
			otch11d_nr=otch11d*0.141552*28;
			othjf11d_nr=othjf11d*0.0451396055*188.66;
			otsug11d_nr=otsug11d*0.029059467*370;
			pasta11d_nr=pasta11d*0.0875980704*140;
			pbut11d_nr=pbut11d*0.025580158*16;
			pcake11d_nr=pcake11d*0.0400764194*76;
			pchip11d_nr=pchip11d*0.134728676*28;
			peach11d_nr=peach11d*0.0079260945*116.5;
			peas11d_nr=peas11d*0.033804548*81.25;
			piehr11d_nr=piehr11d*0.033295877*123;
			pizza11d_nr=pizza11d*0.0857288679*173.8;
			plyog11d_nr=plyog11d*0.016724743*170;
			pmain11d_nr=pmain11d*0.1371756263*140.78;
			pmsan11d_nr=pmsan11d*0.491796877*56;
			pnut11d_nr=pnut11d*0.015537788*28;
			popc11d_nr=popc11d*0.0209342609*30.13;
			pot11d_nr=pot11d*0.0085837176*177.41;
			pretz11d_nr=pretz11d*0.1041011609*43;
			procm11d_nr=procm11d*0.491796877*54;
			prune11d_nr=prune11d*0.0313572187*59.28;
			prunj11d_nr=prunj11d*0.010586603*128;
			punch11d_nr=punch11d*0.0451372175*377.57;
			rais11d_nr=rais11d*0.0124248945*57.76;
			rcar11d_nr=rcar11d*0.01010611*36;
			rlett11d_nr=rlett11d*0.019553955*85;
			rspin11d_nr=rspin11d*0.020579069*30;
			rwine11d_nr=rwine11d*0.007747287*147;
			ryebr11d_nr=ryebr11d*0.0677661983*32;
			salsa11d_nr=salsa11d*0.0215385633*64;
			sbean11d_nr=sbean11d*0.026157366*68;
			sherb11d_nr=sherb11d*0.0041241689*143.42;
			shrim11d_nr=shrim11d*0.0004170198*85;
			skim11d_nr=skim11d*0.011589151*245;
			slimf11d_nr=slimf11d*0.0259026904*325;
			soy11d_nr=soy11d*0.0362806154*240;
			spbut11d_nr=spbut11d*0.2528438572*3.7;
			sroll11d_nr=sroll11d*0.0462870218*56.24;
			straw11d_nr=straw11d*0.008648323*76;
			tea11d_nr=tea11d*0.00153102*237;
			tofu11d_nr=tofu11d*0.0283523125*94.48;
			toj11d_nr=toj11d*0.0079128038*182;
			tom11d_nr=tom11d*0.009877622*40;
			tort11d_nr=tort11d*0.0343880973*54.24;
			tosau11d_nr=tosau11d*0.0361679175*128;
			tosou11d_nr=tosou11d*0.044117912*248;
			wgerm11d_nr=wgerm11d*0.002999771*7;
			whbr11d_nr=whbr11d*0.0642022291*25;
			whole11d_nr=whole11d*0.017694*244;
			wnut11d_nr=wnut11d*0.039434346*28;
			wrice11d_nr=wrice11d*0.030362447*158;
			wwine11d_nr=wwine11d*0.008770514*147;
			yam11d_nr=yam11d*0.0124034988*110.32;

			aj11d_bw=aj11d*0.000241379*217;
			appl11d_bw=appl11d*0.0001608334*180.96;
			apric11d_bw=apric11d*0.0022518798*39.07;
			artswt11d_bw=artswt11d*0*1;
			artyog11d_bw=artyog11d*0.0000885342*170;
			avo11d_bw=avo11d*0.000377333*100;
			bacon11d_bw=bacon11d*0.000511168*16;
			ban11d_bw=ban11d*0.000142647*118;
			bean11d_bw=bean11d*0.0000703377*115.47;
			beer11d_bw=beer11d*0.000301353*356;
			bfsh11d_bw=bfsh11d*0.0001344143*91;
			blueb11d_bw=blueb11d*0.000363044*74;
			bmain11d_bw=bmain11d*0.0039623753*140;
			bmix11d_bw=bmix11d*0.0023950348*84.54;
			brbar11d_bw=brbar11d*0.0002559876*34;
			brice11d_bw=brice11d*0.000142858*195;
			brocc11d_bw=brocc11d*0.0000344262*78;
			bruss11d_bw=bruss11d*0.0000283784*78;
			but11d_bw=but11d*0.001083624*5;
			cabb11d_bw=cabb11d*0.0000620733*70.23;
			cake11d_bw=cake11d*0.0001905403*80.2;
			cant11d_bw=cant11d*0.0000538668*138;
			cauli11d_bw=cauli11d*0.0000466667*62;
			ccar11d_bw=ccar11d*0.0000291493*78;
			cdyw11d_bw=cdyw11d*0.0001371885*57;
			cdywo11d_bw=cdywo11d*0.0004219151*28;
			cel11d_bw=cel11d*0.000010639*20;
			cer11d_bw=cer11d*0.0001115313*40.96;
			chksa11d_bw=chksa11d*0.0004455496*85;
			chowd11d_bw=chowd11d*0.0000838626*252;
			chwi11d_bw=chwi11d*0.0004182034*85;
			chwo11d_bw=chwo11d*0.0004473283*85;
			ckcer11d_bw=ckcer11d*0.0001787339*240.6;
			coff11d_bw=coff11d*0.0000090112*237;
			cofwh11d_bw=cofwh11d*0.0001197922*14;
			cokh11d_bw=cokh11d*0.0005540153*18.96;
			coknf11d_bw=coknf11d*0.0002741078*16.69;
			cokr11d_bw=cokr11d*0.0002009547*19.98;
			cola11d_bw=cola11d*0.0000171885*368;
			corn11d_bw=corn11d*0.010435042*82;
			cotch11d_bw=cotch11d*0.000193206*113;
			crackot11d_bw=crackot11d*0.0001537761*19.8;
			crackww11d_bw=crackww11d*0.0002755712*20;
			cream11d_bw=cream11d*0.0000563438*8;
			crmch11d_bw=crmch11d*0.000572359*28;
			cspin11d_bw=cspin11d*0.0000189189*90;
			ctdog11d_bw=ctdog11d*0.000168588*50.72;
			ctuna11d_bw=ctuna11d*0.000223233*99;
			dchoc11d_bw=dchoc11d*0.000004*41;
			dcofdk11d_bw=dcofdk11d*0.0000749281*480;
			decaf11d_bw=decaf11d*0.0000090112*239;
			dkbr11d_bw=dkbr11d*0.0000598536*32.67;
			dkfsh11d_bw=dkfsh11d*0.0000722687*113;
			dog11d_bw=dog11d*0.0060948*46.05;
			donut11d_bw=donut11d*0.0002436771*42;
			dress11d_bw=dress11d*0.0003411924*25;
			dtea11d_bw=dtea11d*0.0000075781*237;
			egg11d_bw=egg11d*0.000244*50;
			eggom11d_bw=eggom11d*0.000244*50;
			eggpl11d_bw=eggpl11d*0.0000315789*90;
			enbar11d_bw=enbar11d*0.0001973883*56;
			engl11d_bw=engl11d*0.0001287964*69.61;
			ensur11d_bw=ensur11d*0.0003315104*253;
			ffpop11d_bw=ffpop11d*0.0000503668*26.16;
			flaxd11d_bw=flaxd11d*0.000347*7;
			flyog11d_bw=flyog11d*0.0001352419*170;
			fries11d_bw=fries11d*0.00007459*170;
			garl11d_bw=garl11d*0.0000931034*1;
			grfr11d_bw=grfr11d*0.000180851*128;
			grpep11d_bw=grpep11d*0.0000512195*20;
			h2o11d_bw=h2o11d*0*237;
			hamb11d_bw=hamb11d*0.006729821*85;
			hpbars11d_bw=hpbars11d*0.0002676013*50;
			icecr11d_bw=icecr11d*0.000282935*132;
			ilett11d_bw=ilett11d*0.000143546*89;
			jam11d_bw=jam11d*0.0001522215*20;
			kale11d_bw=kale11d*0.0000199205*68;
			ketch11d_bw=ketch11d*0.0000667754*15;
			lbeer11d_bw=lbeer11d*0.000446833*354;
			lccaf11d_bw=lccaf11d*0*355;
			lcnoc11d_bw=lcnoc11d*0*355;
			liq11d_bw=liq11d*0.002330648*42;
			livb11d_bw=livb11d*0.003036908*114;
			livc11d_bw=livc11d*0.000498111*28;
			lmayo11d_bw=lmayo11d*0.000182758*15.31;
			m1or211d_bw=m1or211d*0.0000996632*244;
			marg11d_bw=marg11d*0.0001613459*4.75;
			mayo11d_bw=mayo11d*0.0002742127*14;
			mchoc11d_bw=mchoc11d*0.000004*44;
			mdrfr11d_bw=mdrfr11d*0.0013399013*34;
			mixv11d_bw=mixv11d*0.0021637309*91;
			muff11d_bw=muff11d*0.0002609291*78.45;
			oat11d_bw=oat11d*0.0000637921*231.02;
			oatbr11d_bw=oatbr11d*0.000014443*4.89;
			ofish11d_bw=ofish11d*0.0001141042*113;
			oj11d_bw=oj11d*0.00022*186;
			ojca11d_bw=ojca11d*0.00022*186;
			oniog11d_bw=oniog11d*0.0000115984*13.97;
			oniov11d_bw=oniov11d*0.0000115984*110;
			onut11d_bw=onut11d*0.0036706205*28;
			ooil11d_bw=ooil11d*0.002235987*13.5;
			oran11d_bw=oran11d*0.000157143*131;
			osqua11d_bw=osqua11d*0.0000003998*102;
			otch11d_bw=otch11d*0.000943728*28;
			othjf11d_bw=othjf11d*0.0004303543*188.66;
			otsug11d_bw=otsug11d*0.0000171885*370;
			pasta11d_bw=pasta11d*0.000506522*140;
			pbut11d_bw=pbut11d*0.0002019595*16;
			pcake11d_bw=pcake11d*0.0002151975*76;
			pchip11d_bw=pchip11d*0.0001636016*28;
			peach11d_bw=peach11d*0.0001952143*116.5;
			peas11d_bw=peas11d*0.000193664*81.25;
			piehr11d_bw=piehr11d*0.0001889622*123;
			pizza11d_bw=pizza11d*0.0004406647*173.8;
			plyog11d_bw=plyog11d*0.000111504*170;
			pmain11d_bw=pmain11d*0.0005967523*140.78;
			pmsan11d_bw=pmsan11d*0.004179456*56;
			pnut11d_bw=pnut11d*0.000214*28;
			popc11d_bw=popc11d*0.000019703*30.13;
			pot11d_bw=pot11d*0.0000403783*177.41;
			pretz11d_bw=pretz11d*0.0003330928*43;
			procm11d_bw=procm11d*0.004179456*54;
			prune11d_bw=prune11d*0.0010111609*59.28;
			prunj11d_bw=prunj11d*0.000341381*128;
			punch11d_bw=punch11d*0.0001755923*377.57;
			rais11d_bw=rais11d*0.000233901*57.76;
			rcar11d_bw=rcar11d*0.0000341463*36;
			rlett11d_bw=rlett11d*0.000041791*85;
			rspin11d_bw=rspin11d*0.0000189189*30;
			rwine11d_bw=rwine11d*0.000145844*147;
			ryebr11d_bw=ryebr11d*0.0003010794*32;
			salsa11d_bw=salsa11d*0.0001175911*64;
			sbean11d_bw=sbean11d*0.0000613636*68;
			sherb11d_bw=sherb11d*0.0000351939*143.42;
			shrim11d_bw=shrim11d*0.0002794154*85;
			skim11d_bw=skim11d*0.0000772649*245;
			slimf11d_bw=slimf11d*0.0001549556*325;
			soy11d_bw=soy11d*0.0001389572*240;
			spbut11d_bw=spbut11d*0.0008080164*3.7;
			sroll11d_bw=sroll11d*0.0002391528*56.24;
			straw11d_bw=straw11d*0.000125287*76;
			tea11d_bw=tea11d*0.0000075781*237;
			tofu11d_bw=tofu11d*0.0000958394*94.48;
			toj11d_bw=toj11d*0.0000429589*182;
			tom11d_bw=tom11d*0.000063*40;
			tort11d_bw=tort11d*0.0001993049*54.24;
			tosau11d_bw=tosau11d*0.0002352018*128;
			tosou11d_bw=tosou11d*0.0002174386*248;
			wgerm11d_bw=wgerm11d*0.00001735*7;
			whbr11d_bw=whbr11d*0.0002646753*25;
			whole11d_bw=whole11d*0.000117966*244;
			wnut11d_bw=wnut11d*0.002451*28;
			wrice11d_bw=wrice11d*0.0000913426*158;
			wwine11d_bw=wwine11d*0.000165106*147;
			yam11d_bw=yam11d*0.000004214441*110.32;

			aj11d_ghg=aj11d*0.000360101*217;
			appl11d_ghg=appl11d*0.0003034252*180.96;
			apric11d_ghg=apric11d*0.0009889542*39.07;
			artswt11d_ghg=artswt11d*0*1;
			artyog11d_ghg=artyog11d*0.000733269*170;
			avo11d_ghg=avo11d*0.001025447*100;
			bacon11d_ghg=bacon11d*0.007100609*16;
			ban11d_ghg=ban11d*0.000389051*118;
			bean11d_ghg=bean11d*0.0003014703*115.47;
			beer11d_ghg=beer11d*0.000353472*356;
			bfsh11d_ghg=bfsh11d*0.0019191423*91;
			blueb11d_ghg=blueb11d*0.000910606*74;
			bmain11d_ghg=bmain11d*0.0213848567*140;
			bmix11d_ghg=bmix11d*0.0148797834*84.54;
			brbar11d_ghg=brbar11d*0.0005777567*34;
			brice11d_ghg=brice11d*0.000724102*195;
			brocc11d_ghg=brocc11d*0.000578261*78;
			bruss11d_ghg=bruss11d*0.000357506*78;
			but11d_ghg=but11d*0.01019635*5;
			cabb11d_ghg=cabb11d*0.0002069925*70.23;
			cake11d_ghg=cake11d*0.0007911004*80.2;
			cant11d_ghg=cant11d*0.000264555*138;
			cauli11d_ghg=cauli11d*0.000685882*62;
			ccar11d_ghg=ccar11d*0.000114756*78;
			cdyw11d_ghg=cdyw11d*0.0010243686*57;
			cdywo11d_ghg=cdywo11d*0.0005461498*28;
			cel11d_ghg=cel11d*0.000146975*20;
			cer11d_ghg=cer11d*0.0002676099*40.96;
			chksa11d_ghg=chksa11d*0.0066817198*85;
			chowd11d_ghg=chowd11d*0.0010138288*252;
			chwi11d_ghg=chwi11d*0.0058128697*85;
			chwo11d_ghg=chwo11d*0.0058712541*85;
			ckcer11d_ghg=ckcer11d*0.00032121*240.6;
			coff11d_ghg=coff11d*0.000128446*237;
			cofwh11d_ghg=cofwh11d*0.0008405229*14;
			cokh11d_ghg=cokh11d*0.0016768327*18.96;
			coknf11d_ghg=coknf11d*0.0006054183*16.69;
			cokr11d_ghg=cokr11d*0.000461828*19.98;
			cola11d_ghg=cola11d*0.000141992*368;
			corn11d_ghg=corn11d*0.0000476614*82;
			cotch11d_ghg=cotch11d*0.001817967*113;
			crackot11d_ghg=crackot11d*0.0006678557*19.8;
			crackww11d_ghg=crackww11d*0.0003952762*20;
			cream11d_ghg=cream11d*0.0009348859*8;
			crmch11d_ghg=crmch11d*0.005385604*28;
			cspin11d_ghg=cspin11d*0.000446882*90;
			ctdog11d_ghg=ctdog11d*0.0019376147*50.72;
			ctuna11d_ghg=ctuna11d*0.004078555*99;
			dchoc11d_ghg=dchoc11d*0.00147731*41;
			dcofdk11d_ghg=dcofdk11d*0.0007294239*480;
			decaf11d_ghg=decaf11d*0.000128446*239;
			dkbr11d_ghg=dkbr11d*0.0000981617*32.67;
			dkfsh11d_ghg=dkfsh11d*0.0019026546*113;
			dog11d_ghg=dog11d*0.02284846*46.05;
			donut11d_ghg=donut11d*0.0005408238*42;
			dress11d_ghg=dress11d*0.0013419623*25;
			dtea11d_ghg=dtea11d*0.000036276*237;
			egg11d_ghg=egg11d*0.002039274*50;
			eggom11d_ghg=eggom11d*0.002039274*50;
			eggpl11d_ghg=eggpl11d*0.000464131*90;
			enbar11d_ghg=enbar11d*0.0008329998*56;
			engl11d_ghg=engl11d*0.0002017012*69.61;
			ensur11d_ghg=ensur11d*0.0030857698*253;
			ffpop11d_ghg=ffpop11d*0.0003421987*26.16;
			flaxd11d_ghg=flaxd11d*0.000297624*7;
			flyog11d_ghg=flyog11d*0.0009300856*170;
			fries11d_ghg=fries11d*0.0006380851*170;
			garl11d_ghg=garl11d*0.00108964*1;
			grfr11d_ghg=grfr11d*0.000816962*128;
			grpep11d_ghg=grpep11d*0.000322627*20;
			h2o11d_ghg=h2o11d*0*237;
			hamb11d_ghg=hamb11d*0.0266076412*85;
			hpbars11d_ghg=hpbars11d*0.0018468136*50;
			icecr11d_ghg=icecr11d*0.0017481216*132;
			ilett11d_ghg=ilett11d*0.00026813*89;
			jam11d_ghg=jam11d*0.0003355632*20;
			kale11d_ghg=kale11d*0.0004705406*68;
			ketch11d_ghg=ketch11d*0.0004115405*15;
			lbeer11d_ghg=lbeer11d*0.003093507*354;
			lccaf11d_ghg=lccaf11d*0*355;
			lcnoc11d_ghg=lcnoc11d*0*355;
			liq11d_ghg=liq11d*0.002733734*42;
			livb11d_ghg=livb11d*0.024160268*114;
			livc11d_ghg=livc11d*0.006044938*28;
			lmayo11d_ghg=lmayo11d*0.0008838943*15.31;
			m1or211d_ghg=m1or211d*0.000937779*244;
			marg11d_ghg=marg11d*0.0005905514*4.75;
			mayo11d_ghg=mayo11d*0.001408237*14;
			mchoc11d_ghg=mchoc11d*0.00147731*44;
			mdrfr11d_ghg=mdrfr11d*0.0010290437*34;
			mixv11d_ghg=mixv11d*0.0004064706*91;
			muff11d_ghg=muff11d*0.0006515993*78.45;
			oat11d_ghg=oat11d*0.0000778573*231.02;
			oatbr11d_ghg=oatbr11d*0.0000151954*4.89;
			ofish11d_ghg=ofish11d*0.0103062798*113;
			oj11d_ghg=oj11d*0.002138486*186;
			ojca11d_ghg=ojca11d*0.002138486*186;
			oniog11d_ghg=oniog11d*0.000099084*13.97;
			oniov11d_ghg=oniov11d*0.000099084*110;
			onut11d_ghg=onut11d*0.0026684083*28;
			ooil11d_ghg=ooil11d*0.0014*13.5;
			oran11d_ghg=oran11d*0.000677135*131;
			osqua11d_ghg=osqua11d*0.000005141*102;
			otch11d_ghg=otch11d*0.00888*28;
			othjf11d_ghg=othjf11d*0.002856417*188.66;
			otsug11d_ghg=otsug11d*0.000141992*370;
			pasta11d_ghg=pasta11d*0.0004344578*140;
			pbut11d_ghg=pbut11d*0.0005597433*16;
			pcake11d_ghg=pcake11d*0.0004197751*76;
			pchip11d_ghg=pchip11d*0.0011879669*28;
			peach11d_ghg=peach11d*0.0002183027*116.5;
			peas11d_ghg=peas11d*0.0008012215*81.25;
			piehr11d_ghg=piehr11d*0.0004106012*123;
			pizza11d_ghg=pizza11d*0.0030549691*173.8;
			plyog11d_ghg=plyog11d*0.001049196*170;
			pmain11d_ghg=pmain11d*0.0065525307*140.78;
			pmsan11d_ghg=pmsan11d*0.018017813*56;
			pnut11d_ghg=pnut11d*0.000573202*28;
			popc11d_ghg=popc11d*0.0001539169*30.13;
			pot11d_ghg=pot11d*0.0003949067*177.41;
			pretz11d_ghg=pretz11d*0.0004858035*43;
			procm11d_ghg=procm11d*0.018017813*54;
			prune11d_ghg=prune11d*0.0005257576*59.28;
			prunj11d_ghg=prunj11d*0.000165007*128;
			punch11d_ghg=punch11d*0.0004921373*377.57;
			rais11d_ghg=rais11d*0.0008353796*57.76;
			rcar11d_ghg=rcar11d*0.000134428*36;
			rlett11d_ghg=rlett11d*0.001382001*85;
			rspin11d_ghg=rspin11d*0.000446882*30;
			rwine11d_ghg=rwine11d*0.000773441*147;
			ryebr11d_ghg=ryebr11d*0.000378327*32;
			salsa11d_ghg=salsa11d*0.0004788509*64;
			sbean11d_ghg=sbean11d*0.000359087*68;
			sherb11d_ghg=sherb11d*0.0001894474*143.42;
			shrim11d_ghg=shrim11d*0.0096580581*85;
			skim11d_ghg=skim11d*0.000727024*245;
			slimf11d_ghg=slimf11d*0.0010424966*325;
			soy11d_ghg=soy11d*0.0005980743*240;
			spbut11d_ghg=spbut11d*0.0064191104*3.7;
			sroll11d_ghg=sroll11d*0.0006909734*56.24;
			straw11d_ghg=straw11d*0.000304086*76;
			tea11d_ghg=tea11d*0.000036276*237;
			tofu11d_ghg=tofu11d*0.0004521892*94.48;
			toj11d_ghg=toj11d*0.0001808448*182;
			tom11d_ghg=tom11d*0.000242508*40;
			tort11d_ghg=tort11d*0.0002511406*54.24;
			tosau11d_ghg=tosau11d*0.0008230959*128;
			tosou11d_ghg=tosou11d*0.0011337309*248;
			wgerm11d_ghg=wgerm11d*0.0000148812*7;
			whbr11d_ghg=whbr11d*0.0003585524*25;
			whole11d_ghg=whole11d*0.00111*244;
			wnut11d_ghg=wnut11d*0.000903896*28;
			wrice11d_ghg=wrice11d*0.000442319*158;
			wwine11d_ghg=wwine11d*0.000675458*147;
			yam11d_ghg=yam11d*0.0003530643*110.32;

			total_land=sum(aj11d_land,
			appl11d_land,
			apric11d_land,
			artswt11d_land,
			artyog11d_land,
			avo11d_land,
			bacon11d_land,
			ban11d_land,
			bean11d_land,
			beer11d_land,
			bfsh11d_land,
			blueb11d_land,
			bmain11d_land,
			bmix11d_land,
			brbar11d_land,
			brice11d_land,
			brocc11d_land,
			bruss11d_land,
			but11d_land,
			cabb11d_land,
			cake11d_land,
			cant11d_land,
			cauli11d_land,
			ccar11d_land,
			cdyw11d_land,
			cdywo11d_land,
			cel11d_land,
			cer11d_land,
			chksa11d_land,
			chowd11d_land,
			chwi11d_land,
			chwo11d_land,
			ckcer11d_land,
			coff11d_land,
			cofwh11d_land,
			cokh11d_land,
			coknf11d_land,
			cokr11d_land,
			cola11d_land,
			corn11d_land,
			cotch11d_land,
			crackot11d_land,
			crackww11d_land,
			cream11d_land,
			crmch11d_land,
			cspin11d_land,
			ctdog11d_land,
			ctuna11d_land,
			dchoc11d_land,
			dcofdk11d_land,
			decaf11d_land,
			dkbr11d_land,
			dkfsh11d_land,
			dog11d_land,
			donut11d_land,
			dress11d_land,
			dtea11d_land,
			egg11d_land,
			eggom11d_land,
			eggpl11d_land,
			enbar11d_land,
			engl11d_land,
			ensur11d_land,
			ffpop11d_land,
			flaxd11d_land,
			flyog11d_land,
			fries11d_land,
			garl11d_land,
			grfr11d_land,
			grpep11d_land,
			h2o11d_land,
			hamb11d_land,
			hpbars11d_land,
			icecr11d_land,
			ilett11d_land,
			jam11d_land,
			kale11d_land,
			ketch11d_land,
			lbeer11d_land,
			lccaf11d_land,
			lcnoc11d_land,
			liq11d_land,
			livb11d_land,
			livc11d_land,
			lmayo11d_land,
			m1or211d_land,
			marg11d_land,
			mayo11d_land,
			mchoc11d_land,
			mdrfr11d_land,
			mixv11d_land,
			muff11d_land,
			oat11d_land,
			oatbr11d_land,
			ofish11d_land,
			oj11d_land,
			ojca11d_land,
			oniog11d_land,
			oniov11d_land,
			onut11d_land,
			ooil11d_land,
			oran11d_land,
			osqua11d_land,
			otch11d_land,
			othjf11d_land,
			otsug11d_land,
			pasta11d_land,
			pbut11d_land,
			pcake11d_land,
			pchip11d_land,
			peach11d_land,
			peas11d_land,
			piehr11d_land,
			pizza11d_land,
			plyog11d_land,
			pmain11d_land,
			pmsan11d_land,
			pnut11d_land,
			popc11d_land,
			pot11d_land,
			pretz11d_land,
			procm11d_land,
			prune11d_land,
			prunj11d_land,
			punch11d_land,
			rais11d_land,
			rcar11d_land,
			rlett11d_land,
			rspin11d_land,
			rwine11d_land,
			ryebr11d_land,
			salsa11d_land,
			sbean11d_land,
			sherb11d_land,
			shrim11d_land,
			skim11d_land,
			slimf11d_land,
			soy11d_land,
			spbut11d_land,
			sroll11d_land,
			straw11d_land,
			tea11d_land,
			tofu11d_land,
			toj11d_land,
			tom11d_land,
			tort11d_land,
			tosau11d_land,
			tosou11d_land,
			wgerm11d_land,
			whbr11d_land,
			whole11d_land,
			wnut11d_land,
			wrice11d_land,
			wwine11d_land,
			yam11d_land);

			total_nr=sum(aj11d_nr,
			appl11d_nr,
			apric11d_nr,
			artswt11d_nr,
			artyog11d_nr,
			avo11d_nr,
			bacon11d_nr,
			ban11d_nr,
			bean11d_nr,
			beer11d_nr,
			bfsh11d_nr,
			blueb11d_nr,
			bmain11d_nr,
			bmix11d_nr,
			brbar11d_nr,
			brice11d_nr,
			brocc11d_nr,
			bruss11d_nr,
			but11d_nr,
			cabb11d_nr,
			cake11d_nr,
			cant11d_nr,
			cauli11d_nr,
			ccar11d_nr,
			cdyw11d_nr,
			cdywo11d_nr,
			cel11d_nr,
			cer11d_nr,
			chksa11d_nr,
			chowd11d_nr,
			chwi11d_nr,
			chwo11d_nr,
			ckcer11d_nr,
			coff11d_nr,
			cofwh11d_nr,
			cokh11d_nr,
			coknf11d_nr,
			cokr11d_nr,
			cola11d_nr,
			corn11d_nr,
			cotch11d_nr,
			crackot11d_nr,
			crackww11d_nr,
			cream11d_nr,
			crmch11d_nr,
			cspin11d_nr,
			ctdog11d_nr,
			ctuna11d_nr,
			dchoc11d_nr,
			dcofdk11d_nr,
			decaf11d_nr,
			dkbr11d_nr,
			dkfsh11d_nr,
			dog11d_nr,
			donut11d_nr,
			dress11d_nr,
			dtea11d_nr,
			egg11d_nr,
			eggom11d_nr,
			eggpl11d_nr,
			enbar11d_nr,
			engl11d_nr,
			ensur11d_nr,
			ffpop11d_nr,
			flaxd11d_nr,
			flyog11d_nr,
			fries11d_nr,
			garl11d_nr,
			grfr11d_nr,
			grpep11d_nr,
			h2o11d_nr,
			hamb11d_nr,
			hpbars11d_nr,
			icecr11d_nr,
			ilett11d_nr,
			jam11d_nr,
			kale11d_nr,
			ketch11d_nr,
			lbeer11d_nr,
			lccaf11d_nr,
			lcnoc11d_nr,
			liq11d_nr,
			livb11d_nr,
			livc11d_nr,
			lmayo11d_nr,
			m1or211d_nr,
			marg11d_nr,
			mayo11d_nr,
			mchoc11d_nr,
			mdrfr11d_nr,
			mixv11d_nr,
			muff11d_nr,
			oat11d_nr,
			oatbr11d_nr,
			ofish11d_nr,
			oj11d_nr,
			ojca11d_nr,
			oniog11d_nr,
			oniov11d_nr,
			onut11d_nr,
			ooil11d_nr,
			oran11d_nr,
			osqua11d_nr,
			otch11d_nr,
			othjf11d_nr,
			otsug11d_nr,
			pasta11d_nr,
			pbut11d_nr,
			pcake11d_nr,
			pchip11d_nr,
			peach11d_nr,
			peas11d_nr,
			piehr11d_nr,
			pizza11d_nr,
			plyog11d_nr,
			pmain11d_nr,
			pmsan11d_nr,
			pnut11d_nr,
			popc11d_nr,
			pot11d_nr,
			pretz11d_nr,
			procm11d_nr,
			prune11d_nr,
			prunj11d_nr,
			punch11d_nr,
			rais11d_nr,
			rcar11d_nr,
			rlett11d_nr,
			rspin11d_nr,
			rwine11d_nr,
			ryebr11d_nr,
			salsa11d_nr,
			sbean11d_nr,
			sherb11d_nr,
			shrim11d_nr,
			skim11d_nr,
			slimf11d_nr,
			soy11d_nr,
			spbut11d_nr,
			sroll11d_nr,
			straw11d_nr,
			tea11d_nr,
			tofu11d_nr,
			toj11d_nr,
			tom11d_nr,
			tort11d_nr,
			tosau11d_nr,
			tosou11d_nr,
			wgerm11d_nr,
			whbr11d_nr,
			whole11d_nr,
			wnut11d_nr,
			wrice11d_nr,
			wwine11d_nr,
			yam11d_nr);

			total_bw=sum(aj11d_bw,
			appl11d_bw,
			apric11d_bw,
			artswt11d_bw,
			artyog11d_bw,
			avo11d_bw,
			bacon11d_bw,
			ban11d_bw,
			bean11d_bw,
			beer11d_bw,
			bfsh11d_bw,
			blueb11d_bw,
			bmain11d_bw,
			bmix11d_bw,
			brbar11d_bw,
			brice11d_bw,
			brocc11d_bw,
			bruss11d_bw,
			but11d_bw,
			cabb11d_bw,
			cake11d_bw,
			cant11d_bw,
			cauli11d_bw,
			ccar11d_bw,
			cdyw11d_bw,
			cdywo11d_bw,
			cel11d_bw,
			cer11d_bw,
			chksa11d_bw,
			chowd11d_bw,
			chwi11d_bw,
			chwo11d_bw,
			ckcer11d_bw,
			coff11d_bw,
			cofwh11d_bw,
			cokh11d_bw,
			coknf11d_bw,
			cokr11d_bw,
			cola11d_bw,
			corn11d_bw,
			cotch11d_bw,
			crackot11d_bw,
			crackww11d_bw,
			cream11d_bw,
			crmch11d_bw,
			cspin11d_bw,
			ctdog11d_bw,
			ctuna11d_bw,
			dchoc11d_bw,
			dcofdk11d_bw,
			decaf11d_bw,
			dkbr11d_bw,
			dkfsh11d_bw,
			dog11d_bw,
			donut11d_bw,
			dress11d_bw,
			dtea11d_bw,
			egg11d_bw,
			eggom11d_bw,
			eggpl11d_bw,
			enbar11d_bw,
			engl11d_bw,
			ensur11d_bw,
			ffpop11d_bw,
			flaxd11d_bw,
			flyog11d_bw,
			fries11d_bw,
			garl11d_bw,
			grfr11d_bw,
			grpep11d_bw,
			h2o11d_bw,
			hamb11d_bw,
			hpbars11d_bw,
			icecr11d_bw,
			ilett11d_bw,
			jam11d_bw,
			kale11d_bw,
			ketch11d_bw,
			lbeer11d_bw,
			lccaf11d_bw,
			lcnoc11d_bw,
			liq11d_bw,
			livb11d_bw,
			livc11d_bw,
			lmayo11d_bw,
			m1or211d_bw,
			marg11d_bw,
			mayo11d_bw,
			mchoc11d_bw,
			mdrfr11d_bw,
			mixv11d_bw,
			muff11d_bw,
			oat11d_bw,
			oatbr11d_bw,
			ofish11d_bw,
			oj11d_bw,
			ojca11d_bw,
			oniog11d_bw,
			oniov11d_bw,
			onut11d_bw,
			ooil11d_bw,
			oran11d_bw,
			osqua11d_bw,
			otch11d_bw,
			othjf11d_bw,
			otsug11d_bw,
			pasta11d_bw,
			pbut11d_bw,
			pcake11d_bw,
			pchip11d_bw,
			peach11d_bw,
			peas11d_bw,
			piehr11d_bw,
			pizza11d_bw,
			plyog11d_bw,
			pmain11d_bw,
			pmsan11d_bw,
			pnut11d_bw,
			popc11d_bw,
			pot11d_bw,
			pretz11d_bw,
			procm11d_bw,
			prune11d_bw,
			prunj11d_bw,
			punch11d_bw,
			rais11d_bw,
			rcar11d_bw,
			rlett11d_bw,
			rspin11d_bw,
			rwine11d_bw,
			ryebr11d_bw,
			salsa11d_bw,
			sbean11d_bw,
			sherb11d_bw,
			shrim11d_bw,
			skim11d_bw,
			slimf11d_bw,
			soy11d_bw,
			spbut11d_bw,
			sroll11d_bw,
			straw11d_bw,
			tea11d_bw,
			tofu11d_bw,
			toj11d_bw,
			tom11d_bw,
			tort11d_bw,
			tosau11d_bw,
			tosou11d_bw,
			wgerm11d_bw,
			whbr11d_bw,
			whole11d_bw,
			wnut11d_bw,
			wrice11d_bw,
			wwine11d_bw,
			yam11d_bw);

			total_ghg=sum(aj11d_ghg,	
			appl11d_ghg,	
			apric11d_ghg,	
			artswt11d_ghg,	
			artyog11d_ghg,	
			avo11d_ghg,	
			bacon11d_ghg,	
			ban11d_ghg,	
			bean11d_ghg,	
			beer11d_ghg,	
			bfsh11d_ghg,	
			blueb11d_ghg,	
			bmain11d_ghg,	
			bmix11d_ghg,	
			brbar11d_ghg,	
			brice11d_ghg,	
			brocc11d_ghg,	
			bruss11d_ghg,	
			but11d_ghg,	
			cabb11d_ghg,	
			cake11d_ghg,	
			cant11d_ghg,	
			cauli11d_ghg,	
			ccar11d_ghg,	
			cdyw11d_ghg,	
			cdywo11d_ghg,	
			cel11d_ghg,	
			cer11d_ghg,	
			chksa11d_ghg,	
			chowd11d_ghg,	
			chwi11d_ghg,	
			chwo11d_ghg,	
			ckcer11d_ghg,	
			coff11d_ghg,	
			cofwh11d_ghg,	
			cokh11d_ghg,	
			coknf11d_ghg,	
			cokr11d_ghg,	
			cola11d_ghg,	
			corn11d_ghg,	
			cotch11d_ghg,	
			crackot11d_ghg,	
			crackww11d_ghg,	
			cream11d_ghg,	
			crmch11d_ghg,	
			cspin11d_ghg,	
			ctdog11d_ghg,	
			ctuna11d_ghg,	
			dchoc11d_ghg,	
			dcofdk11d_ghg,	
			decaf11d_ghg,	
			dkbr11d_ghg,	
			dkfsh11d_ghg,	
			dog11d_ghg,	
			donut11d_ghg,	
			dress11d_ghg,	
			dtea11d_ghg,	
			egg11d_ghg,	
			eggom11d_ghg,	
			eggpl11d_ghg,	
			enbar11d_ghg,	
			engl11d_ghg,	
			ensur11d_ghg,	
			ffpop11d_ghg,	
			flaxd11d_ghg,	
			flyog11d_ghg,	
			fries11d_ghg,	
			garl11d_ghg,	
			grfr11d_ghg,	
			grpep11d_ghg,	
			h2o11d_ghg,	
			hamb11d_ghg,	
			hpbars11d_ghg,	
			icecr11d_ghg,	
			ilett11d_ghg,	
			jam11d_ghg,	
			kale11d_ghg,	
			ketch11d_ghg,	
			lbeer11d_ghg,	
			lccaf11d_ghg,	
			lcnoc11d_ghg,	
			liq11d_ghg,	
			livb11d_ghg,	
			livc11d_ghg,	
			lmayo11d_ghg,	
			m1or211d_ghg,	
			marg11d_ghg,	
			mayo11d_ghg,	
			mchoc11d_ghg,	
			mdrfr11d_ghg,	
			mixv11d_ghg,	
			muff11d_ghg,	
			oat11d_ghg,	
			oatbr11d_ghg,	
			ofish11d_ghg,	
			oj11d_ghg,	
			ojca11d_ghg,	
			oniog11d_ghg,	
			oniov11d_ghg,	
			onut11d_ghg,	
			ooil11d_ghg,	
			oran11d_ghg,	
			osqua11d_ghg,	
			otch11d_ghg,	
			othjf11d_ghg,	
			otsug11d_ghg,	
			pasta11d_ghg,	
			pbut11d_ghg,	
			pcake11d_ghg,	
			pchip11d_ghg,	
			peach11d_ghg,	
			peas11d_ghg,	
			piehr11d_ghg,	
			pizza11d_ghg,	
			plyog11d_ghg,	
			pmain11d_ghg,	
			pmsan11d_ghg,	
			pnut11d_ghg,	
			popc11d_ghg,	
			pot11d_ghg,	
			pretz11d_ghg,	
			procm11d_ghg,	
			prune11d_ghg,	
			prunj11d_ghg,	
			punch11d_ghg,	
			rais11d_ghg,	
			rcar11d_ghg,	
			rlett11d_ghg,	
			rspin11d_ghg,	
			rwine11d_ghg,	
			ryebr11d_ghg,	
			salsa11d_ghg,	
			sbean11d_ghg,	
			sherb11d_ghg,	
			shrim11d_ghg,	
			skim11d_ghg,	
			slimf11d_ghg,	
			soy11d_ghg,	
			spbut11d_ghg,	
			sroll11d_ghg,	
			straw11d_ghg,	
			tea11d_ghg,	
			tofu11d_ghg,	
			toj11d_ghg,	
			tom11d_ghg,	
			tort11d_ghg,	
			tosau11d_ghg,	
			tosou11d_ghg,	
			wgerm11d_ghg,	
			whbr11d_ghg,	
			whole11d_ghg,	
			wnut11d_ghg,	
			wrice11d_ghg,	
			wwine11d_ghg,	
			yam11d_ghg);

			wgrn_ghg	=sum(		cer11d_ghg,	ckcer11d_ghg,	oat11d_ghg,	dkbr11d_ghg,	brice11d_ghg,	ryebr11d_ghg,	wgerm11d_ghg,	oatbr11d_ghg,	popc11d_ghg,	ffpop11d_ghg,	tort11d_ghg,	crackww11d_ghg);
			frut_ghg	=sum(	rais11d_ghg,	prune11d_ghg,	ban11d_ghg,	cant11d_ghg,	avo11d_ghg,	appl11d_ghg,	peach11d_ghg,	apric11d_ghg,	oran11d_ghg,	grfr11d_ghg,	straw11d_ghg,	blueb11d_ghg,	mdrfr11d_ghg);	
			vegt_ghg	=sum(	tom11d_ghg,	toj11d_ghg,	tosau11d_ghg,	tosou11d_ghg,	salsa11d_ghg,	brocc11d_ghg,	cabb11d_ghg,	cauli11d_ghg,	bruss11d_ghg,	rcar11d_ghg,	ccar11d_ghg,	mixv11d_ghg,	yam11d_ghg,	
					kale11d_ghg,	cspin11d_ghg,	rspin11d_ghg,	ilett11d_ghg,	rlett11d_ghg,	cel11d_ghg,	grpep11d_ghg,	oniog11d_ghg,	oniov11d_ghg,	corn11d_ghg,	garl11d_ghg,	osqua11d_ghg,	eggpl11d_ghg);	
			nuts_ghg	=sum(	pbut11d_ghg,	pnut11d_ghg,	wnut11d_ghg,	onut11d_ghg,	flaxd11d_ghg);									
			legu_ghg	=sum(	sbean11d_ghg,	tofu11d_ghg,	bean11d_ghg,	peas11d_ghg,	soy11d_ghg);									
			vego_ghg	=sum(		ooil11d_ghg,	dress11d_ghg);					
			teco_ghg	=sum(	tea11d_ghg,	dtea11d_ghg,	decaf11d_ghg,	coff11d_ghg);										
			frjc_ghg	=sum(		aj11d_ghg,	oj11d_ghg,	ojca11d_ghg,	prunj11d_ghg,	othjf11d_ghg);								
			rgrn_ghg	=sum(		whbr11d_ghg,	wrice11d_ghg,	crackot11d_ghg,	engl11d_ghg,	muff11d_ghg,	pcake11d_ghg,	pasta11d_ghg,	pretz11d_ghg);					
			pota_ghg	=sum(	fries11d_ghg,	pot11d_ghg,	pchip11d_ghg);											
			marg_ghg	=sum(	marg11d_ghg);									
			ssbs_ghg	=sum(	cola11d_ghg,	otsug11d_ghg,	punch11d_ghg);											
			swee_ghg	=sum(	mchoc11d_ghg,	dchoc11d_ghg,	cdyw11d_ghg,	cdywo11d_ghg,	coknf11d_ghg,	cokh11d_ghg,	cokr11d_ghg,	donut11d_ghg,	cake11d_ghg,	piehr11d_ghg,	sroll11d_ghg,	jam11d_ghg);		
			dbev_ghg	=sum(		lccaf11d_ghg,	lcnoc11d_ghg);											
			afat_ghg	=sum(		but11d_ghg,	spbut11d_ghg);							
			dair_ghg	=sum(	skim11d_ghg,	m1or211d_ghg,	whole11d_ghg,	sherb11d_ghg,	icecr11d_ghg,	plyog11d_ghg,	artyog11d_ghg,	flyog11d_ghg,	cream11d_ghg,	cotch11d_ghg,	crmch11d_ghg,	otch11d_ghg,	dcofdk11d_ghg);	
			eggs_ghg	=sum(	eggom11d_ghg,	egg11d_ghg);												
			fish_ghg	=sum(	ctuna11d_ghg,	bfsh11d_ghg,	dkfsh11d_ghg,	ofish11d_ghg,	shrim11d_ghg);									
			rmea_ghg	=sum(	bacon11d_ghg,	dog11d_ghg,	pmsan11d_ghg,	procm11d_ghg,	hamb11d_ghg,		bmix11d_ghg,	pmain11d_ghg,	bmain11d_ghg);					
			chik_ghg	=sum(	chwi11d_ghg,	chwo11d_ghg,	chksa11d_ghg,	ctdog11d_ghg);										
			wgrn_land	=sum(	cer11d_land,	ckcer11d_land,	oat11d_land,	dkbr11d_land,	brice11d_land,	ryebr11d_land,	wgerm11d_land,	oatbr11d_land,	popc11d_land,	ffpop11d_land,	tort11d_land,	crackww11d_land);
			frut_land	=sum(	rais11d_land,	prune11d_land,	ban11d_land,	cant11d_land,	avo11d_land,	appl11d_land,	peach11d_land,	apric11d_land,	oran11d_land,	grfr11d_land,	straw11d_land,	blueb11d_land,	mdrfr11d_land);	
			vegt_land	=sum(	tom11d_land,	toj11d_land,	tosau11d_land,	tosou11d_land,	salsa11d_land,	brocc11d_land,	cabb11d_land,	cauli11d_land,	bruss11d_land,	rcar11d_land,	ccar11d_land,	mixv11d_land,	yam11d_land,	
					kale11d_land,	cspin11d_land,	rspin11d_land,	ilett11d_land,	rlett11d_land,	cel11d_land,	grpep11d_land,	oniog11d_land,	oniov11d_land,	corn11d_land,	garl11d_land,	osqua11d_land,	eggpl11d_land);	
			nuts_land	=sum(	pbut11d_land,	pnut11d_land,	wnut11d_land,	onut11d_land,	flaxd11d_land);									
			legu_land	=sum(	sbean11d_land,	tofu11d_land,	bean11d_land,	peas11d_land,	soy11d_land);									
			vego_land	=sum(		ooil11d_land,	dress11d_land);					
			teco_land	=sum(	tea11d_land,	dtea11d_land,	decaf11d_land,	coff11d_land);										
			frjc_land	=sum(		aj11d_land,	oj11d_land,	ojca11d_land,	prunj11d_land,	othjf11d_land);								
			rgrn_land	=sum(		whbr11d_land,	wrice11d_land,	crackot11d_land,	engl11d_land,	muff11d_land,	pcake11d_land,	pasta11d_land,	pretz11d_land);					
			pota_land	=sum(	fries11d_land,	pot11d_land,	pchip11d_land);											
			marg_land	=sum(	marg11d_land);									
			ssbs_land	=sum(	cola11d_land,	otsug11d_land,	punch11d_land);											
			swee_land	=sum(	mchoc11d_land,	dchoc11d_land,	cdyw11d_land,	cdywo11d_land,	coknf11d_land,	cokh11d_land,	cokr11d_land,	donut11d_land,	cake11d_land,	piehr11d_land,	sroll11d_land,	jam11d_land);		
			dbev_land	=sum(		lccaf11d_land,	lcnoc11d_land);											
			afat_land	=sum(		but11d_land,	spbut11d_land);							
			dair_land	=sum(	skim11d_land,	m1or211d_land,	whole11d_land,	sherb11d_land,	icecr11d_land,	plyog11d_land,	artyog11d_land,	flyog11d_land,	cream11d_land,	cotch11d_land,	crmch11d_land,	otch11d_land,	dcofdk11d_land);	
			eggs_land	=sum(	eggom11d_land,	egg11d_land);												
			fish_land	=sum(	ctuna11d_land,	bfsh11d_land,	dkfsh11d_land,	ofish11d_land,	shrim11d_land);									
			rmea_land	=sum(	bacon11d_land,	dog11d_land,	pmsan11d_land,	procm11d_land,	hamb11d_land,	bmix11d_land,	pmain11d_land,	bmain11d_land);					
			chik_land	=sum(	chwi11d_land,	chwo11d_land,	chksa11d_land,	ctdog11d_land);										
			wgrn_bw	=sum(			cer11d_bw,	ckcer11d_bw,	oat11d_bw,	dkbr11d_bw,	brice11d_bw,	ryebr11d_bw,	wgerm11d_bw,	oatbr11d_bw,	popc11d_bw,	ffpop11d_bw,	tort11d_bw,	crackww11d_bw);
			frut_bw	=sum(	rais11d_bw,	prune11d_bw,	ban11d_bw,	cant11d_bw,	avo11d_bw,	appl11d_bw,	peach11d_bw,	apric11d_bw,	oran11d_bw,	grfr11d_bw,	straw11d_bw,	blueb11d_bw,	mdrfr11d_bw);	
			vegt_bw	=sum(	tom11d_bw,	toj11d_bw,	tosau11d_bw,	tosou11d_bw,	salsa11d_bw,	brocc11d_bw,	cabb11d_bw,	cauli11d_bw,	bruss11d_bw,	rcar11d_bw,	ccar11d_bw,	mixv11d_bw,	yam11d_bw,	
					kale11d_bw,	cspin11d_bw,	rspin11d_bw,	ilett11d_bw,	rlett11d_bw,	cel11d_bw,	grpep11d_bw,	oniog11d_bw,	oniov11d_bw,	corn11d_bw,	garl11d_bw,	osqua11d_bw,	eggpl11d_bw);	
			nuts_bw	=sum(	pbut11d_bw,	pnut11d_bw,	wnut11d_bw,	onut11d_bw,	flaxd11d_bw);									
			legu_bw	=sum(	sbean11d_bw,	tofu11d_bw,	bean11d_bw,	peas11d_bw,	soy11d_bw);									
			vego_bw	=sum(		ooil11d_bw,	dress11d_bw);					
			teco_bw	=sum(	tea11d_bw,	dtea11d_bw,	decaf11d_bw,	coff11d_bw);										
			frjc_bw	=sum(		aj11d_bw,	oj11d_bw,	ojca11d_bw,	prunj11d_bw,	othjf11d_bw);								
			rgrn_bw	=sum(		whbr11d_bw,	wrice11d_bw,	crackot11d_bw,	engl11d_bw,	muff11d_bw,	pcake11d_bw,	pasta11d_bw,	pretz11d_bw);					
			pota_bw	=sum(	fries11d_bw,	pot11d_bw,	pchip11d_bw);											
			marg_bw	=sum(	marg11d_bw);									
			ssbs_bw	=sum(	cola11d_bw,	otsug11d_bw,	punch11d_bw);											
			swee_bw	=sum(	mchoc11d_bw,	dchoc11d_bw,	cdyw11d_bw,	cdywo11d_bw,	coknf11d_bw,	cokh11d_bw,	cokr11d_bw,	donut11d_bw,	cake11d_bw,	piehr11d_bw,	sroll11d_bw,	jam11d_bw);		
			dbev_bw	=sum(		lccaf11d_bw,	lcnoc11d_bw);											
			afat_bw	=sum(		but11d_bw,	spbut11d_bw);							
			dair_bw	=sum(	skim11d_bw,	m1or211d_bw,	whole11d_bw,	sherb11d_bw,	icecr11d_bw,	plyog11d_bw,	artyog11d_bw,	flyog11d_bw,	cream11d_bw,	cotch11d_bw,	crmch11d_bw,	otch11d_bw,	dcofdk11d_bw);	
			eggs_bw	=sum(	eggom11d_bw,	egg11d_bw);												
			fish_bw	=sum(	ctuna11d_bw,	bfsh11d_bw,	dkfsh11d_bw,	ofish11d_bw,	shrim11d_bw);									
			rmea_bw	=sum(	bacon11d_bw,	dog11d_bw,	pmsan11d_bw,	procm11d_bw,	hamb11d_bw,	bmix11d_bw,	pmain11d_bw,	bmain11d_bw);					
			chik_bw	=sum(	chwi11d_bw,	chwo11d_bw,	chksa11d_bw,	ctdog11d_bw);

			wgrn_nr	=sum(			cer11d_nr,	ckcer11d_nr,	oat11d_nr,	dkbr11d_nr,	brice11d_nr,	ryebr11d_nr,	wgerm11d_nr,	oatbr11d_nr,	popc11d_nr,	ffpop11d_nr,	tort11d_nr,	crackww11d_nr);	
			frut_nr	=sum(	rais11d_nr,	prune11d_nr,	ban11d_nr,	cant11d_nr,	avo11d_nr,	appl11d_nr,	peach11d_nr,	apric11d_nr,	oran11d_nr,	grfr11d_nr,	straw11d_nr,	blueb11d_nr,	mdrfr11d_nr);		
			vegt_nr	=sum(	tom11d_nr,	toj11d_nr,	tosau11d_nr,	tosou11d_nr,	salsa11d_nr,	brocc11d_nr,	cabb11d_nr,	cauli11d_nr,	bruss11d_nr,	rcar11d_nr,	ccar11d_nr,	mixv11d_nr,	yam11d_nr,	osqua11d_nr,	eggpl11d_nr,
					kale11d_nr,	cspin11d_nr,	rspin11d_nr,	ilett11d_nr,	rlett11d_nr,	cel11d_nr,	grpep11d_nr,	oniog11d_nr,	oniov11d_nr,	corn11d_nr,	garl11d_nr);				
			nuts_nr	=sum(	pbut11d_nr,	pnut11d_nr,	wnut11d_nr,	onut11d_nr,	flaxd11d_nr);										
			legu_nr	=sum(	sbean11d_nr,	tofu11d_nr,	bean11d_nr,	peas11d_nr,	soy11d_nr);										
			vego_nr	=sum(		ooil11d_nr,	dress11d_nr);						
			teco_nr	=sum(	tea11d_nr,	dtea11d_nr,	decaf11d_nr,	coff11d_nr);											
			frjc_nr	=sum(		aj11d_nr,	oj11d_nr,	ojca11d_nr,	prunj11d_nr,	othjf11d_nr);									
			rgrn_nr	=sum(		whbr11d_nr,	wrice11d_nr,	crackot11d_nr,	engl11d_nr,	muff11d_nr,	pcake11d_nr,	pasta11d_nr,	pretz11d_nr);						
			pota_nr	=sum(	fries11d_nr,	pot11d_nr,	pchip11d_nr);												
			marg_nr	=sum(	marg11d_nr);										
			ssbs_nr	=sum(	cola11d_nr,	otsug11d_nr,	punch11d_nr);												
			swee_nr	=sum(	mchoc11d_nr,	dchoc11d_nr,	cdyw11d_nr,	cdywo11d_nr,	coknf11d_nr,	cokh11d_nr,	cokr11d_nr,	donut11d_nr,	cake11d_nr,	piehr11d_nr,	sroll11d_nr,	jam11d_nr);			
			dbev_nr	=sum(		lccaf11d_nr,	lcnoc11d_nr);												
			afat_nr	=sum(		but11d_nr,	spbut11d_nr);								
			dair_nr	=sum(	skim11d_nr,	m1or211d_nr,	whole11d_nr,	sherb11d_nr,	icecr11d_nr,	plyog11d_nr,	artyog11d_nr,	flyog11d_nr,	cream11d_nr,	cotch11d_nr,	crmch11d_nr,	otch11d_nr,	dcofdk11d_nr);		
			eggs_nr	=sum(	eggom11d_nr,	egg11d_nr);													
			fish_nr	=sum(	ctuna11d_nr,	bfsh11d_nr,	dkfsh11d_nr,	ofish11d_nr,	shrim11d_nr);										
			rmea_nr	=sum(	bacon11d_nr,	dog11d_nr,	pmsan11d_nr,	procm11d_nr,	hamb11d_nr,		bmix11d_nr,	pmain11d_nr,	bmain11d_nr);						
			chik_nr	=sum(	chwi11d_nr,	chwo11d_nr,	chksa11d_nr,	ctdog11d_nr);						
			proc sort;by id;run;
			proc means data=env N mean std min max ; var total_ghg; run; /*N=65629*/

/**************************** Read records from cleaned long dataset****************************/
libname here "&phdscoredir";
data nhs2phd; set here.nhs2phd(where=(interval=11)); keep id phd_11 phd_11_20; /*phdi here are carried forward from previous years if missing, data applied inclusion & exclusion criteria*/
														 phd_11_20= phd_11/20; run; 
			proc means data=nhs2phd N mean std min max ; var phd_11; run; /*N=90659*/



%ahei2010_9115(keep=id ahei2010_11 ahei2010_noETOH11);
			proc sort data=ahei2010_9115;by id;run;



/*AMED*/
%amed9115(keep= id amed_11); 
			proc sort data=amed9115;by id; run;
			data amed9115; set amed9115; amed11=amed_11; run;



/*DASH*/
libname DASH "&hpfs_dietscores/nhs2.dietqual";
		    data dash9111; set DASH.dash9111;  keep id 	dash11 ;   
			proc sort data=dash9111; by id; run;
		 

/*HEI2015*/
libname HEI2015 "&dietscore_dir/DIETSCORES/HEI2015";
		
		    data hei2015_9111; set HEI2015.nhshei11;  keep id hei11;  
		  
					proc sort data= hei2015_9111; by id; run;
/*PDI*/
%pdi9115(keep= id
				pdi_91		pdi_95		pdi_99		pdi_03		pdi_07		pdi_11		pdi_15
				hpdi_91		hpdi_95		hpdi_99		hpdi_03		hpdi_07		hpdi_11		hpdi_15
				updi_91		updi_95		updi_99		updi_03		updi_07		updi_11		updi_15
				fhpdi_91	fhpdi_95	fhpdi_99	fhpdi_03	fhpdi_07	fhpdi_11	fhpdi_15
				yhpdi_91	yhpdi_95	yhpdi_99	yhpdi_03	yhpdi_07	yhpdi_11	yhpdi_15
				phpdi_91	phpdi_95	phpdi_99	phpdi_03	phpdi_07	phpdi_11	phpdi_15
				fpyhpdi_91	fpyhpdi_95	fpyhpdi_99	fpyhpdi_03	fpyhpdi_07	fpyhpdi_11	fpyhpdi_15);

			proc sort data=pdi9115;by id; run;

			data pdi9115; set pdi9115; pdi11=pdi_11; hpdi11=hpdi_11; updi11=updi_11; run;
										
			/*data hPDI11;
		   infile "&pdi_dir/PDIs/NHS2/PLANTINDEX11NHS2MB.dat" lrecl=400;
		   input id 1-6
		    @8 pdi11 6.2
		    @18 hpdi11 6.2
		    @28 updi11 6.2 ; run;  
			proc sort nodupkey; by id; run;*/



%der8919(keep= id birthday age11 bmi11 smkdr11 race8905 eth8905 mrace8905 ethnic smkever agegp smk_ps smk_ct);
		        if mrace8905=1 then ethnic=1;/*'Caucasian'*/
		        else if mrace8905=2 then ethnic=2;/*'Afican'*/
		        else if mrace8905 in (3,4,5,6,7)  then ethnic=3;/*'Asian and others'*/
		        else ethnic=4;/*unknown*/
		        if smkdr11=1 then smkever=1;  *never;
		        else if smkdr11 in(2,3,4,5,6,7,8) then smkever=2; *past smoker;
		        else if smkdr11 in (9,10) then smkever=3; *current, 1-14 cigs ;
		        else if smkdr11=11 then smkever=4; *current, 15-24 cigs ;
		        else if smkdr11 in(12,13,14) then smkever=5; *current, 25+ cigs ;
		        else smkever=9; *missing;
		            agegp=int((age11-30)/5);     
		            if agegp<=0 then agegp=1;
		            if agegp>8 then agegp=8;
		     if smkever=2 then smk_ps=1;         /***past smker***/
		     else smk_ps=0;
		     if smkever=3 or smkever=4 or smkever=5 then smk_ct=1;             /**current smker**/
		     else smk_ct=0; 
			proc means data=der8919 N mean std min max ; var age11; run; /*N=113,776*/

%act8917(keep= id act09m actc09m);

%nur09(keep= id marry09 divor09 widow09 nvrmr09 separ09 dompa09 
             alone09 husb09 ofam09 othlv09 mchld09);
%nur11(keep= id mi11 db11 hbp11 str11 ang11 chol11 cabg11 
                       asp11 mvit11d mvit11 vite11d vite11     
                       can11    ocan11  brcn11   bcc11    scc11 ov11 colc11
                       ssri11  antid11 
                       hbptx11 thiaz11 lasix11 ccblo11 betab11 ace11 angio11 bprx11 
                       hchtx11  mev11 zoc11 crest11 prav11 lip11 ostat11 oclrx11 
                       dbtx11  insul11 metf11 glybur11 avand11 ohypo11
                       valiu11 tranq11 physc11 psexam11 cvd11);
                       mvit11=mvit11d;
                       vite11=vite11d;
                       can11=0;
                       if brcn11=1 or ocan11=1 or bcc11=1 or scc11=1 then can11=1;
                       if mi11=1 then mi11=1;else mi11=0;
                       if db11=1 then db11=1;else db11=0;
                       if str11=1 then str11=1;else str11=0;
                       if hbp11=1 then hbp11=1;else hbp11=0;
                       if chol11=1 then chol11=1;else chol11=0;
                       if mi11=1 or str11=1 or cabg11=1 then cvd11=1;else cvd11=0;
                       if ssri11 ne 1 then ssri11=0; if antid11 ne 1 then antid11=0; 
                       if thiaz11=1 or lasix11=1 or ccblo11=1 or betab11=1 or ace11=1 or angio11=1 or bprx11=1 then hbptx11=1; else hbptx11=0;
                       if mev11=1 or zoc11=1 or crest11=1 or prav11=1 or lip11=1 or ostat11=1 or oclrx11=1 then hchtx11=1; else hchtx11=0;
                       if  insul11=1 or ohypo11=1 then dbtx11=1; else dbtx11=0;
                       if valiu11=1 then tranq11=1; else tranq11=0;
                       if physc11=1 then psexam11=1;else psexam11=0;  
                       run;



data index11;
				merge der8919 (in=a) nhs2phd(in=b) env (in=c) /*nhs2phd include PHDI and unique ID*/
						/*diet scores*/ ahei2010_9115  amed9115 dash9111 hei2015_9111 pdi9115
						/*covariates*/	nur09 act8917 nur11 
						end=_end_;
				by id;

				/***PPP, pleaes update all the data according to the comments from the other program.
				Also, make sure to exclude following ineligible/ouptout people from all programs:
				1. birthday=.
				2. not in %der8919

				At some point %derXXXX is altered regarding ineligible of participants. So now we need to make sure data meet the above criteria.

				Your other program excluded the people as requried, so it's fine.
				*/
				if a and b and c;

				lgphdi11=log(phd_11);
				lgphdi11_20=log(phd_11/20);
				lgahei2010_noETOH11=log(ahei2010_noETOH11);

				if amed11=0 then lgamed11=log(0.0001); else lgamed11=log(amed11);
				if dash11=0 then lgdash11=log(0.0001); else lgdash11=log(dash11);
				if hei11=0  then lghei11=log(0.0001);  else lghei11=log(hei11);
				

				lgpdi11=log(pdi11);
				lghpdi11=log(hpdi11);
				lgupdi11=log(updi11);

				lgcalor11n=log(calor11n);

				lgtotal_land=log(total_land);
				lgtotal_nr=log(total_nr);
				lgtotal_bw=log(total_bw);
				lgtotal_ghg=log(total_ghg);

				total_ghg_std=(total_ghg/calor11n)*2500;
				total_land_std=(total_land/calor11n)*2500;
				total_nr_std=(total_nr/calor11n)*2500;
				total_bw_std=(total_bw/calor11n)*2500;

				if ethnic=1 then white=1;else white=0;
				if marry09=1 then marry=1;else marry=0;
				if mvit11=1 then mvit=1; else mvit=0;
				if act09m>70 then act09m=31.3;

				%beginex();
				   %exclude(birthday eq .);
				   %exclude(calor11n < 600); 
				   %exclude(calor11n > 3500);
				%output();
				%endex();
				run;


/*Checking values of important variables*/
				proc means N mean data=index11;
				var  wgrn_ghg frut_ghg vegt_ghg nuts_ghg legu_ghg vego_ghg teco_ghg
				     frjc_ghg rgrn_ghg pota_ghg marg_ghg ssbs_ghg swee_ghg dbev_ghg
				     afat_ghg dair_ghg eggs_ghg fish_ghg rmea_ghg chik_ghg total_ghg

				     wgrn_land frut_land vegt_land nuts_land legu_land vego_land teco_land
				     frjc_land rgrn_land pota_land marg_land ssbs_land swee_land dbev_land
				     afat_land dair_land eggs_land fish_land rmea_land chik_land total_land 

				     wgrn_nr frut_nr vegt_nr nuts_nr legu_nr vego_nr teco_nr
				     frjc_nr rgrn_nr pota_nr marg_nr ssbs_nr swee_nr dbev_nr
				     afat_nr dair_nr eggs_nr fish_nr rmea_nr chik_nr total_nr

				     wgrn_bw frut_bw vegt_bw nuts_bw legu_bw vego_bw teco_bw
				     frjc_bw rgrn_bw pota_bw marg_bw ssbs_bw swee_bw dbev_bw
				     afat_bw dair_bw eggs_bw fish_bw rmea_bw chik_bw total_bw

				     age11 bmi11 white marry smk_ps smk_ct act09m calor11n mvit hbp11 chol11 db11 cvd11 can11
				     phd_11 ahei2010_noETOH11 amed11 dash11 hei11 pdi11 hpdi11 updi11 ;
				run;







/*Checking distribution of variables*/
                ods graphics on/ width=8in height=10in;
                ods results off; ods listing close; ods pdf file="NHS2 environment and diet variables.pdf";

				proc univariate data=index11; 
					var total_ghg 		total_land 		total_nr 		total_bw 
						total_ghg_std 	total_land_std 	total_nr_std 	total_bw_std
						phd_11 			ahei2010_noETOH11 				updi11 pdi11 hpdi11;
					histogram / normal; run;

				ods graphics off; ods pdf close; ods listing; ods results on;



/*Calculate residuals of Environmental attributes after adjustment for calorie intake*/
proc glm data=index11; model lgtotal_land 	= lgcalor11n; output out=index11 r=lgtotal_landr; 	run;
proc glm data=index11; model lgtotal_nr 	= lgcalor11n; output out=index11 r=lgtotal_nrr;		run;
proc glm data=index11; model lgtotal_bw 	= lgcalor11n; output out=index11 r=lgtotal_bwr;		run;
proc glm data=index11; model lgtotal_ghg 	= lgcalor11n; output out=index11 r=lgtotal_ghgr;	run;


/*create quintiles of residuals of Environmental attributes*/
proc rank data=index11 out=index11 groups=5;
			var 	lgtotal_landr 	lgtotal_nrr 	lgtotal_bwr 	lgtotal_ghgr ;
			ranks 	total_landq 	total_nrq 		total_bwq 		total_ghgq   ;	run;


/*Calculate residuals of dietary scores after adjustment for calorie intake*/
proc glm data=index11;model lgphdi11 			 = lgcalor11n;output out=index11 r=lgphdi11r;		run;
proc glm data=index11;model lgphdi11_20 		 = lgcalor11n;output out=index11 r=lgphdi11r_20;	run;
proc glm data=index11;model lgahei2010_noETOH11 = lgcalor11n;output out=index11 r=lgahei2010r;		run;
proc glm data=index11;model lgamed11 			 = lgcalor11n;output out=index11 r=lgamed11r;		run;
proc glm data=index11;model lgdash11 			 = lgcalor11n;output out=index11 r=lgdash11r;		run;
proc glm data=index11;model lghei11 			 = lgcalor11n;output out=index11 r=lghei11r;		run;
proc glm data=index11;model lgpdi11 			 = lgcalor11n;output out=index11 r=lgpdi11r;		run;
proc glm data=index11;model lghpdi11 			 = lgcalor11n;output out=index11 r=lghpdi11r;		run;
proc glm data=index11;model lgupdi11 			 = lgcalor11n;output out=index11 r=lgupdi11r;		run;


/*create quintiles of residuals of diet score*/
proc rank data=index11 out=index11 groups=5;
var 	lgphdi11r lgphdi11r_20 	lgpdi11r 	lghpdi11r 	lgupdi11r 	lgahei2010r 	lgamed11r	lgdash11r	lghei11r	phd_11 		pdi11	hpdi11	updi11	ahei2010_noETOH11	amed11	dash11	hei11 ;
ranks  	phdi11rq  phdi11rq_20 	pdi11rq 	hpdi11rq 	updi11rq 	ahei2010rq  	amed11rq	dash11rq	hei11rq		phd_11q		pdi11q	hpdi11q	updi11q	ahei2010_noETOH11q	amed11q	dash11q	hei11q; run;



/*Median of each quintiles of residuals of diet score for p-trend*/
proc means data=index11 median;class phd_11q;		var phd_11;			run;

proc means data=index11 median;class phdi11rq;		var phd_11;			run;
proc means data=index11 median;class pdi11rq;		var pdi11;			run;
proc means data=index11 median;class hpdi11rq;		var hpdi11;			run;
proc means data=index11 median;class updi11rq;		var updi11;			run;
proc means data=index11 median;class ahei2010rq;	var ahei2010_noETOH11;run;
proc means data=index11 median;class amed11rq;		var amed11;			run;
proc means data=index11 median;class dash11rq;		var dash11;			run;
proc means data=index11 median;class hei11rq;		var hei11;			run;

data index11;
set index11;

			if phd_11q =0 then phd_11qtrend =68.8880000;
			if phd_11q =1 then phd_11qtrend =79.4400000;
			if phd_11q =2 then phd_11qtrend =86.9380000;
			if phd_11q =3 then phd_11qtrend =94.3425000;
			if phd_11q =4 then phd_11qtrend =105.1150000;

			if phdi11rq =0 then phdi11mdn =68.8880000;
			if phdi11rq =1 then phdi11mdn =79.4400000;
			if phdi11rq =2 then phdi11mdn =86.9380000;
			if phdi11rq =3 then phdi11mdn =94.3420000;
			if phdi11rq =4 then phdi11mdn =105.1145000;

			if pdi11rq =0 then pdi11mdn =45;
			if pdi11rq =1 then pdi11mdn =51;
			if pdi11rq =2 then pdi11mdn =54;
			if pdi11rq =3 then pdi11mdn =57;
			if pdi11rq =4 then pdi11mdn =62;

			if hpdi11rq =0 then hpdi11mdn =45;
			if hpdi11rq =1 then hpdi11mdn =51;
			if hpdi11rq =2 then hpdi11mdn =55;
			if hpdi11rq =3 then hpdi11mdn =59;
			if hpdi11rq =4 then hpdi11mdn =66;

			if updi11rq =0 then updi11mdn =42;
			if updi11rq =1 then updi11mdn =49;
			if updi11rq =2 then updi11mdn =53;
			if updi11rq =3 then updi11mdn =57;
			if updi11rq =4 then updi11mdn =64;

			if ahei2010rq =0 then ahei2010mdn =43.5115000;
			if ahei2010rq =1 then ahei2010mdn =52.7380000;
			if ahei2010rq =2 then ahei2010mdn =59.3575000;
			if ahei2010rq =3 then ahei2010mdn =66.1060000;
			if ahei2010rq =4 then ahei2010mdn =75.3850000;

			if amed11rq =0 then amed11mdn =1;
			if amed11rq =1 then amed11mdn =3;
			if amed11rq =2 then amed11mdn =5;
			if amed11rq =3 then amed11mdn =5;
			if amed11rq =4 then amed11mdn =6;

			if dash11rq =0 then dash11mdn =16;
			if dash11rq =1 then dash11mdn =21;
			if dash11rq =2 then dash11mdn =24;
			if dash11rq =3 then dash11mdn =26;
			if dash11rq =4 then dash11mdn =30;

			if hei11rq =0 then hei11mdn =59.8467101;
			if hei11rq =1 then hei11mdn =69.8263255;
			if hei11rq =2 then hei11mdn =76.0788082;
			if hei11rq =3 then hei11mdn =81.6481551;
			if hei11rq =4 then hei11mdn =88.1220728;
			run;


libname out "&workdir/";
data out.nhs2_env; set index11; run; 


/***************************************************************************/
/**************************Descriptive analysis************************************/
/****************************************************************************/



/*Environmental attributes by quintiles of diet score*/
			proc means data=index11 N Mean Std StdErr Min p5 p10 p25 p50 p75 p90 p95 max  stackods; 
					class phd_11q; 
					var phd_11 
						total_ghg_std 	total_land_std 	total_nr_std 	total_bw_std 
						total_ghg 		total_land 		total_nr 		total_bw;
					ods output summary=mean_env_q; run;

			proc means data=index11 N Mean Std StdErr Min p5 p10 p25 p50 p75 p90 p95 max  stackods; 
					var phd_11 /*no class*/
						total_ghg_std 	total_land_std 	total_nr_std 	total_bw_std
						total_ghg 		total_land 		total_nr 		total_bw;
					ods output summary=mean_env_all; run;

			data mean_env_q; 	set mean_env_q; 	val=put(p50,4.2)|| ' (' ||put(p25,4.2)|| '-' ||put(p75,4.2)|| ')';run;
			data mean_env_all; 	set mean_env_all; 	val=put(p50,4.2)|| ' (' ||put(p25,4.2)|| '-' ||put(p75,4.2)|| ')';run;

			proc export data=mean_env_all   outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="mean_env_all" ;run;		
			proc export data=mean_env_q     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="mean_env_q"   ;run;

%macro mean_dietscore(score,num);

			proc means data=index11 N Mean Std StdErr Min p5 p10 p25 p50 p75 p90 p95 max  stackods; 
					class &score.q; 
					var &score.;
					ods output summary=x; run;

			data x; set x; val=put(p50,4.2)|| ' (' ||put(p25,4.2)|| '-' ||put(p75,4.2)|| ')'; strata= &score.q; run;
			data x; set x; keep strata NObs variable val; run;

			proc sort data=x;by strata; run;

			proc transpose data=x out=mean_diet_q&num.;
			var NObs val ;
			id strata;	run;

			data mean_diet_q&num.; length diet $20; set mean_diet_q&num.; diet="&score."; run;

			proc datasets; delete x ; run;
				
%mend;

			%mean_dietscore(phd_11,1);
			%mean_dietscore(ahei2010_noETOH11,2);
			%mean_dietscore(amed11,3);
			%mean_dietscore(dash11,4);
			%mean_dietscore(hei11,5);
			%mean_dietscore(pdi11,6);
			%mean_dietscore(hpdi11,7);
			%mean_dietscore(updi11,8);

			data mean_diet_q; set mean_diet_q1-mean_diet_q8; run;
			proc export data=mean_diet_q     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="mean_diet_q"   ;run;





/*Table 1 by quintiles of each Environmental attributes*/
			%table1(data=index11,
			        agegroup =  agegp,
			        exposure =  total_ghgq,
			        varlist  =  total_ghg phd_11 ahei2010_noETOH11 amed11 dash11 hei11 pdi11 hpdi11 updi11 age11 bmi11 white marry smk_ps smk_ct act09m calor11n mvit hbp11 chol11 db11 cvd11 can11,                                                    
			        noadj    =  age11 ,     
			        cat      =  white smk_ps smk_ct marry mvit hbp11 chol11 db11 cvd11 can11, 
			        rtftitle =  Characteristics in the NHS2 2011, 
			        landscape=  F,                               
			        file     =  nhs2.table1.ghg, 
			        dec      =  1,
			        uselbl   =  F,
			        pctn     =  pctn);run;

			%table1(data=index11,
			        agegroup =  agegp,
			        exposure =  total_landq,
			        varlist  =  total_land phd_11 ahei2010_noETOH11 amed11 dash11 hei11 pdi11 hpdi11 updi11 age11 bmi11 white marry smk_ps smk_ct act09m calor11n mvit hbp11 chol11 db11 cvd11 can11,                                                    
			        noadj    =  age11 ,     
			        cat      =  white smk_ps smk_ct marry mvit hbp11 chol11 db11 cvd11 can11, 
			        rtftitle =  Characteristics in the NHS2 2011, 
			        landscape=  F,                               
			        file     =  nhs2.table1.land, 
			        dec      =  1,
			        uselbl   =  F,
			        pctn     =  pctn);run;

			%table1(data=index11,
			        agegroup =  agegp,
			        exposure =  total_nrq,
			        varlist  =  total_nr phd_11 ahei2010_noETOH11 amed11 dash11 hei11 pdi11 hpdi11 updi11 age11 bmi11 white marry smk_ps smk_ct act09m calor11n mvit hbp11 chol11 db11 cvd11 can11,                                                    
			        noadj    =  age11 ,     
			        cat      =  white smk_ps smk_ct marry mvit hbp11 chol11 db11 cvd11 can11, 
			        rtftitle =  Characteristics in the NHS2 2011, 
			        landscape=  F,                               
			        file     =  nhs2.table1.nr, 
			        dec      =  1,
			        uselbl   =  F,
			        pctn     =  pctn);run;

			%table1(data=index11,
			        agegroup =  agegp,
			        exposure =  total_bwq,
			        varlist  =  total_bw phd_11 ahei2010_noETOH11 amed11 dash11 hei11 pdi11 hpdi11 updi11 age11 bmi11 white marry smk_ps smk_ct act09m calor11n mvit hbp11 chol11 db11 cvd11 can11,                                                    
			        noadj    =  age11 ,     
			        cat      =  white smk_ps smk_ct marry mvit hbp11 chol11 db11 cvd11 can11, 
			        rtftitle =  Characteristics in the NHS2 2011, 
			        landscape=  F,                               
			        file     =  nhs2.table1.bw, 
			        dec      =  1,
			        uselbl   =  F,
			        pctn     =  pctn);run;





/***************************************************************************/
/**************************Main analysis************************************/
/****************************************************************************/


/*Simple model (not rerisual)*/

				%macro regress(outcome,expo,num);

						data x1 x2 regress&num.; stop; run;

						ODS OUTPUT ParameterEstimates= x1;
						proc reg data=index11 ;
						model &outcome.=&expo./ clb;	run;
						
								data x1; set x1; where index(variable,"&expo."); length energy $10; energy="unadj";run;

						ODS OUTPUT ParameterEstimates= x2;
						proc reg data=index11 ;
						model &outcome.=&expo. calor11n/ clb; run;
						
								data x2; set x2;where index(variable,"&expo."); length energy $10; energy="adj";run;
						
						data regress&num.; set x1 x2;
						 coef=put(Estimate,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')'; run;

				%mend;



				%regress(total_ghg_std, 	phd_11,1);
				%regress(total_nr_std, 		phd_11,2);
				%regress(total_land_std, 	phd_11,3);
				%regress(total_bw_std, 		phd_11,4);


				%regress(total_ghg, 	phd_11,5);
				%regress(total_nr, 		phd_11,6);
				%regress(total_land, 	phd_11,7);
				%regress(total_bw, 		phd_11,8);

				data regress; set regress1-regress8;
				proc export data=regress     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="continuous PHDI" ;run;

				%regress(total_ghg_std, 	phd_11_20,1);
				%regress(total_nr_std, 		phd_11_20,2);
				%regress(total_land_std, 	phd_11_20,3);
				%regress(total_bw_std, 		phd_11_20,4);

				%regress(total_ghg, 	phd_11_20,5);
				%regress(total_nr, 		phd_11_20,6);
				%regress(total_land, 	phd_11_20,7);
				%regress(total_bw, 		phd_11_20,8);



				data regress; set regress1-regress8;
				proc export data=regress     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="continuous PHDI_scale20" ;run;




				%macro quintile(outcome,expo,num);

						data x1 x2 y1 y2 quintile&num. quintile_mean&num.; stop; run;

						ODS OUTPUT LSMeanCL= x1;
						ODS OUTPUT ParameterEstimates= y1;

						proc glm data=index11; class &expo.(ref=first);
						model &outcome.=&expo./solution CLPARM;	
						lsmeans &expo./cl; run;
						
								data x1; set x1;length energy $20; energy="unadj";run;
								data y1; set y1;where index(parameter,"&expo."); length energy $20; energy="unadj";run;




						ODS OUTPUT LSMeanCL= x2;
						ODS OUTPUT ParameterEstimates= y2;

						proc glm data=index11; class &expo.(ref=first);
						model &outcome.=&expo. calor11n/solution CLPARM;	
						lsmeans &expo./cl; run;
						
								data x2; set x2;length energy $20; energy="adj";run;
								data y2; set y2;where index(parameter,"&expo."); length energy $20; energy="adj";run;
						
						data quintile_mean&num.; set x1 x2;
							mean= put(LSMean,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')'; run;

						data quintile&num.; set y1 y2;
							coef=put(Estimate,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')'; run;

				%mend;
				%quintile(total_ghg_std, 	phd_11q,1);
				%quintile(total_nr_std, 	phd_11q,2);
				%quintile(total_land_std, 	phd_11q,3);
				%quintile(total_bw_std, 	phd_11q,4);

				%quintile(total_ghg, 	phd_11q,5);
				%quintile(total_nr, 	phd_11q,6);
				%quintile(total_land, 	phd_11q,7);
				%quintile(total_bw, 	phd_11q,8);

				data quintile; set quintile1-quintile8;
				proc export data=quintile     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="quintile PHDI" ;run;



				data quintile_mean; set quintile_mean1-quintile_mean8;
				proc export data=quintile_mean   outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="quintile PHDI_mean" ;run;




				/*p-trend for quintiles*/	

				%regress(total_ghg_std, 	phd_11qtrend,1);
				%regress(total_nr_std, 		phd_11qtrend,2);
				%regress(total_land_std, 	phd_11qtrend,3);
				%regress(total_bw_std, 		phd_11qtrend,4);

				%regress(total_ghg, 	phd_11qtrend,5);
				%regress(total_nr, 		phd_11qtrend,6);
				%regress(total_land, 	phd_11qtrend,7);
				%regress(total_bw, 		phd_11qtrend,8);

				data regress; set regress1-regress8;
				proc export data=regress     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="quintile PHDI_trend" ;run;





/* Residual method from Dong Wang*/
				%macro adjmean(var2, var1);

						proc glm data=index11;
						class &var1;
						model &var2= &var1 calor11n/solution;
						lsmeans &var1/cl out=adj_mean;
						run;
						quit;

						data &var1.&var2.;length diet env $20;
						set adj_mean;
						rename &var1.=strata;
						diet="&var1.";
						env="&var2.";
						run;
				%mend;


				%adjmean(total_ghg_std, 	phdi11rq);
				%adjmean(total_nr_std, 		phdi11rq);
				%adjmean(total_land_std, 	phdi11rq);
				%adjmean(total_bw_std, 		phdi11rq);

				%adjmean(total_ghg_std, pdi11rq);
				%adjmean(total_nr_std, pdi11rq);
				%adjmean(total_land_std, pdi11rq);
				%adjmean(total_bw_std, pdi11rq);

				%adjmean(total_ghg_std, hpdi11rq);
				%adjmean(total_nr_std, hpdi11rq);
				%adjmean(total_land_std, hpdi11rq);
				%adjmean(total_bw_std, hpdi11rq);

				%adjmean(total_ghg_std, updi11rq);
				%adjmean(total_nr_std, updi11rq);
				%adjmean(total_land_std, updi11rq);
				%adjmean(total_bw_std, updi11rq);

				%adjmean(total_ghg_std, ahei2010rq);
				%adjmean(total_nr_std, ahei2010rq);
				%adjmean(total_land_std, ahei2010rq);
				%adjmean(total_bw_std, ahei2010rq);


				%adjmean(total_ghg_std, amed11rq);
				%adjmean(total_nr_std, amed11rq);
				%adjmean(total_land_std, amed11rq);
				%adjmean(total_bw_std, amed11rq);

				%adjmean(total_ghg_std, dash11rq);
				%adjmean(total_nr_std, dash11rq);
				%adjmean(total_land_std, dash11rq);
				%adjmean(total_bw_std, dash11rq);

				%adjmean(total_ghg_std, hei11rq);
				%adjmean(total_nr_std, hei11rq);
				%adjmean(total_land_std, hei11rq);
				%adjmean(total_bw_std, hei11rq);


data all_adjmean;
set 
				phdi11rqtotal_ghg_std
				phdi11rqtotal_nr_std
				phdi11rqtotal_land_std
				phdi11rqtotal_bw_std

				pdi11rqtotal_ghg_std
				pdi11rqtotal_nr_std
				pdi11rqtotal_land_std
				pdi11rqtotal_bw_std

				hpdi11rqtotal_ghg_std
				hpdi11rqtotal_nr_std
				hpdi11rqtotal_land_std
				hpdi11rqtotal_bw_std

				updi11rqtotal_ghg_std
				updi11rqtotal_nr_std
				updi11rqtotal_land_std
				updi11rqtotal_bw_std

				ahei2010rqtotal_ghg_std
				ahei2010rqtotal_nr_std
				ahei2010rqtotal_land_std
				ahei2010rqtotal_bw_std

				amed11rqtotal_ghg_std
				amed11rqtotal_nr_std
				amed11rqtotal_land_std
				amed11rqtotal_bw_std

				dash11rqtotal_ghg_std
				dash11rqtotal_nr_std
				dash11rqtotal_land_std
				dash11rqtotal_bw_std

				hei11rqtotal_ghg_std
				hei11rqtotal_nr_std
				hei11rqtotal_land_std
				hei11rqtotal_bw_std
				;
				LB=LSMEAN-1.96*(STDERR*7);
				UB=LSMEAN+1.96*(STDERR*7);
				if _NAME_="total_bw_std" then do;
				adj_mean=put(LSMEAN,4.2)|| ' (' ||put(LB,4.2)|| ', ' ||put(UB,4.2)|| ')'; /*2 decimals for blue water as the value <1 */
				end;
				if _NAME_^="total_bw_std" then do;
				adj_mean=put(LSMEAN,4.1)|| ' (' ||put(LB,4.1)|| ', ' ||put(UB,4.1)|| ')'; /*1 decimals for other environmental attributes as the value <1 */
				end;
				run;


			proc export data=all_adjmean     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="residual_quintile PHDI_mean" ;run;



/*Calculate p-trend*/

			%macro adjmean_ptrend(var2, var1);
			  ods output ParameterEstimates=trend;
			proc glm data=index11;
			model &var2= &var1 calor11n/solution;
			run;
			quit;
			ods output close;

			data &var2.&var1.;length parameter env $20;
			  set trend;
			  if Parameter="&var1.";
				 env="&var2.";
			run;
			%mend;

			%adjmean_ptrend(total_ghg_std, 	phdi11mdn);
			%adjmean_ptrend(total_nr_std, 		phdi11mdn);
			%adjmean_ptrend(total_land_std, 	phdi11mdn);
			%adjmean_ptrend(total_bw_std, 		phdi11mdn);

			%adjmean_ptrend(total_ghg_std, pdi11mdn);
			%adjmean_ptrend(total_nr_std, pdi11mdn);
			%adjmean_ptrend(total_land_std, pdi11mdn);
			%adjmean_ptrend(total_bw_std, pdi11mdn);

			%adjmean_ptrend(total_ghg_std, hpdi11mdn);
			%adjmean_ptrend(total_nr_std, hpdi11mdn);
			%adjmean_ptrend(total_land_std, hpdi11mdn);
			%adjmean_ptrend(total_bw_std, hpdi11mdn);

			%adjmean_ptrend(total_ghg_std, updi11mdn);
			%adjmean_ptrend(total_nr_std, updi11mdn);
			%adjmean_ptrend(total_land_std, updi11mdn);
			%adjmean_ptrend(total_bw_std, updi11mdn);

			%adjmean_ptrend(total_ghg_std, ahei2010mdn);
			%adjmean_ptrend(total_nr_std, ahei2010mdn);
			%adjmean_ptrend(total_land_std, ahei2010mdn);
			%adjmean_ptrend(total_bw_std, ahei2010mdn);

			%adjmean_ptrend(total_ghg_std, amed11mdn);
			%adjmean_ptrend(total_nr_std, amed11mdn);
			%adjmean_ptrend(total_land_std, amed11mdn);
			%adjmean_ptrend(total_bw_std, amed11mdn);

			%adjmean_ptrend(total_ghg_std, dash11mdn);
			%adjmean_ptrend(total_nr_std, dash11mdn);
			%adjmean_ptrend(total_land_std, dash11mdn);
			%adjmean_ptrend(total_bw_std, dash11mdn);

			%adjmean_ptrend(total_ghg_std, hei11mdn);
			%adjmean_ptrend(total_nr_std, hei11mdn);
			%adjmean_ptrend(total_land_std, hei11mdn);
			%adjmean_ptrend(total_bw_std, hei11mdn);

			data all_adjmean_ptrend;
			set 
						total_ghg_stdphdi11mdn
						total_nr_stdphdi11mdn
						total_land_stdphdi11mdn
						total_bw_stdphdi11mdn

						total_ghg_stdpdi11mdn
						total_nr_stdpdi11mdn
						total_land_stdpdi11mdn
						total_bw_stdpdi11mdn

						total_ghg_stdhpdi11mdn
						total_nr_stdhpdi11mdn
						total_land_stdhpdi11mdn
						total_bw_stdhpdi11mdn

						total_ghg_stdupdi11mdn
						total_nr_stdupdi11mdn
						total_land_stdupdi11mdn
						total_bw_stdupdi11mdn

						total_ghg_stdahei2010mdn
						total_nr_stdahei2010mdn
						total_land_stdahei2010mdn
						total_bw_stdahei2010mdn
						
						total_ghg_stdamed11mdn
						total_nr_stdamed11mdn
						total_land_stdamed11mdn
						total_bw_stdamed11mdn

						total_ghg_stddash11mdn
						total_nr_stddash11mdn
						total_land_stddash11mdn
						total_bw_stddash11mdn

						total_ghg_stdhei11mdn
						total_nr_stdhei11mdn
						total_land_stdhei11mdn
						total_bw_stdhei11mdn

						;

						z=abs(Estimate/(StdErr*7));
						prob = 2 * (1 - cdf("Normal", z)); 
						if prob <0.0001 					then prob_format = "<0.0001"; 
						if prob >=0.0001 and prob <0.001 	then prob_format = "<0.001"; 
						if prob >=0.001 and prob <0.01 	then prob_format = "<0.01"; 
						if prob >=0.01 and prob <0.05 		then prob_format = "<0.05"; 
						if prob >=0.05 						then prob_format = ">=0.05"; 
						
						run;


			proc export data=all_adjmean_ptrend     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="residual_quintile PHDI_trend" ;run;




/*************  Print Clean Table  ******************/

%macro table_env(mainin,trendin,diet1,diet2,dataout);

	data temp;
	set &mainin.;
	where diet in ("&diet1.");
	keep env strata adj_mean;	run;

	proc sort data=temp;by env; run;

	proc transpose data=temp out=temp_t;
	var adj_mean;
	by env;
	id strata;	run;

	data temp2;
	set &trendin.;
	where parameter in ("&diet2."); 
	keep env Prob_format prob;	run;

	proc sort data=temp2;by env; run;

	data &dataout.;
	merge temp_t temp2;
	by env;
	length diet $ 12;
	diet="&diet1.";	run;

	data &dataout.; set &dataout.; retain prob_format prob; run;

	proc datasets; delete temp temp_t temp2; run;
%mend;

	%table_env(all_adjmean,	all_adjmean_ptrend,	phdi11rq, 	phdi11mdn,	a1); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	ahei2010rq, ahei2010mdn,a2); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	amed11rq, 	amed11mdn,	a3); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	dash11rq, 	dash11mdn,	a4); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	hei11rq, 	hei11mdn,	a5); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	pdi11rq, 	pdi11mdn,	a6); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	hpdi11rq, 	hpdi11mdn,	a7); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	updi11rq, 	updi11mdn,	a8); 


	data main_all; set a1-a8; run;
	proc export data=main_all     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="table_PHDI_mean" ;run;


/*continuous diet scores*/


			%macro adjcon(var2,var1);

					data x1 ; stop; run;

					ODS OUTPUT ParameterEstimates= x1;
					proc reg data=index11 ;
					model &var2= &var1 calor11n/ clb; run;
						
					data &var1.&var2.;
					set x1; where index(variable,"&var1."); length env $20;
					env="&var1._adj";
					 coef=put(Estimate,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')';run;
					run;
			%mend;
			%adjcon(total_ghg_std, 		lgphdi11r);
			%adjcon(total_nr_std, 		lgphdi11r);
			%adjcon(total_land_std, 	lgphdi11r);
			%adjcon(total_bw_std, 		lgphdi11r);

			/*%adjcon(total_ghg_std, 		lgphdi11r_20);
			%adjcon(total_nr_std, 		lgphdi11r_20);
			%adjcon(total_land_std, 	lgphdi11r_20);
			%adjcon(total_bw_std, 		lgphdi11r_20);*/

			%adjcon(total_ghg_std, lgpdi11r);
			%adjcon(total_nr_std, lgpdi11r);
			%adjcon(total_land_std, lgpdi11r);
			%adjcon(total_bw_std, lgpdi11r);

			%adjcon(total_ghg_std, lghpdi11r);
			%adjcon(total_nr_std, lghpdi11r);
			%adjcon(total_land_std, lghpdi11r);
			%adjcon(total_bw_std, lghpdi11r);

			%adjcon(total_ghg_std, lgupdi11r);
			%adjcon(total_nr_std, lgupdi11r);
			%adjcon(total_land_std, lgupdi11r);
			%adjcon(total_bw_std, lgupdi11r);

			%adjcon(total_ghg_std, lgahei2010r);
			%adjcon(total_nr_std, lgahei2010r);
			%adjcon(total_land_std, lgahei2010r);
			%adjcon(total_bw_std, lgahei2010r);

			%adjcon(total_ghg_std, lgamed11r);
			%adjcon(total_nr_std, lgamed11r);
			%adjcon(total_land_std, lgamed11r);
			%adjcon(total_bw_std, lgamed11r);

			%adjcon(total_ghg_std, lgdash11r);
			%adjcon(total_nr_std, lgdash11r);
			%adjcon(total_land_std, lgdash11r);
			%adjcon(total_bw_std, lgdash11r);

			%adjcon(total_ghg_std, lghei11r);
			%adjcon(total_nr_std, lghei11r);
			%adjcon(total_land_std, lghei11r);
			%adjcon(total_bw_std, lghei11r);



			data all_adjcon;
			set 
							lgphdi11rtotal_ghg_std
							lgphdi11rtotal_nr_std
							lgphdi11rtotal_land_std
							lgphdi11rtotal_bw_std

							/*lgphdi11r_20total_ghg_std
							lgphdi11r_20total_nr_std
							lgphdi11r_20total_land_std
							lgphdi11r_20total_bw_std*/

							lgpdi11rtotal_ghg_std
							lgpdi11rtotal_nr_std
							lgpdi11rtotal_land_std
							lgpdi11rtotal_bw_std

							lghpdi11rtotal_ghg_std
							lghpdi11rtotal_nr_std
							lghpdi11rtotal_land_std
							lghpdi11rtotal_bw_std

							lgupdi11rtotal_ghg_std
							lgupdi11rtotal_nr_std
							lgupdi11rtotal_land_std
							lgupdi11rtotal_bw_std

							lgahei2010rtotal_ghg_std
							lgahei2010rtotal_nr_std
							lgahei2010rtotal_land_std
							lgahei2010rtotal_bw_std

							lgamed11rtotal_ghg_std
							lgamed11rtotal_nr_std
							lgamed11rtotal_land_std
							lgamed11rtotal_bw_std

							lgdash11rtotal_ghg_std
							lgdash11rtotal_nr_std
							lgdash11rtotal_land_std
							lgdash11rtotal_bw_std

							lghei11rtotal_ghg_std
							lghei11rtotal_nr_std
							lghei11rtotal_land_std
							lghei11rtotal_bw_std
							;
							run;


			proc export data=all_adjcon     outfile="./nhs2phd_environment_result.xlsx"     dbms=xlsx  replace; sheet="residual_PHDI continuous" ;run;


