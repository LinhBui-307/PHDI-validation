

/* Read FFQ file and nutrient file for 2010 */ 
			%h10_nts(keep=id calor10n );  proc sort; by id; run;

			%hp10(keep= id /*raw frequency ffq data*/
			/* whole grains */ cerbr10d /*Cereal Brand (PAPER ONLY: L24)*/ 
								cer10d ckcer10d oat10d dkbr10d brice10d ryebr10d rye10d 
								wgerm10w wgerm110w wgerm210w wgerm310w fd1wg10d fd2wg10d fd3wg10d /*code for wheat germ in other food codes, see the print FFQ-hp10 for more details*/
								/*servings per week for other food codes*/ srv110d srv210d srv310d
								oatbr10d  popc10d popcr10d popcl10d ffpop10d tort10d crackww10d 

			/* fruits */ rais10d prune10d ban10d cant10d avo10d appl10d peach10d apric10d oran10d grfr10d grfrj10d straw10d blueb10d 
								mdrfr10w mdrfr110w  mdrfr210w  mdrfr310w fd1mdf10d fd2mdf10d fd3mdf10d

			/* vegetables */ tom10d toj10d tosau10d tosou10d salsa10d brocc10d cabb10d cauli10d bruss10d rcar10d ccar10d mixv10d yam10d 
			                 osqua10d eggpl10d kale10d cspin10d rspin10d ilett10d rlett10d cel10d grpep10d oniog10d oniov10d corn10d garl10d garlic10d
			/* nuts */ pbut10d pnut10d wnut10d onut10d flaxd10d fxsd10d
			/* legumes */ sbean10d tofu10d bean10d peas10d soy10d 
			/* veg oil */ ooil10d ooilx10d dress10d doliv10d olsdr10d doveg10d otsdr10d froil10d bkoil10d froliv10d froo10d bkoliv10d bkoo10d

			/* tea-coffee */ tea10d dtea10d dctea10d decaf10d dcaf10d coff10d 
			/* fruit juices */ aj10d oj10d ojreg10d ojca10d prunj10d othj10d   
			/* refined grains */ whbr10d wrice10d crackot10d engl10d muff10d pcake10d pasta10d pretz10d
			/* potatoes */ fries10d pot10d pchip10d
			/* margarine/shortening */ marg10d frmar10d bkmar10d frsh10d bksh10d

			/* ssb */  cola10d cbvcfs10d otsug10d punch10d   
			/* sweets */ mchoc10d dchoc10d cdyw10d cdywo10d coknf10d cokff10d cokh10d cokr10d donut10d cake10d piehr10d sroll10d jam10d
			/* diet bev */ lccaf10d lcbcf10d lcnoc10d olcnc10d

			/* animal fats */ but10d spbut10d sprbut10d frbut10d bkbut10d frla10d bkla10d           
			/* dairy */ skim10d m1or210d mlk1210d whole10d sherb10d icecr10d plyog10d artyog10d flyog10d sweyog10d cream10d cotch10d crmch10d otch10d dcofdk10d
			/* eggs */ eggom10d egg10d
			/* fish */ ctuna10d bfsh10d dkfsh10d ofish10d shrim10d
			/* meat */ chwi10d chwo10d chksa10d ctsan10d bacon10d dog10d ctdog10d pmsan10d sbol10d procm10d oprom10d hamb10d hambl10d bmix10d pmain10d bmain10d livb10d livc10d
			/* misc animal food */ pizza10d chowd10d mayo10d lmayo10d  
			/* unsure */ cofwh10d h2o10d dnfat10d nfsdr10d dlfat10d lfsdr10d ketch10d sugar10d artswt10d slimf10d 
							ensur10w ensur110w  ensur210w  ensur310w fd1enp10d fd2enp10d fd3enp10d 
							brbar10d bbars10d enbar10d ebars10d hpbars10d
							artswt10d artyog10d beer10d crackot10d crackww10d  hpbars10d lbeer10d liq10d rwine10d wwine10d); 

			dkbr10d=0; /*no dkbr10d*/
			popc10d=0; /* no popc10d*/ 
			ffpop10d=0;
			tosou10d=0;
			ryebr10d= rye10d; /*for consistency w/ NHS*/
			grfr10d=grfrj10d; 
			garl10d=garlic10d;
			flaxd10d=fxsd10d;
			ooil10d=ooilx10d;
			doliv10d=olsdr10d;
			doveg10d=otsdr10d;
			froliv10d=froo10d ;
			bkoliv10d=bkoo10d ;
			dtea10d=dctea10d;
			decaf10d=dcaf10d;
			oj10d=ojreg10d;

			cola10d=cbvcfs10d;
			coknf10d=cokff10d;
			lccaf10d=lcbcf10d;
			lcnoc10d=olcnc10d;
			spbut10d=sprbut10d;
			m1or210d=mlk1210d;

			flyog10d=sweyog10d;
			chksa10d=ctsan10d;
			pmsan10d=sbol10d;
			procm10d=oprom10d;
			dnfat10d=nfsdr10d;
			dlfat10d=lfsdr10d;
			slimf10d=0;

			brbar10d=bbars10d;
			enbar10d=ebars10d;


			if fd1wg10d=1 then wgerm110w=srv110d; else wgerm110w=0;
			if fd2wg10d=1 then wgerm210w=srv210d; else wgerm210w=0;
			if fd3wg10d=1 then wgerm310w=srv310d; else wgerm310w=0;
			wgerm10w= sum(0,  wgerm110w, wgerm210w, wgerm310w); 

			if fd1mdf10d=1 then mdrfr110w=srv110d; else mdrfr110w=0;
			if fd2mdf10d=1 then mdrfr210w=srv210d; else mdrfr210w=0;
			if fd3mdf10d=1 then mdrfr310w=srv310d; else mdrfr310w=0;
			mdrfr10w= sum(0,  mdrfr110w, mdrfr210w, mdrfr310w); 

			if fd1enp10d=1 then ensur110w=srv110d; else ensur110w=0;
			if fd2enp10d=1 then ensur210w=srv210d; else ensur210w=0;
			if fd3enp10d=1 then ensur310w=srv310d; else ensur310w=0;
			ensur10w= sum(0,  ensur110w, ensur210w, ensur310w); 
	
			run;

			
			proc means data=h10_nts N mean std min max ; var calor10n; run; /*N= 24029 */
			proc means data=hp10 N mean std min max ;   var ban10d tom10d fries10d ; run; /*N=25052 25019 25019 */

/*Input environmental data for 2010*/
			data env;
			  merge h10_nts (in=a) hp10 (in=b); 
			by id;
			if a and b;

			array allfood{*} 
			/* whole grains */ cerbr10d /*Cereal Brand (PAPER ONLY: L24)*/ 
								cer10d ckcer10d oat10d dkbr10d brice10d ryebr10d rye10d 
								oatbr10d popc10d popcr10d popcl10d ffpop10d tort10d crackww10d 

			/* fruits */ rais10d prune10d ban10d cant10d avo10d appl10d peach10d apric10d oran10d grfr10d grfrj10d straw10d blueb10d 
								

			/* vegetables */ tom10d toj10d tosau10d tosou10d salsa10d brocc10d cabb10d cauli10d bruss10d rcar10d ccar10d mixv10d yam10d 
			                 osqua10d eggpl10d kale10d cspin10d rspin10d ilett10d rlett10d cel10d grpep10d oniog10d oniov10d corn10d garl10d garlic10d
			/* nuts */ pbut10d pnut10d wnut10d onut10d flaxd10d fxsd10d
			/* legumes */ sbean10d tofu10d bean10d peas10d soy10d 
			/* veg oil */ ooil10d ooilx10d dress10d doliv10d olsdr10d doveg10d otsdr10d froil10d bkoil10d froliv10d froo10d bkoliv10d bkoo10d

			/* tea-coffee */ tea10d dtea10d dctea10d decaf10d dcaf10d coff10d 
			/* fruit juices */ aj10d oj10d ojreg10d ojca10d prunj10d othj10d   
			/* refined grains */ whbr10d wrice10d crackot10d engl10d muff10d pcake10d pasta10d pretz10d
			/* potatoes */ fries10d pot10d pchip10d
			/* margarine/shortening */ marg10d frmar10d bkmar10d frsh10d bksh10d

			/* ssb */  cola10d cbvcfs10d otsug10d punch10d   
			/* sweets */ mchoc10d dchoc10d cdyw10d cdywo10d coknf10d cokff10d cokh10d cokr10d donut10d cake10d piehr10d sroll10d jam10d
			/* diet bev */ lccaf10d lcbcf10d lcnoc10d olcnc10d

			/* animal fats */ but10d spbut10d sprbut10d frbut10d bkbut10d frla10d bkla10d           
			/* dairy */ skim10d m1or210d mlk1210d whole10d sherb10d icecr10d plyog10d artyog10d flyog10d sweyog10d cream10d cotch10d crmch10d otch10d dcofdk10d
			/* eggs */ eggom10d egg10d
			/* fish */ ctuna10d bfsh10d dkfsh10d ofish10d shrim10d
			/* meat */ chwi10d chwo10d chksa10d ctsan10d bacon10d dog10d ctdog10d pmsan10d sbol10d procm10d oprom10d hamb10d hambl10d bmix10d pmain10d bmain10d livb10d livc10d
			/* misc animal food */ pizza10d chowd10d mayo10d lmayo10d  
			/* unsure */ cofwh10d h2o10d dnfat10d nfsdr10d dlfat10d lfsdr10d ketch10d sugar10d artswt10d slimf10d 
							brbar10d bbars10d enbar10d ebars10d hpbars10d
							artswt10d artyog10d beer10d crackot10d crackww10d  hpbars10d lbeer10d liq10d rwine10d wwine10d; 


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

			wgerm10d= wgerm10w*0.14; /*change from serving/week to serv/day*/
			mdrfr10d= mdrfr10w*0.14;
			popc10d= sum(0,popcr10d, popcl10d);
			ensur10d=ensur10w*0.14;

			/*environmental impact*/

			aj10d_land=aj10d*0.000740138*217;
			appl10d_land=appl10d*0.0005331731*180.96;
			apric10d_land=apric10d*0.0060278122*39.07;
			artswt10d_land=artswt10d*0*1;
			artyog10d_land=artyog10d*0.0038755554*170;
			avo10d_land=avo10d*0.004264108*100;
			bacon10d_land=bacon10d*0.014413766*16;
			ban10d_land=ban10d*0.000602232*118;
			bean10d_land=bean10d*0.0022911813*115.47;
			beer10d_land=beer10d*0.002086319*356;
			bfsh10d_land=bfsh10d*0.0037312007*91;
			blueb10d_land=blueb10d*0.00209072*74;
			bmain10d_land=bmain10d*0.35363096*140;
			bmix10d_land=bmix10d*0.1997072347*84.54;
			brbar10d_land=brbar10d*0.0050098068*34;
			brice10d_land=brice10d*0.000700638*195;
			brocc10d_land=brocc10d*0.001508586*78;
			bruss10d_land=bruss10d*0.000810811*78;
			but10d_land=but10d*0.055280749*5;
			cabb10d_land=cabb10d*0.0020472264*70.23;
			cake10d_land=cake10d*0.0047953463*80.2;
			cant10d_land=cant10d*0.005897001*138;
			cauli10d_land=cauli10d*0.002148881*62;
			ccar10d_land=ccar10d*0.000469342*78;
			cdyw10d_land=cdyw10d*0.0154321697*57;
			cdywo10d_land=cdywo10d*0.0011517585*28;
			cel10d_land=cel10d*0.000289447*20;
			cer10d_land=cer10d*0.0017897808*40.96;
			chksa10d_land=chksa10d*0.0125638737*85;
			chowd10d_land=chowd10d*0.003333605*252;
			chwi10d_land=chwi10d*0.0117970338*85;
			chwo10d_land=chwo10d*0.0126186107*85;
			ckcer10d_land=ckcer10d*0.0035386837*240.6;
			coff10d_land=coff10d*0.000392963*237;
			cofwh10d_land=cofwh10d*0.0052260208*14;
			cokh10d_land=cokh10d*0.0113797089*18.96;
			coknf10d_land=coknf10d*0.0079444876*16.69;
			cokr10d_land=cokr10d*0.0057643111*19.98;
			cola10d_land=cola10d*0.000540895*368;
			corn10d_land=corn10d*0.018058607*82;
			cotch10d_land=cotch10d*0.00985633*113;
			crackot10d_land=crackot10d*0.0054961077*19.8;
			crackww10d_land=crackww10d*0.0064731078*20;
			cream10d_land=cream10d*0.0100306227*8;
			crmch10d_land=crmch10d*0.029198709*28;
			cspin10d_land=cspin10d*0.001184636*90;
			ctdog10d_land=ctdog10d*0.005784634*50.72;
			ctuna10d_land=ctuna10d*0*99;
			dchoc10d_land=dchoc10d*0.033722043*41;
			dcofdk10d_land=dcofdk10d*0.0037571853*480;
			decaf10d_land=decaf10d*0.000392963*239;
			dkbr10d_land=dkbr10d*0.0011320601*32.67;
			dkfsh10d_land=dkfsh10d*0.0000699506*113;
			dog10d_land=dog10d*0.5401338479*46.05;
			donut10d_land=donut10d*0.0046555464*42;
			dress10d_land=dress10d*0.0212951242*25;
			dtea10d_land=dtea10d*0.0000558308*237;
			egg10d_land=egg10d*0.004016528*50;
			eggom10d_land=eggom10d*0.004016528*50;
			eggpl10d_land=eggpl10d*0.001541021*90;
			enbar10d_land=enbar10d*0.0056569626*56;
			engl10d_land=engl10d*0.0024123085*69.61;
			ensur10d_land=ensur10d*0.0345575478*253;
			ffpop10d_land=ffpop10d*0.0027658041*26.16;
			flaxd10d_land=flaxd10d*0.005085193*7;
			flyog10d_land=flyog10d*0.0047539232*170;
			fries10d_land=fries10d*0.0018494139*170;
			garl10d_land=garl10d*0.00161469*1;
			grfr10d_land=grfr10d*0.001088302*128;
			grpep10d_land=grpep10d*0.000827398*20;
			h2o10d_land=h2o10d*0*237;
			hamb10d_land=hamb10d*0.60061785*85;
			hpbars10d_land=hpbars10d*0.0124202311*50;
			icecr10d_land=icecr10d*0.00910919*132;
			ilett10d_land=ilett10d*0.000376765*89;
			jam10d_land=jam10d*0.0008978535*20;
			kale10d_land=kale10d*0.0016856108*68;
			ketch10d_land=ketch10d*0.0013524524*15;
			lbeer10d_land=lbeer10d*0.003093507*354;
			lccaf10d_land=lccaf10d*0*355;
			lcnoc10d_land=lcnoc10d*0*355;
			liq10d_land=liq10d*0.016135489*42;
			livb10d_land=livb10d*0.271035616*114;
			livc10d_land=livc10d*0.014051129*28;
			lmayo10d_land=lmayo10d*0.0119957887*15.31;
			m1or210d_land=m1or210d*0.005084283*244;
			marg10d_land=marg10d*0.0086856873*4.75;
			mayo10d_land=mayo10d*0.0263053743*14;
			mchoc10d_land=mchoc10d*0.033722043*44;
			mdrfr10d_land=mdrfr10d*0.003614474*34;
			mixv10d_land=mixv10d*0.0062471668*91;
			muff10d_land=muff10d*0.0053130745*78.45;
			oat10d_land=oat10d*0.0018361309*231.02;
			oatbr10d_land=oatbr10d*0.0003276253*4.89;
			ofish10d_land=ofish10d*0.005412361*113;
			oj10d_land=oj10d*0.001930613*186;
			ojca10d_land=ojca10d*0.001930613*186;
			oniog10d_land=oniog10d*0.000477548*13.97;
			oniov10d_land=oniov10d*0.000477548*110;
			onut10d_land=onut10d*0.0079377838*28;
			ooil10d_land=ooil10d*0.01090851*13.5;
			oran10d_land=oran10d*0.000965307*131;
			osqua10d_land=osqua10d*0.000915784*102;
			otch10d_land=otch10d*0.048144*28;
			othjf10d_land=othj10d*0.0026508215*188.66; /*othj10d, not othjf10d*/
			otsug10d_land=otsug10d*0.000540895*370;
			pasta10d_land=pasta10d*0.0074233656*140;
			pbut10d_land=pbut10d*0.004360432*16;
			pcake10d_land=pcake10d*0.0040566064*76;
			pchip10d_land=pchip10d*0.0044665806*28;
			peach10d_land=peach10d*0.0007000174*116.5;
			peas10d_land=peas10d*0.0042079543*81.25;
			piehr10d_land=piehr10d*0.0024217575*123;
			pizza10d_land=pizza10d*0.0181394673*173.8;
			plyog10d_land=plyog10d*0.005688341*170;
			pmain10d_land=pmain10d*0.0168270474*140.78;
			pmsan10d_land=pmsan10d*0.350982071*56;
			pnut10d_land=pnut10d*0.003842754*28;
			popc10d_land=popc10d*0.0012998258*30.13;
			pot10d_land=pot10d*0.0009681506*177.41;
			pretz10d_land=pretz10d*0.0055919599*43;
			procm10d_land=procm10d*0.350982071*54;
			prune10d_land=prune10d*0.002316054*59.28;
			prunj10d_land=prunj10d*0.00078193*128;
			punch10d_land=punch10d*0.0025280814*377.57;
			rais10d_land=rais10d*0.0025141776*57.76;
			rcar10d_land=rcar10d*0.0005498*36;
			rlett10d_land=rlett10d*0.000843764*85;
			rspin10d_land=rspin10d*0.001184636*30;
			rwine10d_land=rwine10d*0.001567664*147;
			ryebr10d_land=ryebr10d*0.0065662478*32;
			salsa10d_land=salsa10d*0.0010197185*64;
			sbean10d_land=sbean10d*0.002947968*68;
			sherb10d_land=sherb10d*0.0009566597*143.42;
			shrim10d_land=shrim10d*0.0002721326*85;
			skim10d_land=skim10d*0.003941647*245;
			slimf10d_land=slimf10d*0.0082668082*325;
			soy10d_land=soy10d*0.0043773929*240;
			spbut10d_land=spbut10d*0.0403596348*3.7;
			sroll10d_land=sroll10d*0.0047706789*56.24;
			straw10d_land=straw10d*0.000418476*76;
			tea10d_land=tea10d*0.0000558308*237;
			tofu10d_land=tofu10d*0.0025632096*94.48;
			toj10d_land=toj10d*0.0004947719*182;
			tom10d_land=tom10d*0.000480571*40;
			tort10d_land=tort10d*0.0032692199*54.24;
			tosau10d_land=tosau10d*0.0020010138*128;
			tosou10d_land=tosou10d*0.0041151161*248;
			wgerm10d_land=wgerm10d*0.00025426*7;
			whbr10d_land=whbr10d*0.0048080129*25;
			whole10d_land=whole10d*0.006018*244;
			wnut10d_land=wnut10d*0.003221099*28;
			wrice10d_land=wrice10d*0.000447985*158;
			wwine10d_land=wwine10d*0.001774714*147;
			yam10d_land=yam10d*0.0018405549*110.32;

			aj10d_nr=aj10d*0.003990345*217;
			appl10d_nr=appl10d*0.0034017558*180.96;
			apric10d_nr=apric10d*0.05686998*39.07;
			artswt10d_nr=artswt10d*0*1;
			artyog10d_nr=artyog10d*0.0125144929*170;
			avo10d_nr=avo10d*0.030172608*100;
			bacon10d_nr=bacon10d*0.117502338*16;
			ban10d_nr=ban10d*0.006200169*118;
			bean10d_nr=bean10d*0.0246496767*115.47;
			beer10d_nr=beer10d*0.015149371*356;
			bfsh10d_nr=bfsh10d*0.0504055874*91;
			blueb10d_nr=blueb10d*0.017024641*74;
			bmain10d_nr=bmain10d*0.4242558113*140;
			bmix10d_nr=bmix10d*0.2846859284*84.54;
			brbar10d_nr=brbar10d*0.0992131992*34;
			brice10d_nr=brice10d*0.047486126*195;
			brocc10d_nr=brocc10d*0.03193931*78;
			bruss10d_nr=bruss10d*0.028510934*78;
			but10d_nr=but10d*0.162535323*5;
			cabb10d_nr=cabb10d*0.0107383841*70.23;
			cake10d_nr=cake10d*0.0398877829*80.2;
			cant10d_nr=cant10d*0.092947174*138;
			cauli10d_nr=cauli10d*0.051770669*62;
			ccar10d_nr=ccar10d*0.008627167*78;
			cdyw10d_nr=cdyw10d*0.0821441859*57;
			cdywo10d_nr=cdywo10d*0.0590949639*28;
			cel10d_nr=cel10d*0.009817945*20;
			cer10d_nr=cer10d*0.035826066*40.96;
			chksa10d_nr=chksa10d*0.1025204736*85;
			chowd10d_nr=chowd10d*0.0293518647*252;
			chwi10d_nr=chwi10d*0.0961357318*85;
			chwo10d_nr=chwo10d*0.1028308807*85;
			ckcer10d_nr=ckcer10d*0.074686726*240.6;
			coff10d_nr=coff10d*0.007151919*237;
			cofwh10d_nr=cofwh10d*0.0651848391*14;
			cokh10d_nr=cokh10d*0.0415858884*18.96;
			coknf10d_nr=coknf10d*0.0512620463*16.69;
			cokr10d_nr=cokr10d*0.0415185231*19.98;
			cola10d_nr=cola10d*0.029059467*368;
			corn10d_nr=corn10d*0.295453097*82;
			cotch10d_nr=cotch10d*0.028979379*113;
			crackot10d_nr=crackot10d*0.0306057473*19.8;
			crackww10d_nr=crackww10d*0.0527843192*20;
			cream10d_nr=cream10d*0.1120465002*8;
			crmch10d_nr=crmch10d*0.085849443*28;
			cspin10d_nr=cspin10d*0.020579069*90;
			ctdog10d_nr=ctdog10d*0.0348032782*50.72;
			ctuna10d_nr=ctuna10d*0*99;
			dchoc10d_nr=dchoc10d*0.064584206*41;
			dcofdk10d_nr=dcofdk10d*0.0194598108*480;
			decaf10d_nr=decaf10d*0.007151919*239;
			dkbr10d_nr=dkbr10d*0.0183073376*32.67;
			dkfsh10d_nr=dkfsh10d*0.0000693604*113;
			dog10d_nr=dog10d*0.6611281168*46.05;
			donut10d_nr=donut10d*0.0502229794*42;
			dress10d_nr=dress10d*0.0859862059*25;
			dtea10d_nr=dtea10d*0.00153102*237;
			egg10d_nr=egg10d*0.032725331*50;
			eggom10d_nr=eggom10d*0.032725331*50;
			eggpl10d_nr=eggpl10d*0.017250531*90;
			enbar10d_nr=enbar10d*0.0796708801*56;
			engl10d_nr=engl10d*0.0253673018*69.61;
			ensur10d_nr=ensur10d*0.1540973749*253;
			ffpop10d_nr=ffpop10d*0.0639281969*26.16;
			flaxd10d_nr=flaxd10d*0.059995418*7;
			flyog10d_nr=flyog10d*0.0276409266*170;
			fries10d_nr=fries10d*0.0296293079*170;
			garl10d_nr=garl10d*0.026750091*1;
			grfr10d_nr=grfr10d*0.015829361*128;
			grpep10d_nr=grpep10d*0.019887132*20;
			h2o10d_nr=h2o10d*0*237;
			hamb10d_nr=hamb10d*0.7205692994*85;
			hpbars10d_nr=hpbars10d*0.0561193369*50;
			icecr10d_nr=icecr10d*0.0286593215*132;
			ilett10d_nr=ilett10d*0.003959455*89;
			jam10d_nr=jam10d*0.0435506178*20;
			kale10d_nr=kale10d*0.0292818224*68;
			ketch10d_nr=ketch10d*0.0645322289*15;
			lbeer10d_nr=lbeer10d*0.022462861*354;
			lccaf10d_nr=lccaf10d*0*355;
			lcnoc10d_nr=lcnoc10d*0*355;
			liq10d_nr=liq10d*0.117164506*42;
			livb10d_nr=livb10d*0.325165069*114;
			livc10d_nr=livc10d*0.114504677*28;
			lmayo10d_nr=lmayo10d*0.04243353*15.31;
			m1or210d_nr=m1or210d*0.014948705*244;
			marg10d_nr=marg10d*0.0483062321*4.75;
			mayo10d_nr=mayo10d*0.0687023415*14;
			mchoc10d_nr=mchoc10d*0.064584206*44;
			mdrfr10d_nr=mdrfr10d*0.0357730155*34;
			mixv10d_nr=mixv10d*0.0860257478*91;
			muff10d_nr=muff10d*0.0303784075*78.45;
			oat10d_nr=oat10d*0.0610392977*231.02;
			oatbr10d_nr=oatbr10d*0.0085437671*4.89;
			ofish10d_nr=ofish10d*0.0001358028*113;
			oj10d_nr=oj10d*0.039248034*186;
			ojca10d_nr=ojca10d*0.039248034*186;
			oniog10d_nr=oniog10d*0.009904885*13.97;
			oniov10d_nr=oniov10d*0.009904885*110;
			onut10d_nr=onut10d*0.2322398959*28;
			ooil10d_nr=ooil10d*0.104142617*13.5;
			oran10d_nr=oran10d*0.019624017*131;
			osqua10d_nr=osqua10d*0.009600059*102;
			otch10d_nr=otch10d*0.141552*28;
			othjf10d_nr=othj10d*0.0451396055*188.66;
			otsug10d_nr=otsug10d*0.029059467*370;
			pasta10d_nr=pasta10d*0.0875980704*140;
			pbut10d_nr=pbut10d*0.025580158*16;
			pcake10d_nr=pcake10d*0.0400764194*76;
			pchip10d_nr=pchip10d*0.134728676*28;
			peach10d_nr=peach10d*0.0079260945*116.5;
			peas10d_nr=peas10d*0.033804548*81.25;
			piehr10d_nr=piehr10d*0.033295877*123;
			pizza10d_nr=pizza10d*0.0857288679*173.8;
			plyog10d_nr=plyog10d*0.016724743*170;
			pmain10d_nr=pmain10d*0.1371756263*140.78;
			pmsan10d_nr=pmsan10d*0.491796877*56;
			pnut10d_nr=pnut10d*0.015537788*28;
			popc10d_nr=popc10d*0.0209342609*30.13;
			pot10d_nr=pot10d*0.0085837176*177.41;
			pretz10d_nr=pretz10d*0.1041011609*43;
			procm10d_nr=procm10d*0.491796877*54;
			prune10d_nr=prune10d*0.0313572187*59.28;
			prunj10d_nr=prunj10d*0.010586603*128;
			punch10d_nr=punch10d*0.0451372175*377.57;
			rais10d_nr=rais10d*0.0124248945*57.76;
			rcar10d_nr=rcar10d*0.01010611*36;
			rlett10d_nr=rlett10d*0.019553955*85;
			rspin10d_nr=rspin10d*0.020579069*30;
			rwine10d_nr=rwine10d*0.007747287*147;
			ryebr10d_nr=ryebr10d*0.0677661983*32;
			salsa10d_nr=salsa10d*0.0215385633*64;
			sbean10d_nr=sbean10d*0.026157366*68;
			sherb10d_nr=sherb10d*0.0041241689*143.42;
			shrim10d_nr=shrim10d*0.0004170198*85;
			skim10d_nr=skim10d*0.011589151*245;
			slimf10d_nr=slimf10d*0.0259026904*325;
			soy10d_nr=soy10d*0.0362806154*240;
			spbut10d_nr=spbut10d*0.2528438572*3.7;
			sroll10d_nr=sroll10d*0.0462870218*56.24;
			straw10d_nr=straw10d*0.008648323*76;
			tea10d_nr=tea10d*0.00153102*237;
			tofu10d_nr=tofu10d*0.0283523125*94.48;
			toj10d_nr=toj10d*0.0079128038*182;
			tom10d_nr=tom10d*0.009877622*40;
			tort10d_nr=tort10d*0.0343880973*54.24;
			tosau10d_nr=tosau10d*0.0361679175*128;
			tosou10d_nr=tosou10d*0.044117912*248;
			wgerm10d_nr=wgerm10d*0.002999771*7;
			whbr10d_nr=whbr10d*0.0642022291*25;
			whole10d_nr=whole10d*0.017694*244;
			wnut10d_nr=wnut10d*0.039434346*28;
			wrice10d_nr=wrice10d*0.030362447*158;
			wwine10d_nr=wwine10d*0.008770514*147;
			yam10d_nr=yam10d*0.0124034988*110.32;

			aj10d_bw=aj10d*0.000241379*217;
			appl10d_bw=appl10d*0.0001608334*180.96;
			apric10d_bw=apric10d*0.0022518798*39.07;
			artswt10d_bw=artswt10d*0*1;
			artyog10d_bw=artyog10d*0.0000885342*170;
			avo10d_bw=avo10d*0.000377333*100;
			bacon10d_bw=bacon10d*0.000511168*16;
			ban10d_bw=ban10d*0.000142647*118;
			bean10d_bw=bean10d*0.0000703377*115.47;
			beer10d_bw=beer10d*0.000301353*356;
			bfsh10d_bw=bfsh10d*0.0001344143*91;
			blueb10d_bw=blueb10d*0.000363044*74;
			bmain10d_bw=bmain10d*0.0039623753*140;
			bmix10d_bw=bmix10d*0.0023950348*84.54;
			brbar10d_bw=brbar10d*0.0002559876*34;
			brice10d_bw=brice10d*0.000142858*195;
			brocc10d_bw=brocc10d*0.0000344262*78;
			bruss10d_bw=bruss10d*0.0000283784*78;
			but10d_bw=but10d*0.001083624*5;
			cabb10d_bw=cabb10d*0.0000620733*70.23;
			cake10d_bw=cake10d*0.0001905403*80.2;
			cant10d_bw=cant10d*0.0000538668*138;
			cauli10d_bw=cauli10d*0.0000466667*62;
			ccar10d_bw=ccar10d*0.0000291493*78;
			cdyw10d_bw=cdyw10d*0.0001371885*57;
			cdywo10d_bw=cdywo10d*0.0004219151*28;
			cel10d_bw=cel10d*0.000010639*20;
			cer10d_bw=cer10d*0.0001115313*40.96;
			chksa10d_bw=chksa10d*0.0004455496*85;
			chowd10d_bw=chowd10d*0.0000838626*252;
			chwi10d_bw=chwi10d*0.0004182034*85;
			chwo10d_bw=chwo10d*0.0004473283*85;
			ckcer10d_bw=ckcer10d*0.0001787339*240.6;
			coff10d_bw=coff10d*0.0000090112*237;
			cofwh10d_bw=cofwh10d*0.0001197922*14;
			cokh10d_bw=cokh10d*0.0005540153*18.96;
			coknf10d_bw=coknf10d*0.0002741078*16.69;
			cokr10d_bw=cokr10d*0.0002009547*19.98;
			cola10d_bw=cola10d*0.0000171885*368;
			corn10d_bw=corn10d*0.010435042*82;
			cotch10d_bw=cotch10d*0.000193206*113;
			crackot10d_bw=crackot10d*0.0001537761*19.8;
			crackww10d_bw=crackww10d*0.0002755712*20;
			cream10d_bw=cream10d*0.0000563438*8;
			crmch10d_bw=crmch10d*0.000572359*28;
			cspin10d_bw=cspin10d*0.0000189189*90;
			ctdog10d_bw=ctdog10d*0.000168588*50.72;
			ctuna10d_bw=ctuna10d*0.000223233*99;
			dchoc10d_bw=dchoc10d*0.000004*41;
			dcofdk10d_bw=dcofdk10d*0.0000749281*480;
			decaf10d_bw=decaf10d*0.0000090112*239;
			dkbr10d_bw=dkbr10d*0.0000598536*32.67;
			dkfsh10d_bw=dkfsh10d*0.0000722687*113;
			dog10d_bw=dog10d*0.0060948*46.05;
			donut10d_bw=donut10d*0.0002436771*42;
			dress10d_bw=dress10d*0.0003411924*25;
			dtea10d_bw=dtea10d*0.0000075781*237;
			egg10d_bw=egg10d*0.000244*50;
			eggom10d_bw=eggom10d*0.000244*50;
			eggpl10d_bw=eggpl10d*0.0000315789*90;
			enbar10d_bw=enbar10d*0.0001973883*56;
			engl10d_bw=engl10d*0.0001287964*69.61;
			ensur10d_bw=ensur10d*0.0003315104*253;
			ffpop10d_bw=ffpop10d*0.0000503668*26.16;
			flaxd10d_bw=flaxd10d*0.000347*7;
			flyog10d_bw=flyog10d*0.0001352419*170;
			fries10d_bw=fries10d*0.00007459*170;
			garl10d_bw=garl10d*0.0000931034*1;
			grfr10d_bw=grfr10d*0.000180851*128;
			grpep10d_bw=grpep10d*0.0000512195*20;
			h2o10d_bw=h2o10d*0*237;
			hamb10d_bw=hamb10d*0.006729821*85;
			hpbars10d_bw=hpbars10d*0.0002676013*50;
			icecr10d_bw=icecr10d*0.000282935*132;
			ilett10d_bw=ilett10d*0.000143546*89;
			jam10d_bw=jam10d*0.0001522215*20;
			kale10d_bw=kale10d*0.0000199205*68;
			ketch10d_bw=ketch10d*0.0000667754*15;
			lbeer10d_bw=lbeer10d*0.000446833*354;
			lccaf10d_bw=lccaf10d*0*355;
			lcnoc10d_bw=lcnoc10d*0*355;
			liq10d_bw=liq10d*0.002330648*42;
			livb10d_bw=livb10d*0.003036908*114;
			livc10d_bw=livc10d*0.000498111*28;
			lmayo10d_bw=lmayo10d*0.000182758*15.31;
			m1or210d_bw=m1or210d*0.0000996632*244;
			marg10d_bw=marg10d*0.0001613459*4.75;
			mayo10d_bw=mayo10d*0.0002742127*14;
			mchoc10d_bw=mchoc10d*0.000004*44;
			mdrfr10d_bw=mdrfr10d*0.0013399013*34;
			mixv10d_bw=mixv10d*0.0021637309*91;
			muff10d_bw=muff10d*0.0002609291*78.45;
			oat10d_bw=oat10d*0.0000637921*231.02;
			oatbr10d_bw=oatbr10d*0.000014443*4.89;
			ofish10d_bw=ofish10d*0.0001141042*113;
			oj10d_bw=oj10d*0.00022*186;
			ojca10d_bw=ojca10d*0.00022*186;
			oniog10d_bw=oniog10d*0.0000115984*13.97;
			oniov10d_bw=oniov10d*0.0000115984*110;
			onut10d_bw=onut10d*0.0036706205*28;
			ooil10d_bw=ooil10d*0.002235987*13.5;
			oran10d_bw=oran10d*0.000157143*131;
			osqua10d_bw=osqua10d*0.0000003998*102;
			otch10d_bw=otch10d*0.000943728*28;
			othjf10d_bw=othj10d*0.0004303543*188.66;
			otsug10d_bw=otsug10d*0.0000171885*370;
			pasta10d_bw=pasta10d*0.000506522*140;
			pbut10d_bw=pbut10d*0.0002019595*16;
			pcake10d_bw=pcake10d*0.0002151975*76;
			pchip10d_bw=pchip10d*0.0001636016*28;
			peach10d_bw=peach10d*0.0001952143*116.5;
			peas10d_bw=peas10d*0.000193664*81.25;
			piehr10d_bw=piehr10d*0.0001889622*123;
			pizza10d_bw=pizza10d*0.0004406647*173.8;
			plyog10d_bw=plyog10d*0.000111504*170;
			pmain10d_bw=pmain10d*0.0005967523*140.78;
			pmsan10d_bw=pmsan10d*0.004179456*56;
			pnut10d_bw=pnut10d*0.000214*28;
			popc10d_bw=popc10d*0.000019703*30.13;
			pot10d_bw=pot10d*0.0000403783*177.41;
			pretz10d_bw=pretz10d*0.0003330928*43;
			procm10d_bw=procm10d*0.004179456*54;
			prune10d_bw=prune10d*0.0010111609*59.28;
			prunj10d_bw=prunj10d*0.000341381*128;
			punch10d_bw=punch10d*0.0001755923*377.57;
			rais10d_bw=rais10d*0.000233901*57.76;
			rcar10d_bw=rcar10d*0.0000341463*36;
			rlett10d_bw=rlett10d*0.000041791*85;
			rspin10d_bw=rspin10d*0.0000189189*30;
			rwine10d_bw=rwine10d*0.000145844*147;
			ryebr10d_bw=ryebr10d*0.0003010794*32;
			salsa10d_bw=salsa10d*0.0001175911*64;
			sbean10d_bw=sbean10d*0.0000613636*68;
			sherb10d_bw=sherb10d*0.0000351939*143.42;
			shrim10d_bw=shrim10d*0.0002794154*85;
			skim10d_bw=skim10d*0.0000772649*245;
			slimf10d_bw=slimf10d*0.0001549556*325;
			soy10d_bw=soy10d*0.0001389572*240;
			spbut10d_bw=spbut10d*0.0008080164*3.7;
			sroll10d_bw=sroll10d*0.0002391528*56.24;
			straw10d_bw=straw10d*0.000125287*76;
			tea10d_bw=tea10d*0.0000075781*237;
			tofu10d_bw=tofu10d*0.0000958394*94.48;
			toj10d_bw=toj10d*0.0000429589*182;
			tom10d_bw=tom10d*0.000063*40;
			tort10d_bw=tort10d*0.0001993049*54.24;
			tosau10d_bw=tosau10d*0.0002352018*128;
			tosou10d_bw=tosou10d*0.0002174386*248;
			wgerm10d_bw=wgerm10d*0.00001735*7;
			whbr10d_bw=whbr10d*0.0002646753*25;
			whole10d_bw=whole10d*0.000117966*244;
			wnut10d_bw=wnut10d*0.002451*28;
			wrice10d_bw=wrice10d*0.0000913426*158;
			wwine10d_bw=wwine10d*0.000165106*147;
			yam10d_bw=yam10d*0.000004214441*110.32;

			aj10d_ghg=aj10d*0.000360101*217;
			appl10d_ghg=appl10d*0.0003034252*180.96;
			apric10d_ghg=apric10d*0.0009889542*39.07;
			artswt10d_ghg=artswt10d*0*1;
			artyog10d_ghg=artyog10d*0.000733269*170;
			avo10d_ghg=avo10d*0.001025447*100;
			bacon10d_ghg=bacon10d*0.007100609*16;
			ban10d_ghg=ban10d*0.000389051*118;
			bean10d_ghg=bean10d*0.0003014703*115.47;
			beer10d_ghg=beer10d*0.000353472*356;
			bfsh10d_ghg=bfsh10d*0.0019191423*91;
			blueb10d_ghg=blueb10d*0.000910606*74;
			bmain10d_ghg=bmain10d*0.0213848567*140;
			bmix10d_ghg=bmix10d*0.0148797834*84.54;
			brbar10d_ghg=brbar10d*0.0005777567*34;
			brice10d_ghg=brice10d*0.000724102*195;
			brocc10d_ghg=brocc10d*0.000578261*78;
			bruss10d_ghg=bruss10d*0.000357506*78;
			but10d_ghg=but10d*0.01019635*5;
			cabb10d_ghg=cabb10d*0.0002069925*70.23;
			cake10d_ghg=cake10d*0.0007911004*80.2;
			cant10d_ghg=cant10d*0.000264555*138;
			cauli10d_ghg=cauli10d*0.000685882*62;
			ccar10d_ghg=ccar10d*0.000114756*78;
			cdyw10d_ghg=cdyw10d*0.0010243686*57;
			cdywo10d_ghg=cdywo10d*0.0005461498*28;
			cel10d_ghg=cel10d*0.000146975*20;
			cer10d_ghg=cer10d*0.0002676099*40.96;
			chksa10d_ghg=chksa10d*0.0066817198*85;
			chowd10d_ghg=chowd10d*0.0010138288*252;
			chwi10d_ghg=chwi10d*0.0058128697*85;
			chwo10d_ghg=chwo10d*0.0058712541*85;
			ckcer10d_ghg=ckcer10d*0.00032121*240.6;
			coff10d_ghg=coff10d*0.000128446*237;
			cofwh10d_ghg=cofwh10d*0.0008405229*14;
			cokh10d_ghg=cokh10d*0.0016768327*18.96;
			coknf10d_ghg=coknf10d*0.0006054183*16.69;
			cokr10d_ghg=cokr10d*0.000461828*19.98;
			cola10d_ghg=cola10d*0.000141992*368;
			corn10d_ghg=corn10d*0.0000476614*82;
			cotch10d_ghg=cotch10d*0.001817967*113;
			crackot10d_ghg=crackot10d*0.0006678557*19.8;
			crackww10d_ghg=crackww10d*0.0003952762*20;
			cream10d_ghg=cream10d*0.0009348859*8;
			crmch10d_ghg=crmch10d*0.005385604*28;
			cspin10d_ghg=cspin10d*0.000446882*90;
			ctdog10d_ghg=ctdog10d*0.0019376147*50.72;
			ctuna10d_ghg=ctuna10d*0.004078555*99;
			dchoc10d_ghg=dchoc10d*0.00147731*41;
			dcofdk10d_ghg=dcofdk10d*0.0007294239*480;
			decaf10d_ghg=decaf10d*0.000128446*239;
			dkbr10d_ghg=dkbr10d*0.0000981617*32.67;
			dkfsh10d_ghg=dkfsh10d*0.0019026546*113;
			dog10d_ghg=dog10d*0.02284846*46.05;
			donut10d_ghg=donut10d*0.0005408238*42;
			dress10d_ghg=dress10d*0.0013419623*25;
			dtea10d_ghg=dtea10d*0.000036276*237;
			egg10d_ghg=egg10d*0.002039274*50;
			eggom10d_ghg=eggom10d*0.002039274*50;
			eggpl10d_ghg=eggpl10d*0.000464131*90;
			enbar10d_ghg=enbar10d*0.0008329998*56;
			engl10d_ghg=engl10d*0.0002017012*69.61;
			ensur10d_ghg=ensur10d*0.0030857698*253;
			ffpop10d_ghg=ffpop10d*0.0003421987*26.16;
			flaxd10d_ghg=flaxd10d*0.000297624*7;
			flyog10d_ghg=flyog10d*0.0009300856*170;
			fries10d_ghg=fries10d*0.0006380851*170;
			garl10d_ghg=garl10d*0.00108964*1;
			grfr10d_ghg=grfr10d*0.000816962*128;
			grpep10d_ghg=grpep10d*0.000322627*20;
			h2o10d_ghg=h2o10d*0*237;
			hamb10d_ghg=hamb10d*0.0266076412*85;
			hpbars10d_ghg=hpbars10d*0.0018468136*50;
			icecr10d_ghg=icecr10d*0.0017481216*132;
			ilett10d_ghg=ilett10d*0.00026813*89;
			jam10d_ghg=jam10d*0.0003355632*20;
			kale10d_ghg=kale10d*0.0004705406*68;
			ketch10d_ghg=ketch10d*0.0004115405*15;
			lbeer10d_ghg=lbeer10d*0.003093507*354;
			lccaf10d_ghg=lccaf10d*0*355;
			lcnoc10d_ghg=lcnoc10d*0*355;
			liq10d_ghg=liq10d*0.002733734*42;
			livb10d_ghg=livb10d*0.024160268*114;
			livc10d_ghg=livc10d*0.006044938*28;
			lmayo10d_ghg=lmayo10d*0.0008838943*15.31;
			m1or210d_ghg=m1or210d*0.000937779*244;
			marg10d_ghg=marg10d*0.0005905514*4.75;
			mayo10d_ghg=mayo10d*0.001408237*14;
			mchoc10d_ghg=mchoc10d*0.00147731*44;
			mdrfr10d_ghg=mdrfr10d*0.0010290437*34;
			mixv10d_ghg=mixv10d*0.0004064706*91;
			muff10d_ghg=muff10d*0.0006515993*78.45;
			oat10d_ghg=oat10d*0.0000778573*231.02;
			oatbr10d_ghg=oatbr10d*0.0000151954*4.89;
			ofish10d_ghg=ofish10d*0.0103062798*113;
			oj10d_ghg=oj10d*0.002138486*186;
			ojca10d_ghg=ojca10d*0.002138486*186;
			oniog10d_ghg=oniog10d*0.000099084*13.97;
			oniov10d_ghg=oniov10d*0.000099084*110;
			onut10d_ghg=onut10d*0.0026684083*28;
			ooil10d_ghg=ooil10d*0.0014*13.5;
			oran10d_ghg=oran10d*0.000677135*131;
			osqua10d_ghg=osqua10d*0.000005141*102;
			otch10d_ghg=otch10d*0.00888*28;
			othjf10d_ghg=othj10d*0.002856417*188.66;
			otsug10d_ghg=otsug10d*0.000141992*370;
			pasta10d_ghg=pasta10d*0.0004344578*140;
			pbut10d_ghg=pbut10d*0.0005597433*16;
			pcake10d_ghg=pcake10d*0.0004197751*76;
			pchip10d_ghg=pchip10d*0.0011879669*28;
			peach10d_ghg=peach10d*0.0002183027*116.5;
			peas10d_ghg=peas10d*0.0008012215*81.25;
			piehr10d_ghg=piehr10d*0.0004106012*123;
			pizza10d_ghg=pizza10d*0.0030549691*173.8;
			plyog10d_ghg=plyog10d*0.001049196*170;
			pmain10d_ghg=pmain10d*0.0065525307*140.78;
			pmsan10d_ghg=pmsan10d*0.018017813*56;
			pnut10d_ghg=pnut10d*0.000573202*28;
			popc10d_ghg=popc10d*0.0001539169*30.13;
			pot10d_ghg=pot10d*0.0003949067*177.41;
			pretz10d_ghg=pretz10d*0.0004858035*43;
			procm10d_ghg=procm10d*0.018017813*54;
			prune10d_ghg=prune10d*0.0005257576*59.28;
			prunj10d_ghg=prunj10d*0.000165007*128;
			punch10d_ghg=punch10d*0.0004921373*377.57;
			rais10d_ghg=rais10d*0.0008353796*57.76;
			rcar10d_ghg=rcar10d*0.000134428*36;
			rlett10d_ghg=rlett10d*0.001382001*85;
			rspin10d_ghg=rspin10d*0.000446882*30;
			rwine10d_ghg=rwine10d*0.000773441*147;
			ryebr10d_ghg=ryebr10d*0.000378327*32;
			salsa10d_ghg=salsa10d*0.0004788509*64;
			sbean10d_ghg=sbean10d*0.000359087*68;
			sherb10d_ghg=sherb10d*0.0001894474*143.42;
			shrim10d_ghg=shrim10d*0.0096580581*85;
			skim10d_ghg=skim10d*0.000727024*245;
			slimf10d_ghg=slimf10d*0.0010424966*325;
			soy10d_ghg=soy10d*0.0005980743*240;
			spbut10d_ghg=spbut10d*0.0064191104*3.7;
			sroll10d_ghg=sroll10d*0.0006909734*56.24;
			straw10d_ghg=straw10d*0.000304086*76;
			tea10d_ghg=tea10d*0.000036276*237;
			tofu10d_ghg=tofu10d*0.0004521892*94.48;
			toj10d_ghg=toj10d*0.0001808448*182;
			tom10d_ghg=tom10d*0.000242508*40;
			tort10d_ghg=tort10d*0.0002511406*54.24;
			tosau10d_ghg=tosau10d*0.0008230959*128;
			tosou10d_ghg=tosou10d*0.0011337309*248;
			wgerm10d_ghg=wgerm10d*0.0000148812*7;
			whbr10d_ghg=whbr10d*0.0003585524*25;
			whole10d_ghg=whole10d*0.00111*244;
			wnut10d_ghg=wnut10d*0.000903896*28;
			wrice10d_ghg=wrice10d*0.000442319*158;
			wwine10d_ghg=wwine10d*0.000675458*147;
			yam10d_ghg=yam10d*0.0003530643*110.32;

			total_land=sum(aj10d_land,
			appl10d_land,
			apric10d_land,
			artswt10d_land,
			artyog10d_land,
			avo10d_land,
			bacon10d_land,
			ban10d_land,
			bean10d_land,
			beer10d_land,
			bfsh10d_land,
			blueb10d_land,
			bmain10d_land,
			bmix10d_land,
			brbar10d_land,
			brice10d_land,
			brocc10d_land,
			bruss10d_land,
			but10d_land,
			cabb10d_land,
			cake10d_land,
			cant10d_land,
			cauli10d_land,
			ccar10d_land,
			cdyw10d_land,
			cdywo10d_land,
			cel10d_land,
			cer10d_land,
			chksa10d_land,
			chowd10d_land,
			chwi10d_land,
			chwo10d_land,
			ckcer10d_land,
			coff10d_land,
			cofwh10d_land,
			cokh10d_land,
			coknf10d_land,
			cokr10d_land,
			cola10d_land,
			corn10d_land,
			cotch10d_land,
			crackot10d_land,
			crackww10d_land,
			cream10d_land,
			crmch10d_land,
			cspin10d_land,
			ctdog10d_land,
			ctuna10d_land,
			dchoc10d_land,
			dcofdk10d_land,
			decaf10d_land,
			dkbr10d_land,
			dkfsh10d_land,
			dog10d_land,
			donut10d_land,
			dress10d_land,
			dtea10d_land,
			egg10d_land,
			eggom10d_land,
			eggpl10d_land,
			enbar10d_land,
			engl10d_land,
			ensur10d_land,
			ffpop10d_land,
			flaxd10d_land,
			flyog10d_land,
			fries10d_land,
			garl10d_land,
			grfr10d_land,
			grpep10d_land,
			h2o10d_land,
			hamb10d_land,
			hpbars10d_land,
			icecr10d_land,
			ilett10d_land,
			jam10d_land,
			kale10d_land,
			ketch10d_land,
			lbeer10d_land,
			lccaf10d_land,
			lcnoc10d_land,
			liq10d_land,
			livb10d_land,
			livc10d_land,
			lmayo10d_land,
			m1or210d_land,
			marg10d_land,
			mayo10d_land,
			mchoc10d_land,
			mdrfr10d_land,
			mixv10d_land,
			muff10d_land,
			oat10d_land,
			oatbr10d_land,
			ofish10d_land,
			oj10d_land,
			ojca10d_land,
			oniog10d_land,
			oniov10d_land,
			onut10d_land,
			ooil10d_land,
			oran10d_land,
			osqua10d_land,
			otch10d_land,
			othjf10d_land,
			otsug10d_land,
			pasta10d_land,
			pbut10d_land,
			pcake10d_land,
			pchip10d_land,
			peach10d_land,
			peas10d_land,
			piehr10d_land,
			pizza10d_land,
			plyog10d_land,
			pmain10d_land,
			pmsan10d_land,
			pnut10d_land,
			popc10d_land,
			pot10d_land,
			pretz10d_land,
			procm10d_land,
			prune10d_land,
			prunj10d_land,
			punch10d_land,
			rais10d_land,
			rcar10d_land,
			rlett10d_land,
			rspin10d_land,
			rwine10d_land,
			ryebr10d_land,
			salsa10d_land,
			sbean10d_land,
			sherb10d_land,
			shrim10d_land,
			skim10d_land,
			slimf10d_land,
			soy10d_land,
			spbut10d_land,
			sroll10d_land,
			straw10d_land,
			tea10d_land,
			tofu10d_land,
			toj10d_land,
			tom10d_land,
			tort10d_land,
			tosau10d_land,
			tosou10d_land,
			wgerm10d_land,
			whbr10d_land,
			whole10d_land,
			wnut10d_land,
			wrice10d_land,
			wwine10d_land,
			yam10d_land);

			total_nr=sum(aj10d_nr,
			appl10d_nr,
			apric10d_nr,
			artswt10d_nr,
			artyog10d_nr,
			avo10d_nr,
			bacon10d_nr,
			ban10d_nr,
			bean10d_nr,
			beer10d_nr,
			bfsh10d_nr,
			blueb10d_nr,
			bmain10d_nr,
			bmix10d_nr,
			brbar10d_nr,
			brice10d_nr,
			brocc10d_nr,
			bruss10d_nr,
			but10d_nr,
			cabb10d_nr,
			cake10d_nr,
			cant10d_nr,
			cauli10d_nr,
			ccar10d_nr,
			cdyw10d_nr,
			cdywo10d_nr,
			cel10d_nr,
			cer10d_nr,
			chksa10d_nr,
			chowd10d_nr,
			chwi10d_nr,
			chwo10d_nr,
			ckcer10d_nr,
			coff10d_nr,
			cofwh10d_nr,
			cokh10d_nr,
			coknf10d_nr,
			cokr10d_nr,
			cola10d_nr,
			corn10d_nr,
			cotch10d_nr,
			crackot10d_nr,
			crackww10d_nr,
			cream10d_nr,
			crmch10d_nr,
			cspin10d_nr,
			ctdog10d_nr,
			ctuna10d_nr,
			dchoc10d_nr,
			dcofdk10d_nr,
			decaf10d_nr,
			dkbr10d_nr,
			dkfsh10d_nr,
			dog10d_nr,
			donut10d_nr,
			dress10d_nr,
			dtea10d_nr,
			egg10d_nr,
			eggom10d_nr,
			eggpl10d_nr,
			enbar10d_nr,
			engl10d_nr,
			ensur10d_nr,
			ffpop10d_nr,
			flaxd10d_nr,
			flyog10d_nr,
			fries10d_nr,
			garl10d_nr,
			grfr10d_nr,
			grpep10d_nr,
			h2o10d_nr,
			hamb10d_nr,
			hpbars10d_nr,
			icecr10d_nr,
			ilett10d_nr,
			jam10d_nr,
			kale10d_nr,
			ketch10d_nr,
			lbeer10d_nr,
			lccaf10d_nr,
			lcnoc10d_nr,
			liq10d_nr,
			livb10d_nr,
			livc10d_nr,
			lmayo10d_nr,
			m1or210d_nr,
			marg10d_nr,
			mayo10d_nr,
			mchoc10d_nr,
			mdrfr10d_nr,
			mixv10d_nr,
			muff10d_nr,
			oat10d_nr,
			oatbr10d_nr,
			ofish10d_nr,
			oj10d_nr,
			ojca10d_nr,
			oniog10d_nr,
			oniov10d_nr,
			onut10d_nr,
			ooil10d_nr,
			oran10d_nr,
			osqua10d_nr,
			otch10d_nr,
			othjf10d_nr,
			otsug10d_nr,
			pasta10d_nr,
			pbut10d_nr,
			pcake10d_nr,
			pchip10d_nr,
			peach10d_nr,
			peas10d_nr,
			piehr10d_nr,
			pizza10d_nr,
			plyog10d_nr,
			pmain10d_nr,
			pmsan10d_nr,
			pnut10d_nr,
			popc10d_nr,
			pot10d_nr,
			pretz10d_nr,
			procm10d_nr,
			prune10d_nr,
			prunj10d_nr,
			punch10d_nr,
			rais10d_nr,
			rcar10d_nr,
			rlett10d_nr,
			rspin10d_nr,
			rwine10d_nr,
			ryebr10d_nr,
			salsa10d_nr,
			sbean10d_nr,
			sherb10d_nr,
			shrim10d_nr,
			skim10d_nr,
			slimf10d_nr,
			soy10d_nr,
			spbut10d_nr,
			sroll10d_nr,
			straw10d_nr,
			tea10d_nr,
			tofu10d_nr,
			toj10d_nr,
			tom10d_nr,
			tort10d_nr,
			tosau10d_nr,
			tosou10d_nr,
			wgerm10d_nr,
			whbr10d_nr,
			whole10d_nr,
			wnut10d_nr,
			wrice10d_nr,
			wwine10d_nr,
			yam10d_nr);

			total_bw=sum(aj10d_bw,
			appl10d_bw,
			apric10d_bw,
			artswt10d_bw,
			artyog10d_bw,
			avo10d_bw,
			bacon10d_bw,
			ban10d_bw,
			bean10d_bw,
			beer10d_bw,
			bfsh10d_bw,
			blueb10d_bw,
			bmain10d_bw,
			bmix10d_bw,
			brbar10d_bw,
			brice10d_bw,
			brocc10d_bw,
			bruss10d_bw,
			but10d_bw,
			cabb10d_bw,
			cake10d_bw,
			cant10d_bw,
			cauli10d_bw,
			ccar10d_bw,
			cdyw10d_bw,
			cdywo10d_bw,
			cel10d_bw,
			cer10d_bw,
			chksa10d_bw,
			chowd10d_bw,
			chwi10d_bw,
			chwo10d_bw,
			ckcer10d_bw,
			coff10d_bw,
			cofwh10d_bw,
			cokh10d_bw,
			coknf10d_bw,
			cokr10d_bw,
			cola10d_bw,
			corn10d_bw,
			cotch10d_bw,
			crackot10d_bw,
			crackww10d_bw,
			cream10d_bw,
			crmch10d_bw,
			cspin10d_bw,
			ctdog10d_bw,
			ctuna10d_bw,
			dchoc10d_bw,
			dcofdk10d_bw,
			decaf10d_bw,
			dkbr10d_bw,
			dkfsh10d_bw,
			dog10d_bw,
			donut10d_bw,
			dress10d_bw,
			dtea10d_bw,
			egg10d_bw,
			eggom10d_bw,
			eggpl10d_bw,
			enbar10d_bw,
			engl10d_bw,
			ensur10d_bw,
			ffpop10d_bw,
			flaxd10d_bw,
			flyog10d_bw,
			fries10d_bw,
			garl10d_bw,
			grfr10d_bw,
			grpep10d_bw,
			h2o10d_bw,
			hamb10d_bw,
			hpbars10d_bw,
			icecr10d_bw,
			ilett10d_bw,
			jam10d_bw,
			kale10d_bw,
			ketch10d_bw,
			lbeer10d_bw,
			lccaf10d_bw,
			lcnoc10d_bw,
			liq10d_bw,
			livb10d_bw,
			livc10d_bw,
			lmayo10d_bw,
			m1or210d_bw,
			marg10d_bw,
			mayo10d_bw,
			mchoc10d_bw,
			mdrfr10d_bw,
			mixv10d_bw,
			muff10d_bw,
			oat10d_bw,
			oatbr10d_bw,
			ofish10d_bw,
			oj10d_bw,
			ojca10d_bw,
			oniog10d_bw,
			oniov10d_bw,
			onut10d_bw,
			ooil10d_bw,
			oran10d_bw,
			osqua10d_bw,
			otch10d_bw,
			othjf10d_bw,
			otsug10d_bw,
			pasta10d_bw,
			pbut10d_bw,
			pcake10d_bw,
			pchip10d_bw,
			peach10d_bw,
			peas10d_bw,
			piehr10d_bw,
			pizza10d_bw,
			plyog10d_bw,
			pmain10d_bw,
			pmsan10d_bw,
			pnut10d_bw,
			popc10d_bw,
			pot10d_bw,
			pretz10d_bw,
			procm10d_bw,
			prune10d_bw,
			prunj10d_bw,
			punch10d_bw,
			rais10d_bw,
			rcar10d_bw,
			rlett10d_bw,
			rspin10d_bw,
			rwine10d_bw,
			ryebr10d_bw,
			salsa10d_bw,
			sbean10d_bw,
			sherb10d_bw,
			shrim10d_bw,
			skim10d_bw,
			slimf10d_bw,
			soy10d_bw,
			spbut10d_bw,
			sroll10d_bw,
			straw10d_bw,
			tea10d_bw,
			tofu10d_bw,
			toj10d_bw,
			tom10d_bw,
			tort10d_bw,
			tosau10d_bw,
			tosou10d_bw,
			wgerm10d_bw,
			whbr10d_bw,
			whole10d_bw,
			wnut10d_bw,
			wrice10d_bw,
			wwine10d_bw,
			yam10d_bw);

			total_ghg=sum(aj10d_ghg,	
			appl10d_ghg,	
			apric10d_ghg,	
			artswt10d_ghg,	
			artyog10d_ghg,	
			avo10d_ghg,	
			bacon10d_ghg,	
			ban10d_ghg,	
			bean10d_ghg,	
			beer10d_ghg,	
			bfsh10d_ghg,	
			blueb10d_ghg,	
			bmain10d_ghg,	
			bmix10d_ghg,	
			brbar10d_ghg,	
			brice10d_ghg,	
			brocc10d_ghg,	
			bruss10d_ghg,	
			but10d_ghg,	
			cabb10d_ghg,	
			cake10d_ghg,	
			cant10d_ghg,	
			cauli10d_ghg,	
			ccar10d_ghg,	
			cdyw10d_ghg,	
			cdywo10d_ghg,	
			cel10d_ghg,	
			cer10d_ghg,	
			chksa10d_ghg,	
			chowd10d_ghg,	
			chwi10d_ghg,	
			chwo10d_ghg,	
			ckcer10d_ghg,	
			coff10d_ghg,	
			cofwh10d_ghg,	
			cokh10d_ghg,	
			coknf10d_ghg,	
			cokr10d_ghg,	
			cola10d_ghg,	
			corn10d_ghg,	
			cotch10d_ghg,	
			crackot10d_ghg,	
			crackww10d_ghg,	
			cream10d_ghg,	
			crmch10d_ghg,	
			cspin10d_ghg,	
			ctdog10d_ghg,	
			ctuna10d_ghg,	
			dchoc10d_ghg,	
			dcofdk10d_ghg,	
			decaf10d_ghg,	
			dkbr10d_ghg,	
			dkfsh10d_ghg,	
			dog10d_ghg,	
			donut10d_ghg,	
			dress10d_ghg,	
			dtea10d_ghg,	
			egg10d_ghg,	
			eggom10d_ghg,	
			eggpl10d_ghg,	
			enbar10d_ghg,	
			engl10d_ghg,	
			ensur10d_ghg,	
			ffpop10d_ghg,	
			flaxd10d_ghg,	
			flyog10d_ghg,	
			fries10d_ghg,	
			garl10d_ghg,	
			grfr10d_ghg,	
			grpep10d_ghg,	
			h2o10d_ghg,	
			hamb10d_ghg,	
			hpbars10d_ghg,	
			icecr10d_ghg,	
			ilett10d_ghg,	
			jam10d_ghg,	
			kale10d_ghg,	
			ketch10d_ghg,	
			lbeer10d_ghg,	
			lccaf10d_ghg,	
			lcnoc10d_ghg,	
			liq10d_ghg,	
			livb10d_ghg,	
			livc10d_ghg,	
			lmayo10d_ghg,	
			m1or210d_ghg,	
			marg10d_ghg,	
			mayo10d_ghg,	
			mchoc10d_ghg,	
			mdrfr10d_ghg,	
			mixv10d_ghg,	
			muff10d_ghg,	
			oat10d_ghg,	
			oatbr10d_ghg,	
			ofish10d_ghg,	
			oj10d_ghg,	
			ojca10d_ghg,	
			oniog10d_ghg,	
			oniov10d_ghg,	
			onut10d_ghg,	
			ooil10d_ghg,	
			oran10d_ghg,	
			osqua10d_ghg,	
			otch10d_ghg,	
			othjf10d_ghg,	
			otsug10d_ghg,	
			pasta10d_ghg,	
			pbut10d_ghg,	
			pcake10d_ghg,	
			pchip10d_ghg,	
			peach10d_ghg,	
			peas10d_ghg,	
			piehr10d_ghg,	
			pizza10d_ghg,	
			plyog10d_ghg,	
			pmain10d_ghg,	
			pmsan10d_ghg,	
			pnut10d_ghg,	
			popc10d_ghg,	
			pot10d_ghg,	
			pretz10d_ghg,	
			procm10d_ghg,	
			prune10d_ghg,	
			prunj10d_ghg,	
			punch10d_ghg,	
			rais10d_ghg,	
			rcar10d_ghg,	
			rlett10d_ghg,	
			rspin10d_ghg,	
			rwine10d_ghg,	
			ryebr10d_ghg,	
			salsa10d_ghg,	
			sbean10d_ghg,	
			sherb10d_ghg,	
			shrim10d_ghg,	
			skim10d_ghg,	
			slimf10d_ghg,	
			soy10d_ghg,	
			spbut10d_ghg,	
			sroll10d_ghg,	
			straw10d_ghg,	
			tea10d_ghg,	
			tofu10d_ghg,	
			toj10d_ghg,	
			tom10d_ghg,	
			tort10d_ghg,	
			tosau10d_ghg,	
			tosou10d_ghg,	
			wgerm10d_ghg,	
			whbr10d_ghg,	
			whole10d_ghg,	
			wnut10d_ghg,	
			wrice10d_ghg,	
			wwine10d_ghg,	
			yam10d_ghg);

			wgrn_ghg	=sum(		cer10d_ghg,	ckcer10d_ghg,	oat10d_ghg,	dkbr10d_ghg,	brice10d_ghg,	ryebr10d_ghg,	wgerm10d_ghg,	oatbr10d_ghg,	popc10d_ghg,	ffpop10d_ghg,	tort10d_ghg,	crackww10d_ghg);
			frut_ghg	=sum(	rais10d_ghg,	prune10d_ghg,	ban10d_ghg,	cant10d_ghg,	avo10d_ghg,	appl10d_ghg,	peach10d_ghg,	apric10d_ghg,	oran10d_ghg,	grfr10d_ghg,	straw10d_ghg,	blueb10d_ghg,	mdrfr10d_ghg);	
			vegt_ghg	=sum(	tom10d_ghg,	toj10d_ghg,	tosau10d_ghg,	tosou10d_ghg,	salsa10d_ghg,	brocc10d_ghg,	cabb10d_ghg,	cauli10d_ghg,	bruss10d_ghg,	rcar10d_ghg,	ccar10d_ghg,	mixv10d_ghg,	yam10d_ghg,	
					kale10d_ghg,	cspin10d_ghg,	rspin10d_ghg,	ilett10d_ghg,	rlett10d_ghg,	cel10d_ghg,	grpep10d_ghg,	oniog10d_ghg,	oniov10d_ghg,	corn10d_ghg,	garl10d_ghg,	osqua10d_ghg,	eggpl10d_ghg);	
			nuts_ghg	=sum(	pbut10d_ghg,	pnut10d_ghg,	wnut10d_ghg,	onut10d_ghg,	flaxd10d_ghg);									
			legu_ghg	=sum(	sbean10d_ghg,	tofu10d_ghg,	bean10d_ghg,	peas10d_ghg,	soy10d_ghg);									
			vego_ghg	=sum(		ooil10d_ghg,	dress10d_ghg);					
			teco_ghg	=sum(	tea10d_ghg,	dtea10d_ghg,	decaf10d_ghg,	coff10d_ghg);										
			frjc_ghg	=sum(		aj10d_ghg,	oj10d_ghg,	ojca10d_ghg,	prunj10d_ghg,	othjf10d_ghg);								
			rgrn_ghg	=sum(		whbr10d_ghg,	wrice10d_ghg,	crackot10d_ghg,	engl10d_ghg,	muff10d_ghg,	pcake10d_ghg,	pasta10d_ghg,	pretz10d_ghg);					
			pota_ghg	=sum(	fries10d_ghg,	pot10d_ghg,	pchip10d_ghg);											
			marg_ghg	=sum(	marg10d_ghg);									
			ssbs_ghg	=sum(	cola10d_ghg,	otsug10d_ghg,	punch10d_ghg);											
			swee_ghg	=sum(	mchoc10d_ghg,	dchoc10d_ghg,	cdyw10d_ghg,	cdywo10d_ghg,	coknf10d_ghg,	cokh10d_ghg,	cokr10d_ghg,	donut10d_ghg,	cake10d_ghg,	piehr10d_ghg,	sroll10d_ghg,	jam10d_ghg);		
			dbev_ghg	=sum(		lccaf10d_ghg,	lcnoc10d_ghg);											
			afat_ghg	=sum(		but10d_ghg,	spbut10d_ghg);							
			dair_ghg	=sum(	skim10d_ghg,	m1or210d_ghg,	whole10d_ghg,	sherb10d_ghg,	icecr10d_ghg,	plyog10d_ghg,	artyog10d_ghg,	flyog10d_ghg,	cream10d_ghg,	cotch10d_ghg,	crmch10d_ghg,	otch10d_ghg,	dcofdk10d_ghg);	
			eggs_ghg	=sum(	eggom10d_ghg,	egg10d_ghg);												
			fish_ghg	=sum(	ctuna10d_ghg,	bfsh10d_ghg,	dkfsh10d_ghg,	ofish10d_ghg,	shrim10d_ghg);									
			rmea_ghg	=sum(	bacon10d_ghg,	dog10d_ghg,	pmsan10d_ghg,	procm10d_ghg,	hamb10d_ghg,		bmix10d_ghg,	pmain10d_ghg,	bmain10d_ghg);					
			chik_ghg	=sum(	chwi10d_ghg,	chwo10d_ghg,	chksa10d_ghg,	ctdog10d_ghg);										
			wgrn_land	=sum(	cer10d_land,	ckcer10d_land,	oat10d_land,	dkbr10d_land,	brice10d_land,	ryebr10d_land,	wgerm10d_land,	oatbr10d_land,	popc10d_land,	ffpop10d_land,	tort10d_land,	crackww10d_land);
			frut_land	=sum(	rais10d_land,	prune10d_land,	ban10d_land,	cant10d_land,	avo10d_land,	appl10d_land,	peach10d_land,	apric10d_land,	oran10d_land,	grfr10d_land,	straw10d_land,	blueb10d_land,	mdrfr10d_land);	
			vegt_land	=sum(	tom10d_land,	toj10d_land,	tosau10d_land,	tosou10d_land,	salsa10d_land,	brocc10d_land,	cabb10d_land,	cauli10d_land,	bruss10d_land,	rcar10d_land,	ccar10d_land,	mixv10d_land,	yam10d_land,	
					kale10d_land,	cspin10d_land,	rspin10d_land,	ilett10d_land,	rlett10d_land,	cel10d_land,	grpep10d_land,	oniog10d_land,	oniov10d_land,	corn10d_land,	garl10d_land,	osqua10d_land,	eggpl10d_land);	
			nuts_land	=sum(	pbut10d_land,	pnut10d_land,	wnut10d_land,	onut10d_land,	flaxd10d_land);									
			legu_land	=sum(	sbean10d_land,	tofu10d_land,	bean10d_land,	peas10d_land,	soy10d_land);									
			vego_land	=sum(		ooil10d_land,	dress10d_land);					
			teco_land	=sum(	tea10d_land,	dtea10d_land,	decaf10d_land,	coff10d_land);										
			frjc_land	=sum(		aj10d_land,	oj10d_land,	ojca10d_land,	prunj10d_land,	othjf10d_land);								
			rgrn_land	=sum(		whbr10d_land,	wrice10d_land,	crackot10d_land,	engl10d_land,	muff10d_land,	pcake10d_land,	pasta10d_land,	pretz10d_land);					
			pota_land	=sum(	fries10d_land,	pot10d_land,	pchip10d_land);											
			marg_land	=sum(	marg10d_land);									
			ssbs_land	=sum(	cola10d_land,	otsug10d_land,	punch10d_land);											
			swee_land	=sum(	mchoc10d_land,	dchoc10d_land,	cdyw10d_land,	cdywo10d_land,	coknf10d_land,	cokh10d_land,	cokr10d_land,	donut10d_land,	cake10d_land,	piehr10d_land,	sroll10d_land,	jam10d_land);		
			dbev_land	=sum(		lccaf10d_land,	lcnoc10d_land);											
			afat_land	=sum(		but10d_land,	spbut10d_land);							
			dair_land	=sum(	skim10d_land,	m1or210d_land,	whole10d_land,	sherb10d_land,	icecr10d_land,	plyog10d_land,	artyog10d_land,	flyog10d_land,	cream10d_land,	cotch10d_land,	crmch10d_land,	otch10d_land,	dcofdk10d_land);	
			eggs_land	=sum(	eggom10d_land,	egg10d_land);												
			fish_land	=sum(	ctuna10d_land,	bfsh10d_land,	dkfsh10d_land,	ofish10d_land,	shrim10d_land);									
			rmea_land	=sum(	bacon10d_land,	dog10d_land,	pmsan10d_land,	procm10d_land,	hamb10d_land,	bmix10d_land,	pmain10d_land,	bmain10d_land);					
			chik_land	=sum(	chwi10d_land,	chwo10d_land,	chksa10d_land,	ctdog10d_land);										
			wgrn_bw	=sum(			cer10d_bw,	ckcer10d_bw,	oat10d_bw,	dkbr10d_bw,	brice10d_bw,	ryebr10d_bw,	wgerm10d_bw,	oatbr10d_bw,	popc10d_bw,	ffpop10d_bw,	tort10d_bw,	crackww10d_bw);
			frut_bw	=sum(	rais10d_bw,	prune10d_bw,	ban10d_bw,	cant10d_bw,	avo10d_bw,	appl10d_bw,	peach10d_bw,	apric10d_bw,	oran10d_bw,	grfr10d_bw,	straw10d_bw,	blueb10d_bw,	mdrfr10d_bw);	
			vegt_bw	=sum(	tom10d_bw,	toj10d_bw,	tosau10d_bw,	tosou10d_bw,	salsa10d_bw,	brocc10d_bw,	cabb10d_bw,	cauli10d_bw,	bruss10d_bw,	rcar10d_bw,	ccar10d_bw,	mixv10d_bw,	yam10d_bw,	
					kale10d_bw,	cspin10d_bw,	rspin10d_bw,	ilett10d_bw,	rlett10d_bw,	cel10d_bw,	grpep10d_bw,	oniog10d_bw,	oniov10d_bw,	corn10d_bw,	garl10d_bw,	osqua10d_bw,	eggpl10d_bw);	
			nuts_bw	=sum(	pbut10d_bw,	pnut10d_bw,	wnut10d_bw,	onut10d_bw,	flaxd10d_bw);									
			legu_bw	=sum(	sbean10d_bw,	tofu10d_bw,	bean10d_bw,	peas10d_bw,	soy10d_bw);									
			vego_bw	=sum(		ooil10d_bw,	dress10d_bw);					
			teco_bw	=sum(	tea10d_bw,	dtea10d_bw,	decaf10d_bw,	coff10d_bw);										
			frjc_bw	=sum(		aj10d_bw,	oj10d_bw,	ojca10d_bw,	prunj10d_bw,	othjf10d_bw);								
			rgrn_bw	=sum(		whbr10d_bw,	wrice10d_bw,	crackot10d_bw,	engl10d_bw,	muff10d_bw,	pcake10d_bw,	pasta10d_bw,	pretz10d_bw);					
			pota_bw	=sum(	fries10d_bw,	pot10d_bw,	pchip10d_bw);											
			marg_bw	=sum(	marg10d_bw);									
			ssbs_bw	=sum(	cola10d_bw,	otsug10d_bw,	punch10d_bw);											
			swee_bw	=sum(	mchoc10d_bw,	dchoc10d_bw,	cdyw10d_bw,	cdywo10d_bw,	coknf10d_bw,	cokh10d_bw,	cokr10d_bw,	donut10d_bw,	cake10d_bw,	piehr10d_bw,	sroll10d_bw,	jam10d_bw);		
			dbev_bw	=sum(		lccaf10d_bw,	lcnoc10d_bw);											
			afat_bw	=sum(		but10d_bw,	spbut10d_bw);							
			dair_bw	=sum(	skim10d_bw,	m1or210d_bw,	whole10d_bw,	sherb10d_bw,	icecr10d_bw,	plyog10d_bw,	artyog10d_bw,	flyog10d_bw,	cream10d_bw,	cotch10d_bw,	crmch10d_bw,	otch10d_bw,	dcofdk10d_bw);	
			eggs_bw	=sum(	eggom10d_bw,	egg10d_bw);												
			fish_bw	=sum(	ctuna10d_bw,	bfsh10d_bw,	dkfsh10d_bw,	ofish10d_bw,	shrim10d_bw);									
			rmea_bw	=sum(	bacon10d_bw,	dog10d_bw,	pmsan10d_bw,	procm10d_bw,	hamb10d_bw,	bmix10d_bw,	pmain10d_bw,	bmain10d_bw);					
			chik_bw	=sum(	chwi10d_bw,	chwo10d_bw,	chksa10d_bw,	ctdog10d_bw);

			wgrn_nr	=sum(			cer10d_nr,	ckcer10d_nr,	oat10d_nr,	dkbr10d_nr,	brice10d_nr,	ryebr10d_nr,	wgerm10d_nr,	oatbr10d_nr,	popc10d_nr,	ffpop10d_nr,	tort10d_nr,	crackww10d_nr);	
			frut_nr	=sum(	rais10d_nr,	prune10d_nr,	ban10d_nr,	cant10d_nr,	avo10d_nr,	appl10d_nr,	peach10d_nr,	apric10d_nr,	oran10d_nr,	grfr10d_nr,	straw10d_nr,	blueb10d_nr,	mdrfr10d_nr);		
			vegt_nr	=sum(	tom10d_nr,	toj10d_nr,	tosau10d_nr,	tosou10d_nr,	salsa10d_nr,	brocc10d_nr,	cabb10d_nr,	cauli10d_nr,	bruss10d_nr,	rcar10d_nr,	ccar10d_nr,	mixv10d_nr,	yam10d_nr,	osqua10d_nr,	eggpl10d_nr,
					kale10d_nr,	cspin10d_nr,	rspin10d_nr,	ilett10d_nr,	rlett10d_nr,	cel10d_nr,	grpep10d_nr,	oniog10d_nr,	oniov10d_nr,	corn10d_nr,	garl10d_nr);				
			nuts_nr	=sum(	pbut10d_nr,	pnut10d_nr,	wnut10d_nr,	onut10d_nr,	flaxd10d_nr);										
			legu_nr	=sum(	sbean10d_nr,	tofu10d_nr,	bean10d_nr,	peas10d_nr,	soy10d_nr);										
			vego_nr	=sum(		ooil10d_nr,	dress10d_nr);						
			teco_nr	=sum(	tea10d_nr,	dtea10d_nr,	decaf10d_nr,	coff10d_nr);											
			frjc_nr	=sum(		aj10d_nr,	oj10d_nr,	ojca10d_nr,	prunj10d_nr,	othjf10d_nr);									
			rgrn_nr	=sum(		whbr10d_nr,	wrice10d_nr,	crackot10d_nr,	engl10d_nr,	muff10d_nr,	pcake10d_nr,	pasta10d_nr,	pretz10d_nr);						
			pota_nr	=sum(	fries10d_nr,	pot10d_nr,	pchip10d_nr);												
			marg_nr	=sum(	marg10d_nr);										
			ssbs_nr	=sum(	cola10d_nr,	otsug10d_nr,	punch10d_nr);												
			swee_nr	=sum(	mchoc10d_nr,	dchoc10d_nr,	cdyw10d_nr,	cdywo10d_nr,	coknf10d_nr,	cokh10d_nr,	cokr10d_nr,	donut10d_nr,	cake10d_nr,	piehr10d_nr,	sroll10d_nr,	jam10d_nr);			
			dbev_nr	=sum(		lccaf10d_nr,	lcnoc10d_nr);												
			afat_nr	=sum(		but10d_nr,	spbut10d_nr);								
			dair_nr	=sum(	skim10d_nr,	m1or210d_nr,	whole10d_nr,	sherb10d_nr,	icecr10d_nr,	plyog10d_nr,	artyog10d_nr,	flyog10d_nr,	cream10d_nr,	cotch10d_nr,	crmch10d_nr,	otch10d_nr,	dcofdk10d_nr);		
			eggs_nr	=sum(	eggom10d_nr,	egg10d_nr);													
			fish_nr	=sum(	ctuna10d_nr,	bfsh10d_nr,	dkfsh10d_nr,	ofish10d_nr,	shrim10d_nr);										
			rmea_nr	=sum(	bacon10d_nr,	dog10d_nr,	pmsan10d_nr,	procm10d_nr,	hamb10d_nr,		bmix10d_nr,	pmain10d_nr,	bmain10d_nr);						
			chik_nr	=sum(	chwi10d_nr,	chwo10d_nr,	chksa10d_nr,	ctdog10d_nr);						
			proc sort;by id;run;
			proc means data=env N mean std min max ; var total_ghg; run; /*N= 24029*/

/**************************** Read records from cleaned long dataset****************************/
libname here "&phdscoredir";
data hpphd; set here.hpphd(where=(interval=12)); 
							keep id phd_10 phd_10_20; /*phdi here are carried forward from previous years if missing, data applied inclusion & exclusion criteria*/
							phd_10_20= phd_10/20; 
							id=id-200000000; run; 


			proc means data=hpphd N mean std min max ; var phd_10; run; /*N= 34756*/
			proc sort; by id; run;

/*AHEI*/
			libname dietsc "&dietscore_dir/DIETSCORES/HPFS";
    		data ahei2010_8610; set dietsc.hnahei10l; ahei2010_noETOH10=nAHEI10_noal; keep id ahei2010_noETOH10;  proc sort; by id; run;


/*AMED*/
			libname amed "&hpfs_dietscores/hpfs.dietqual/";
			data amed8610; infile "&hpfs_dietscores/hpfs.dietqual/EMED10HPFS" ; 	
							input	@1 id 1-6 @8 emed10h 6.2; rename emed10h=amed10;  proc sort; by id; run;



/*DASH*/
			libname DASH "&hpfs_dash_old/stroke/paper/2004_programreview/HPFS/DIETS/";
			data dash8610; infile "&hpfs_dietscores/hpfs.dietqual/DASHHPFS10" ; 	
							input	@1 id 1-6 @8 dash10q 6.2; rename dash10q=dash10;  proc sort; by id; run;
			

		 

/*HEI2015*/
			libname HEI2015 "&dietscore_dir/DIETSCORES/HEI2015";
			data hei2015_8610; set HEI2015.hpfshei10;  keep id hei10;    proc sort; by id; run;

		
/*PDI*/
			data pdi8610; infile "&pdi_dir/PDIs/HPFS/PLANTINDEX10HPFSMB.dat" ; 
							input	id 1-6 @8 pdi10 6.2 @18 hpdi10 6.2	@28 updi10 6.2; proc sort; by id; run;

										
		

 %hp_der (keep=	 id	/*dob*/	dbmy86 dbmy09 bdt height); 
 			bdt=  dbmy86; run; 
	
 %hp_der_2(keep= id rtmnyr10 smoke08 smoke10 smkever smk_ps smk_ct wt10);				

			 		if smoke10 in (1,5)  then smkever=0;
			 else if  smoke10 in(2,3,4)  then smkever=1;	
  			 if smoke10=2 	then smk_ps=1; else smk_ps=0;   /***past smker***/
		     if smoke10=4 	then smk_ct=1; else smk_ct=0; run;   /**current smker**/
			proc means data=hp_der_2 N mean std min max ; var rtmnyr10; run; /*N=51529*/


 
 %hp86(keep= id seuro86 scand86 ocauc86 afric86 asian86 race ethnic);

                  if seuro86=1 then race =1;/*Southern European, Mediterranean */
		     else if scand86=1 then race =1;/*Scandinavian*/
		     else if ocauc86=1 then race =1;/*Other Caucasian */
		     else if afric86=1 then race =2;/*Afro-American */
		     else if asian86=1 then race =3;/*Asian, oriental*/
			 else					race=4;/*Other */

			 		ethnic=race; run; /*for consistency with nhs code*/


%hp10(keep=id wt10 mar10 lalon10
			pros10  lymp10  ocan10  colc10  mel10  can10
			db10 hbp10 str10 chol10 mi10 str10 cabg10 cvd10
			asp10 mvt10);	
	  			if db10=1 	then db10=1;	else db10=0;
	           if str10=1 	then str10=1;	else str10=0;
	           if hbp10=1 	then hbp10=1;	else hbp10=0;
	           if chol10=1 	then chol10=1;	else chol10=0; 
			   if mi10=1 or str10=1 or cabg10=1 then cvd10=1;else cvd10=0;
			   if pros10=1 or lymp10=1 or ocan10=1 or colc10=1 or mel10=1 then can10=1; else can10=0;
			   if asp10=1 	then asp10=1;	else asp10=0;
	           if mvt10=1 	then mvt10=1;	else mvt10=0; run;


%hmet8616(keep= id act08 act10);
			if act10 >900 then act10=. ; run; /*clean 998,999 to missing*/					
			proc stdize data=hmet8616 out=hmet8616 reponly method=mean; var act10; run;/*fill in missing by mean value*/
                                                  





data index10;
				merge hp_der_2 (in=a) hp_der hpphd(in=b) env (in=c) /*hpphd include PHDI and unique ID*/
						/*diet scores*/ ahei2010_8610  amed8610 dash8610 hei2015_8610 pdi8610
						/*covariates*/	hp86 hp10 hmet8616
						end=_end_;
				by id;

				/***PPP, pleaes update all the data according to the comments from the other program.
				Also, make sure to exclude following ineligible/ouptout people from all programs:
				1. birthday=.
				2. not in %der8917

				At some point %derXXXX is altered regarding ineligible of participants. So now we need to make sure data meet the above criteria.

				Your other program excluded the people as requried, so it's fine.
				*/
				if a and b and c;


				lgphdi10=log(phd_10);
				lgphdi10_20=log(phd_10/20);
				lgahei2010_noETOH10=log(ahei2010_noETOH10);

				if amed10=0 then lgamed10=log(0.0001); else lgamed10=log(amed10);
				if dash10=0 then lgdash10=log(0.0001); else lgdash10=log(dash10);
				if hei10=0  then lghei10=log(0.0001);  else lghei10=log(hei10);
				

				lgpdi10=log(pdi10);
				lghpdi10=log(hpdi10);
				lgupdi10=log(updi10);

				lgcalor10n=log(calor10n);

				lgtotal_land=log(total_land);
				lgtotal_nr=log(total_nr);
				lgtotal_bw=log(total_bw);
				lgtotal_ghg=log(total_ghg);

				total_ghg_std=(total_ghg/calor10n)*2500;
				total_land_std=(total_land/calor10n)*2500;
				total_nr_std=(total_nr/calor10n)*2500;
				total_bw_std=(total_bw/calor10n)*2500;

				   age10=int((rtmnyr10-bdt)/12);
				if age10 =< 0 then age10=.;
				
	           		 if age10<60 then agegp=0;     **** Define the agegp in the i-th period;
	            else if age10<65 then agegp=1;
	            else if age10<70 then agegp=2;
	            else if age10<75 then agegp=3;
	            else if age10<80 then agegp=4;
	            else agegp=5;
	            if age10=. then agegp=.;

				if wt10=0 then wt10=.;
				bmi10=.;
				if height>0 and wt10>0 then bmi10=(wt10*0.45359237)/
				        							((height*25.4/1000)*(height*25.4/1000));
	

				if ethnic=1 then white=1;else white=0;
				if mar10=1 then marry=1;else marry=0;
				if mvt10=1 then mvit=1; else mvit=0;
				

				%beginex();
				   %exclude(bdt eq .);
				   %exclude(calor10n < 800); 
				   %exclude(calor10n > 4200);
				%output();
				%endex();
				run;


/*Checking values of important variables*/
				proc means N mean data=index10;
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

				     age10 bmi10 white marry smkever smk_ps smk_ct act10 calor10n mvit hbp10 chol10 db10 can10
				     phd_10 ahei2010_noETOH10 amed10 dash10 hei10 pdi10 hpdi10 updi10 ;
				run;






/*Checking distribution of variables*/
                ods graphics on/ width=8in height=10in;
                ods results off; ods listing close; ods pdf file="HP environment and diet variables.pdf";

				proc univariate data=index10; 
					var total_ghg 		total_land 		total_nr 		total_bw 
						total_ghg_std 	total_land_std 	total_nr_std 	total_bw_std
						phd_10 			ahei2010_noETOH10 				updi10 pdi10 hpdi10;
					histogram / normal; run;

				ods graphics off; ods pdf close; ods listing; ods results on;



/*Calculate residuals of Environmental attributes after adjustment for calorie intake*/
proc glm data=index10; model lgtotal_land 	= lgcalor10n; output out=index10 r=lgtotal_landr; 	run;
proc glm data=index10; model lgtotal_nr 	= lgcalor10n; output out=index10 r=lgtotal_nrr;		run;
proc glm data=index10; model lgtotal_bw 	= lgcalor10n; output out=index10 r=lgtotal_bwr;		run;
proc glm data=index10; model lgtotal_ghg 	= lgcalor10n; output out=index10 r=lgtotal_ghgr;	run;


/*create quintiles of residuals of Environmental attributes*/
proc rank data=index10 out=index10 groups=5;
			var 	lgtotal_landr 	lgtotal_nrr 	lgtotal_bwr 	lgtotal_ghgr ;
			ranks 	total_landq 	total_nrq 		total_bwq 		total_ghgq   ;	run;


/*Calculate residuals of dietary scores after adjustment for calorie intake*/
proc glm data=index10;model lgphdi10 			 = lgcalor10n;output out=index10 r=lgphdi10r;		run;
proc glm data=index10;model lgphdi10_20 		 = lgcalor10n;output out=index10 r=lgphdi10r_20;	run;
proc glm data=index10;model lgahei2010_noETOH10 = lgcalor10n;output out=index10 r=lgahei2010r;		run;
proc glm data=index10;model lgamed10 			 = lgcalor10n;output out=index10 r=lgamed10r;		run;
proc glm data=index10;model lgdash10 			 = lgcalor10n;output out=index10 r=lgdash10r;		run;
proc glm data=index10;model lghei10 			 = lgcalor10n;output out=index10 r=lghei10r;		run;
proc glm data=index10;model lgpdi10 			 = lgcalor10n;output out=index10 r=lgpdi10r;		run;
proc glm data=index10;model lghpdi10 			 = lgcalor10n;output out=index10 r=lghpdi10r;		run;
proc glm data=index10;model lgupdi10 			 = lgcalor10n;output out=index10 r=lgupdi10r;		run;


/*create quintiles of residuals of diet score*/
proc rank data=index10 out=index10 groups=5;
var 	lgphdi10r lgphdi10r_20 	lgpdi10r 	lghpdi10r 	lgupdi10r 	lgahei2010r 	lgamed10r	lgdash10r	lghei10r	phd_10 		pdi10	hpdi10	updi10	ahei2010_noETOH10	amed10	dash10	hei10 ;
ranks  	phdi10rq  phdi10rq_20 	pdi10rq 	hpdi10rq 	updi10rq 	ahei2010rq  	amed10rq	dash10rq	hei10rq		phd_10q		pdi10q	hpdi10q	updi10q	ahei2010_noETOH10q	amed10q	dash10q	hei10q; run;



/*Median of each quintiles of residuals of diet score for p-trend*/
proc means data=index10 median;class phd_10q;		var phd_10;			run;

proc means data=index10 median;class phdi10rq;		var phd_10;			run;
proc means data=index10 median;class pdi10rq;		var pdi10;			run;
proc means data=index10 median;class hpdi10rq;		var hpdi10;			run;
proc means data=index10 median;class updi10rq;		var updi10;			run;
proc means data=index10 median;class ahei2010rq;	var ahei2010_noETOH10;run;
proc means data=index10 median;class amed10rq;		var amed10;			run;
proc means data=index10 median;class dash10rq;		var dash10;			run;
proc means data=index10 median;class hei10rq;		var hei10;			run;

data index10;
set index10;

			if phd_10q =0 then phd_10qtrend =71.3635969;
			if phd_10q =1 then phd_10qtrend =81.3973442;
			if phd_10q =2 then phd_10qtrend =88.3869997;
			if phd_10q =3 then phd_10qtrend =95.4433054;
			if phd_10q =4 then phd_10qtrend =106.0814294;

			if phdi10rq =0 then phdi10mdn =71.3635969;
			if phdi10rq =1 then phdi10mdn =81.3973442;
			if phdi10rq =2 then phdi10mdn =88.3869997;
			if phdi10rq =3 then phdi10mdn =95.4433054;
			if phdi10rq =4 then phdi10mdn =106.0814294;

			if pdi10rq =0 then pdi10mdn =46;
			if pdi10rq =1 then pdi10mdn =51;
			if pdi10rq =2 then pdi10mdn =54;
			if pdi10rq =3 then pdi10mdn =57;
			if pdi10rq =4 then pdi10mdn =62;

			if hpdi10rq =0 then hpdi10mdn =45;
			if hpdi10rq =1 then hpdi10mdn =51;
			if hpdi10rq =2 then hpdi10mdn =55;
			if hpdi10rq =3 then hpdi10mdn =59;
			if hpdi10rq =4 then hpdi10mdn =66;

			if updi10rq =0 then updi10mdn =44;
			if updi10rq =1 then updi10mdn =50;
			if updi10rq =2 then updi10mdn =54;
			if updi10rq =3 then updi10mdn =58;
			if updi10rq =4 then updi10mdn =64;

			if ahei2010rq =0 then ahei2010mdn =44.5640439;
			if ahei2010rq =1 then ahei2010mdn =52.4072875;
			if ahei2010rq =2 then ahei2010mdn =58.1157590;
			if ahei2010rq =3 then ahei2010mdn =64.2388466;
			if ahei2010rq =4 then ahei2010mdn =73.2727887;

			if amed10rq =0 then amed10mdn =2;
			if amed10rq =1 then amed10mdn =3;
			if amed10rq =2 then amed10mdn =4;
			if amed10rq =3 then amed10mdn =5;
			if amed10rq =4 then amed10mdn =6;

			if dash10rq =0 then dash10mdn =18;
			if dash10rq =1 then dash10mdn =21;
			if dash10rq =2 then dash10mdn =24;
			if dash10rq =3 then dash10mdn =27;
			if dash10rq =4 then dash10mdn =30;

			if hei10rq =0 then hei10mdn =60.2838239;
			if hei10rq =1 then hei10mdn =69.6328732;
			if hei10rq =2 then hei10mdn =75.6253560;
			if hei10rq =3 then hei10mdn =80.8600147;
			if hei10rq =4 then hei10mdn =87.2135333;
			run;


libname out "&workdir/";
data out.hp_env; set index10; run; 



/***************************************************************************/
/**************************Descriptive analysis************************************/
/****************************************************************************/



/*Environmental attributes by quintiles of diet score*/
			proc means data=index10 N Mean Std StdErr Min p5 p10 p25 p50 p75 p90 p95 max  stackods; 
					class phd_10q; 
					var phd_10 
						total_ghg_std 	total_land_std 	total_nr_std 	total_bw_std 
						total_ghg 		total_land 		total_nr 		total_bw;
					ods output summary=mean_env_q; run;

			proc means data=index10 N Mean Std StdErr Min p5 p10 p25 p50 p75 p90 p95 max  stackods; 
					var phd_10 /*no class*/
						total_ghg_std 	total_land_std 	total_nr_std 	total_bw_std
						total_ghg 		total_land 		total_nr 		total_bw;
					ods output summary=mean_env_all; run;

			data mean_env_q; 	set mean_env_q; 	val=put(p50,4.2)|| ' (' ||put(p25,4.2)|| '-' ||put(p75,4.2)|| ')';run;
			data mean_env_all; 	set mean_env_all; 	val=put(p50,4.2)|| ' (' ||put(p25,4.2)|| '-' ||put(p75,4.2)|| ')';run;

			proc export data=mean_env_all   outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="mean_env_all" ;run;		
			proc export data=mean_env_q     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="mean_env_q"   ;run;

%macro mean_dietscore(score,num);

			proc means data=index10 N Mean Std StdErr Min p5 p10 p25 p50 p75 p90 p95 max  stackods; 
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

			%mean_dietscore(phd_10,1);
			%mean_dietscore(ahei2010_noETOH10,2);
			%mean_dietscore(amed10,3);
			%mean_dietscore(dash10,4);
			%mean_dietscore(hei10,5);
			%mean_dietscore(pdi10,6);
			%mean_dietscore(hpdi10,7);
			%mean_dietscore(updi10,8);

			data mean_diet_q; set mean_diet_q1-mean_diet_q8; run;
			proc export data=mean_diet_q     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="mean_diet_q"   ;run;





/*Table 1 by quintiles of each Environmental attributes*/
			%table1(data=index10,
			        agegroup =  agegp,
			        exposure =  total_ghgq,
			        varlist  =  total_ghg phd_10 ahei2010_noETOH10 amed10 dash10 hei10 pdi10 hpdi10 updi10 age10 bmi10 white marry smk_ps smk_ct act10 calor10n mvit hbp10 chol10 db10 cvd10 can10,                                                    
			        noadj    =  age10 ,     
			        cat      =  white smk_ps smk_ct marry mvit hbp10 chol10 db10 cvd10 can10, 
			        rtftitle =  Characteristics in the HPFS 2010, 
			        landscape=  F,                               
			        file     =  hp.table1.ghg, 
			        dec      =  1,
			        uselbl   =  F,
			        pctn     =  pctn);run;

			%table1(data=index10,
			        agegroup =  agegp,
			        exposure =  total_landq,
			        varlist  =  total_land phd_10 ahei2010_noETOH10 amed10 dash10 hei10 pdi10 hpdi10 updi10 age10 bmi10 white marry smk_ps smk_ct act10 calor10n mvit hbp10 chol10 db10 cvd10 can10,                                                    
			        noadj    =  age10 ,     
			        cat      =  white smk_ps smk_ct marry mvit hbp10 chol10 db10 cvd10 can10, 
			        rtftitle =  Characteristics in the HPFS 2010, 
			        landscape=  F,                               
			        file     =  hp.table1.land, 
			        dec      =  1,
			        uselbl   =  F,
			        pctn     =  pctn);run;

			%table1(data=index10,
			        agegroup =  agegp,
			        exposure =  total_nrq,
			        varlist  =  total_nr phd_10 ahei2010_noETOH10 amed10 dash10 hei10 pdi10 hpdi10 updi10 age10 bmi10 white marry smk_ps smk_ct act10 calor10n mvit hbp10 chol10 db10 cvd10 can10,                                                    
			        noadj    =  age10 ,     
			        cat      =  white smk_ps smk_ct marry mvit hbp10 chol10 db10 cvd10 can10, 
			        rtftitle =  Characteristics in the HPFS 2010, 
			        landscape=  F,                               
			        file     =  hp.table1.nr, 
			        dec      =  1,
			        uselbl   =  F,
			        pctn     =  pctn);run;

			%table1(data=index10,
			        agegroup =  agegp,
			        exposure =  total_bwq,
			        varlist  =  total_bw phd_10 ahei2010_noETOH10 amed10 dash10 hei10 pdi10 hpdi10 updi10 age10 bmi10 white marry smk_ps smk_ct act10 calor10n mvit hbp10 chol10 db10 cvd10 can10,                                                    
			        noadj    =  age10 ,     
			        cat      =  white smk_ps smk_ct marry mvit hbp10 chol10 db10 cvd10 can10, 
			        rtftitle =  Characteristics in the HPFS 2010, 
			        landscape=  F,                               
			        file     =  hp.table1.bw, 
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
						proc reg data=index10 ;
						model &outcome.=&expo./ clb;	run;
						
								data x1; set x1; where index(variable,"&expo."); length energy $10; energy="unadj";run;

						ODS OUTPUT ParameterEstimates= x2;
						proc reg data=index10 ;
						model &outcome.=&expo. calor10n/ clb; run;
						
								data x2; set x2;where index(variable,"&expo."); length energy $10; energy="adj";run;
						
						data regress&num.; set x1 x2;
						 coef=put(Estimate,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')'; run;

				%mend;



				%regress(total_ghg_std, 	phd_10,1);
				%regress(total_nr_std, 		phd_10,2);
				%regress(total_land_std, 	phd_10,3);
				%regress(total_bw_std, 		phd_10,4);


				%regress(total_ghg, 	phd_10,5);
				%regress(total_nr, 		phd_10,6);
				%regress(total_land, 	phd_10,7);
				%regress(total_bw, 		phd_10,8);

				data regress; set regress1-regress8;
				proc export data=regress     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="continuous PHDI" ;run;

				%regress(total_ghg_std, 	phd_10_20,1);
				%regress(total_nr_std, 		phd_10_20,2);
				%regress(total_land_std, 	phd_10_20,3);
				%regress(total_bw_std, 		phd_10_20,4);

				%regress(total_ghg, 	phd_10_20,5);
				%regress(total_nr, 		phd_10_20,6);
				%regress(total_land, 	phd_10_20,7);
				%regress(total_bw, 		phd_10_20,8);



				data regress; set regress1-regress8;
				proc export data=regress     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="continuous PHDI_scale20" ;run;




				%macro quintile(outcome,expo,num);

						data x1 x2 y1 y2 quintile&num. quintile_mean&num.; stop; run;

						ODS OUTPUT LSMeanCL= x1;
						ODS OUTPUT ParameterEstimates= y1;

						proc glm data=index10; class &expo.(ref=first);
						model &outcome.=&expo./solution CLPARM;	
						lsmeans &expo./cl; run;
						
								data x1; set x1;length energy $20; energy="unadj";run;
								data y1; set y1;where index(parameter,"&expo."); length energy $20; energy="unadj";run;




						ODS OUTPUT LSMeanCL= x2;
						ODS OUTPUT ParameterEstimates= y2;

						proc glm data=index10; class &expo.(ref=first);
						model &outcome.=&expo. calor10n/solution CLPARM;	
						lsmeans &expo./cl; run;
						
								data x2; set x2;length energy $20; energy="adj";run;
								data y2; set y2;where index(parameter,"&expo."); length energy $20; energy="adj";run;
						
						data quintile_mean&num.; set x1 x2;
							mean= put(LSMean,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')'; run;

						data quintile&num.; set y1 y2;
							coef=put(Estimate,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')'; run;

				%mend;
				%quintile(total_ghg_std, 	phd_10q,1);
				%quintile(total_nr_std, 	phd_10q,2);
				%quintile(total_land_std, 	phd_10q,3);
				%quintile(total_bw_std, 	phd_10q,4);

				%quintile(total_ghg, 	phd_10q,5);
				%quintile(total_nr, 	phd_10q,6);
				%quintile(total_land, 	phd_10q,7);
				%quintile(total_bw, 	phd_10q,8);

				data quintile; set quintile1-quintile8;
				proc export data=quintile     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="quintile PHDI" ;run;



				data quintile_mean; set quintile_mean1-quintile_mean8;
				proc export data=quintile_mean   outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="quintile PHDI_mean" ;run;




				/*p-trend for quintiles*/	

				%regress(total_ghg_std, 	phd_10qtrend,1);
				%regress(total_nr_std, 		phd_10qtrend,2);
				%regress(total_land_std, 	phd_10qtrend,3);
				%regress(total_bw_std, 		phd_10qtrend,4);

				%regress(total_ghg, 	phd_10qtrend,5);
				%regress(total_nr, 		phd_10qtrend,6);
				%regress(total_land, 	phd_10qtrend,7);
				%regress(total_bw, 		phd_10qtrend,8);

				data regress; set regress1-regress8;
				proc export data=regress     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="quintile PHDI_trend" ;run;





/* Residual method from Dong Wang*/
				%macro adjmean(var2, var1);

						proc glm data=index10;
						class &var1;
						model &var2= &var1 calor10n/solution;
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


				%adjmean(total_ghg_std, 	phdi10rq);
				%adjmean(total_nr_std, 		phdi10rq);
				%adjmean(total_land_std, 	phdi10rq);
				%adjmean(total_bw_std, 		phdi10rq);

				%adjmean(total_ghg_std, pdi10rq);
				%adjmean(total_nr_std, pdi10rq);
				%adjmean(total_land_std, pdi10rq);
				%adjmean(total_bw_std, pdi10rq);

				%adjmean(total_ghg_std, hpdi10rq);
				%adjmean(total_nr_std, hpdi10rq);
				%adjmean(total_land_std, hpdi10rq);
				%adjmean(total_bw_std, hpdi10rq);

				%adjmean(total_ghg_std, updi10rq);
				%adjmean(total_nr_std, updi10rq);
				%adjmean(total_land_std, updi10rq);
				%adjmean(total_bw_std, updi10rq);

				%adjmean(total_ghg_std, ahei2010rq);
				%adjmean(total_nr_std, ahei2010rq);
				%adjmean(total_land_std, ahei2010rq);
				%adjmean(total_bw_std, ahei2010rq);


				%adjmean(total_ghg_std, amed10rq);
				%adjmean(total_nr_std, amed10rq);
				%adjmean(total_land_std, amed10rq);
				%adjmean(total_bw_std, amed10rq);

				%adjmean(total_ghg_std, dash10rq);
				%adjmean(total_nr_std, dash10rq);
				%adjmean(total_land_std, dash10rq);
				%adjmean(total_bw_std, dash10rq);

				%adjmean(total_ghg_std, hei10rq);
				%adjmean(total_nr_std, hei10rq);
				%adjmean(total_land_std, hei10rq);
				%adjmean(total_bw_std, hei10rq);


data all_adjmean;
set 
				phdi10rqtotal_ghg_std
				phdi10rqtotal_nr_std
				phdi10rqtotal_land_std
				phdi10rqtotal_bw_std

				pdi10rqtotal_ghg_std
				pdi10rqtotal_nr_std
				pdi10rqtotal_land_std
				pdi10rqtotal_bw_std

				hpdi10rqtotal_ghg_std
				hpdi10rqtotal_nr_std
				hpdi10rqtotal_land_std
				hpdi10rqtotal_bw_std

				updi10rqtotal_ghg_std
				updi10rqtotal_nr_std
				updi10rqtotal_land_std
				updi10rqtotal_bw_std

				ahei2010rqtotal_ghg_std
				ahei2010rqtotal_nr_std
				ahei2010rqtotal_land_std
				ahei2010rqtotal_bw_std

				amed10rqtotal_ghg_std
				amed10rqtotal_nr_std
				amed10rqtotal_land_std
				amed10rqtotal_bw_std

				dash10rqtotal_ghg_std
				dash10rqtotal_nr_std
				dash10rqtotal_land_std
				dash10rqtotal_bw_std

				hei10rqtotal_ghg_std
				hei10rqtotal_nr_std
				hei10rqtotal_land_std
				hei10rqtotal_bw_std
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


			proc export data=all_adjmean     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="residual_quintile PHDI_mean" ;run;



/*Calculate p-trend*/

			%macro adjmean_ptrend(var2, var1);
			  ods output ParameterEstimates=trend;
			proc glm data=index10;
			model &var2= &var1 calor10n/solution;
			run;
			quit;
			ods output close;

			data &var2.&var1.;length parameter env $20;
			  set trend;
			  if Parameter="&var1.";
				 env="&var2.";
			run;
			%mend;

			%adjmean_ptrend(total_ghg_std, 	phdi10mdn);
			%adjmean_ptrend(total_nr_std, 		phdi10mdn);
			%adjmean_ptrend(total_land_std, 	phdi10mdn);
			%adjmean_ptrend(total_bw_std, 		phdi10mdn);

			%adjmean_ptrend(total_ghg_std, pdi10mdn);
			%adjmean_ptrend(total_nr_std, pdi10mdn);
			%adjmean_ptrend(total_land_std, pdi10mdn);
			%adjmean_ptrend(total_bw_std, pdi10mdn);

			%adjmean_ptrend(total_ghg_std, hpdi10mdn);
			%adjmean_ptrend(total_nr_std, hpdi10mdn);
			%adjmean_ptrend(total_land_std, hpdi10mdn);
			%adjmean_ptrend(total_bw_std, hpdi10mdn);

			%adjmean_ptrend(total_ghg_std, updi10mdn);
			%adjmean_ptrend(total_nr_std, updi10mdn);
			%adjmean_ptrend(total_land_std, updi10mdn);
			%adjmean_ptrend(total_bw_std, updi10mdn);

			%adjmean_ptrend(total_ghg_std, ahei2010mdn);
			%adjmean_ptrend(total_nr_std, ahei2010mdn);
			%adjmean_ptrend(total_land_std, ahei2010mdn);
			%adjmean_ptrend(total_bw_std, ahei2010mdn);

			%adjmean_ptrend(total_ghg_std, amed10mdn);
			%adjmean_ptrend(total_nr_std, amed10mdn);
			%adjmean_ptrend(total_land_std, amed10mdn);
			%adjmean_ptrend(total_bw_std, amed10mdn);

			%adjmean_ptrend(total_ghg_std, dash10mdn);
			%adjmean_ptrend(total_nr_std, dash10mdn);
			%adjmean_ptrend(total_land_std, dash10mdn);
			%adjmean_ptrend(total_bw_std, dash10mdn);

			%adjmean_ptrend(total_ghg_std, hei10mdn);
			%adjmean_ptrend(total_nr_std, hei10mdn);
			%adjmean_ptrend(total_land_std, hei10mdn);
			%adjmean_ptrend(total_bw_std, hei10mdn);

			data all_adjmean_ptrend;
			set 
						total_ghg_stdphdi10mdn
						total_nr_stdphdi10mdn
						total_land_stdphdi10mdn
						total_bw_stdphdi10mdn

						total_ghg_stdpdi10mdn
						total_nr_stdpdi10mdn
						total_land_stdpdi10mdn
						total_bw_stdpdi10mdn

						total_ghg_stdhpdi10mdn
						total_nr_stdhpdi10mdn
						total_land_stdhpdi10mdn
						total_bw_stdhpdi10mdn

						total_ghg_stdupdi10mdn
						total_nr_stdupdi10mdn
						total_land_stdupdi10mdn
						total_bw_stdupdi10mdn

						total_ghg_stdahei2010mdn
						total_nr_stdahei2010mdn
						total_land_stdahei2010mdn
						total_bw_stdahei2010mdn
						
						total_ghg_stdamed10mdn
						total_nr_stdamed10mdn
						total_land_stdamed10mdn
						total_bw_stdamed10mdn

						total_ghg_stddash10mdn
						total_nr_stddash10mdn
						total_land_stddash10mdn
						total_bw_stddash10mdn

						total_ghg_stdhei10mdn
						total_nr_stdhei10mdn
						total_land_stdhei10mdn
						total_bw_stdhei10mdn

						;

						z=abs(Estimate/(StdErr*7));
						prob = 2 * (1 - cdf("Normal", z)); 
						if prob <0.0001 					then prob_format = "<0.0001"; 
						if prob >=0.0001 and prob <0.001 	then prob_format = "<0.001"; 
						if prob >=0.001 and prob <0.01 	then prob_format = "<0.01"; 
						if prob >=0.01 and prob <0.05 		then prob_format = "<0.05"; 
						if prob >=0.05 						then prob_format = ">=0.05"; 
						
						run;


			proc export data=all_adjmean_ptrend     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="residual_quintile PHDI_trend" ;run;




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

	%table_env(all_adjmean,	all_adjmean_ptrend,	phdi10rq, 	phdi10mdn,	a1); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	ahei2010rq, ahei2010mdn,a2); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	amed10rq, 	amed10mdn,	a3); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	dash10rq, 	dash10mdn,	a4); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	hei10rq, 	hei10mdn,	a5); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	pdi10rq, 	pdi10mdn,	a6); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	hpdi10rq, 	hpdi10mdn,	a7); 
	%table_env(all_adjmean,	all_adjmean_ptrend,	updi10rq, 	updi10mdn,	a8); 


	data main_all; set a1-a8; run;
	proc export data=main_all     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="table_PHDI_mean" ;run;


/*continuous diet scores*/


			%macro adjcon(var2,var1);

					data x1 ; stop; run;

					ODS OUTPUT ParameterEstimates= x1;
					proc reg data=index10 ;
					model &var2= &var1 calor10n/ clb; run;
						
					data &var1.&var2.;
					set x1; where index(variable,"&var1."); length env $20;
					env="&var1._adj";
					 coef=put(Estimate,4.2)|| ' (' ||put(LowerCL,4.2)|| ', ' ||put(UpperCL,4.2)|| ')';run;
					run;
			%mend;
			%adjcon(total_ghg_std, 		lgphdi10r);
			%adjcon(total_nr_std, 		lgphdi10r);
			%adjcon(total_land_std, 	lgphdi10r);
			%adjcon(total_bw_std, 		lgphdi10r);

			/*%adjcon(total_ghg_std, 		lgphdi10r_20);
			%adjcon(total_nr_std, 		lgphdi10r_20);
			%adjcon(total_land_std, 	lgphdi10r_20);
			%adjcon(total_bw_std, 		lgphdi10r_20);*/

			%adjcon(total_ghg_std, lgpdi10r);
			%adjcon(total_nr_std, lgpdi10r);
			%adjcon(total_land_std, lgpdi10r);
			%adjcon(total_bw_std, lgpdi10r);

			%adjcon(total_ghg_std, lghpdi10r);
			%adjcon(total_nr_std, lghpdi10r);
			%adjcon(total_land_std, lghpdi10r);
			%adjcon(total_bw_std, lghpdi10r);

			%adjcon(total_ghg_std, lgupdi10r);
			%adjcon(total_nr_std, lgupdi10r);
			%adjcon(total_land_std, lgupdi10r);
			%adjcon(total_bw_std, lgupdi10r);

			%adjcon(total_ghg_std, lgahei2010r);
			%adjcon(total_nr_std, lgahei2010r);
			%adjcon(total_land_std, lgahei2010r);
			%adjcon(total_bw_std, lgahei2010r);

			%adjcon(total_ghg_std, lgamed10r);
			%adjcon(total_nr_std, lgamed10r);
			%adjcon(total_land_std, lgamed10r);
			%adjcon(total_bw_std, lgamed10r);

			%adjcon(total_ghg_std, lgdash10r);
			%adjcon(total_nr_std, lgdash10r);
			%adjcon(total_land_std, lgdash10r);
			%adjcon(total_bw_std, lgdash10r);

			%adjcon(total_ghg_std, lghei10r);
			%adjcon(total_nr_std, lghei10r);
			%adjcon(total_land_std, lghei10r);
			%adjcon(total_bw_std, lghei10r);



			data all_adjcon;
			set 
							lgphdi10rtotal_ghg_std
							lgphdi10rtotal_nr_std
							lgphdi10rtotal_land_std
							lgphdi10rtotal_bw_std

							/*lgphdi10r_20total_ghg_std
							lgphdi10r_20total_nr_std
							lgphdi10r_20total_land_std
							lgphdi10r_20total_bw_std*/

							lgpdi10rtotal_ghg_std
							lgpdi10rtotal_nr_std
							lgpdi10rtotal_land_std
							lgpdi10rtotal_bw_std

							lghpdi10rtotal_ghg_std
							lghpdi10rtotal_nr_std
							lghpdi10rtotal_land_std
							lghpdi10rtotal_bw_std

							lgupdi10rtotal_ghg_std
							lgupdi10rtotal_nr_std
							lgupdi10rtotal_land_std
							lgupdi10rtotal_bw_std

							lgahei2010rtotal_ghg_std
							lgahei2010rtotal_nr_std
							lgahei2010rtotal_land_std
							lgahei2010rtotal_bw_std

							lgamed10rtotal_ghg_std
							lgamed10rtotal_nr_std
							lgamed10rtotal_land_std
							lgamed10rtotal_bw_std

							lgdash10rtotal_ghg_std
							lgdash10rtotal_nr_std
							lgdash10rtotal_land_std
							lgdash10rtotal_bw_std

							lghei10rtotal_ghg_std
							lghei10rtotal_nr_std
							lghei10rtotal_land_std
							lghei10rtotal_bw_std
							;
							run;


			proc export data=all_adjcon     outfile="./hpphd_environment_result.xlsx"     dbms=xlsx  replace; sheet="residual_PHDI continuous" ;run;


