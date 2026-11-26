

/* Decompose mixed dishes into simple components - Xiao Gu's code*/
data mixed_split;
set wlvs.dr_food_longform;

if cvisit="EXT" or cvisit=0 then delete; 

if cnccfdid in ( /*attract mixed dishes code*/
	'980',
	'2236',
	'2535',
	'3565',
	'4135',
	'4137',
	'4138',
	'4193',
	'4194',
	'4662',
	'4663',
	'4666',
	'4760',
	'4815',
	'4816',
	'4819',
	'4820',
	'4823',
	'4824',
	'4827',
	'4829',
	'4830',
	'5072',
	'5404',
	'5405',
	'5406',
	'5420',
	'5422',
	'5423',
	'5424',
	'5426',
	'5429',
	'5430',
	'5431',
	'5432',
	'5434',
	'5435',
	'5442',
	'5443',
	'5448',
	'5451',
	'5452',
	'5453',
	'5454',
	'5456',
	'5457',
	'5460',
	'5461',
	'5468',
	'5470',
	'5471',
	'5472',
	'5473',
	'5474',
	'5475',
	'5476',
	'5477',
	'5478',
	'5479',
	'5480',
	'5481',
	'5482',
	'5484',
	'5487',
	'5488',
	'5489',
	'5490',
	'5492',
	'5493',
	'5494',
	'5495',
	'5496',
	'5499',
	'5500',
	'5501',
	'5502',
	'5503',
	'5505',
	'5695',
	'5699',
	'5700',
	'5701',
	'5702',
	'5703',
	'5704',
	'5705',
	'5706',
	'5707',
	'5725',
	'5726',
	'5727',
	'5728',
	'5729',
	'5731',
	'5732',
	'5733',
	'5734',
	'5745',
	'5746',
	'5749',
	'5750',
	'5751',
	'5762',
	'5763',
	'5764',
	'5765',
	'5767',
	'5768',
	'5769',
	'5770',
	'5771',
	'5772',
	'5773',
	'5777',
	'5778',
	'5779',
	'5787',
	'5788',
	'5794',
	'5858',
	'5860',
	'5861',
	'5870',
	'5871',
	'5874',
	'5886',
	'5899',
	'5903',
	'5904',
	'5905',
	'5915',
	'5937',
	'5938',
	'5939',
	'5940',
	'5943',
	'5945',
	'5955',
	'5956',
	'5957',
	'5962',
	'5978',
	'5986',
	'5989',
	'6041',
	'6047',
	'6048',
	'6053',
	'6054',
	'6061',
	'6062',
	'6063',
	'6069',
	'6070',
	'6071',
	'6085',
	'6124',
	'6134',
	'6135',
	'6136',
	'6143',
	'6679',
	'6686',
	'6692',
	'7328',
	'7330',
	'7392',
	'7397',
	'7403',
	'7439',
	'7568',
	'7569',
	'7574',
	'7576',
	'7577',
	'7585',
	'7586',
	'7587',
	'7589',
	'7620',
	'7651',
	'7696',
	'7697',
	'7699',
	'7803',
	'8357',
	'8429',
	'8433',
	'8504',
	'8505',
	'8581',
	'8583',
	'8584',
	'8669',
	'8797',
	'8955',
	'9245',
	'9937',
	'9943',
	'9944',
	'10009',
	'10029',
	'10030',
	'10040',
	'10041',
	'10042',
	'10046',
	'10047',
	'10048',
	'10051',
	'10054',
	'10055',
	'10056',
	'10059',
	'10064',
	'10065',
	'10106',
	'10162',
	'10174',
	'10210',
	'10212',
	'10243',
	'10254',
	'10255',
	'10256',
	'10262',
	'10286',
	'10287',
	'10321',
	'10648',
	'10824',
	'10825',
	'10887',
	'10889',
	'10890',
	'10891',
	'10945',
	'10946',
	'10972',
	'10973',
	'11130',
	'11696',
	'11804',
	'11823',
	'11874',
	'11875',
	'12254',
	'12348',
	'12350',
	'12357',
	'12358',
	'12373',
	'12520',
	'12528',
	'12745',
	'12851',
	'12852',
	'13118',
	'13168',
	'13169',
	'13230',
	'13301',
	'13302',
	'13308',
	'13310',
	'13311',
	'13312',
	'13313',
	'13314',
	'13315',
	'13316',
	'13317',
	'13318',
	'13319',
	'13320',
	'13359',
	'13360',
	'13362',
	'13364',
	'13368',
	'13369',
	'13372',
	'13373',
	'13374',
	'13376',
	'13377',
	'13378',
	'13403',
	'13404',
	'13405',
	'13409',
	'13412',
	'13413',
	'13418',
	'13420',
	'13421',
	'13457',
	'13473',
	'13603',
	'13606',
	'13608',
	'13611',
	'13616',
	'13617',
	'13630',
	'13924',
	'14049',
	'14132',
	'14133',
	'14136',
	'14139',
	'14198',
	'14199',
	'14200',
	'14201',
	'14202',
	'14203',
	'14204',
	'14205',
	'14206',
	'14207',
	'14262',
	'14267',
	'14780',
	'15123',
	'15126',
	'15143',
	'15144',
	'15167',
	'15278',
	'15469',
	'15473',
	'15479',
	'15492',
	'15529',
	'15569',
	'15583',
	'16492',
	'17031',
	'17107',
	'17109',
	'17675',
	'17732',
	'18372',
	'18394',
	'18395',
	'18396',
	'18397',
	'18402',
	'18430',
	'18431',
	'18432',
	'18433',
	'18435',
	'18437',
	'18536',
	'18543',
	'18546',
	'18666',
	'18667',
	'18688',
	'18935',
	'18940',
	'19039',
	'19258',
	'19285',
	'19286',
	'19356',
	'19367',
	'19402',
	'21138',
	'21270',
	'21288',
	'21837',
	'21838',
	'22028',
	'23051',
	'24311',
	'24350',
	'24354',
	'24359',
	'24362',
	'25280',
	'25282',
	'25621',
	'25627',
	'25628',
	'26346',
	'27113',
	'27114',
	'27283',
	'27433',
	'27444',
	'27449',
	'27462',
	'27565',
	'27568',
	'27685',
	'27733',
	'27734',
	'27735',
	'27750',
	'27782',
	'27783',
	'27809',
	'27810',
	'27812',
	'27813',
	'27814',
	'27816',
	'27818',
	'27819',
	'27820',
	'27836',
	'27849',
	'27856',
	'27857',
	'28158',
	'28197',
	'28771',
	'28773',
	'28961',
	'28962',
	'28963',
	'28964',
	'29219',
	'29459',
	'29497',
	'29498',
	'29499',
	'29500',
	'29544',
	'29603',
	'29779',
	'31085',
	'31086',
	'31088',
	'31508',
	'31619',
	'31623',
	'31758',
	'32530',
	'32877',
	'32923',
	'103199',
	'103231',
	'103586',
	'103587',
	'103588',
	'103589',
	'103828',
	'103829',
	'103830',
	'103883',
	'106084',
	'106128',
	'106129',
	'106212',
	'106217',
	'106225',
	'106464',
	'106644',
	'106897',
	'106900',
	'106905',
	'106907',
	'106908',
	'106910',
	'106966',
	'106969',
	'107051',
	'107929',
	'107943',
	'108207',
	'108350',
	'108351',
	'108454',
	'108605',
	'108900',
	'108911',
	'108944',
	'108945',
	'109070',
	'109074',
	'109124',
	'109633',
	'109870',
	'110017',
	'110045',
	'110046',
	'110047',
	'110054',
	'110055',
	'110182',
	'110183',
	'110184',
	'110185',
	'110186',
	'110187',
	'110188',
	'110189',
	'110190',
	'110191',
	'110192',
	'110200',
	'110202',
	'110203',
	'110204',
	'110206',
	'110214',
	'110229',
	'110231',
	'110232',
	'110234',
	'110235',
	'110240',
	'110253',
	'110254',
	'110375',
	'110376',
	'110479',
	'110481',
	'110484',
	'110485',
	'110486',
	'110489',
	'110505',
	'110537',
	'111017',
	'111020',
	'111086',
	'111436',
	'111452',
	'111460',
	'111545',
	'111656',
	'111670',
	'111691',
	'111800',
	'111801',
	'111802',
	'111818',
	'111883',
	'111889',
	'112212',
	'112214',
	'112216',
	'112218',
	'112220',
	'112222',
	'112223',
	'112232',
	'112237',
	'112238',
	'112256',
	'112262',
	'112263',
	'112287',
	'112288',
	'112300',
	'112535',
	'112590',
	'112592',
	'112593',
	'112618',
	'112619',
	'112620',
	'112621',
	'112622',
	'112763',
	'112777',
	'112780',
	'112783',
	'112794',
	'112795',
	'112797',
	'112798',
	'112801',
	'112803',
	'112851',
	'112853',
	'112895',
	'112896',
	'112974',
	'112975',
	'112976',
	'112977',
	'112978',
	'112981',
	'112982',
	'113036',
	'113038',
	'113043',
	'113053',
	'113054',
	'113055',
	'113056',
	'113060',
	'113061',
	'113063',
	'113064',
	'113084',
	'113087',
	'113088',
	'113090',
	'113100',
	'113191',
	'113193',
	'113195',
	'113196',
	'113197',
	'113340',
	'113341',
	'113344',
	'113345',
	'113360',
	'113371',
	'113401',
	'113411',
	'113413',
	'113475',
	'113478',
	'113484',
	'113491',
	'113493',
	'113562',
	'113691',
	'113761',
	'113796',
	'113800',
	'113891',
	'113917',
	'113955',
	'113956',
	'113957',
	'113958',
	'113959',
	'113960',
	'113962',
	'113963',
	'114093',
	'114100',
	'114171',
	'114172',
	'114184',
	'114238',
	'114271',
	'114272',
	'114275',
	'114279',
	'114478',
	'114480',
	'114481',
	'114482',
	'114483',
	'114504',
	'114612',
	'114732',
	'114890',
	'114892',
	'114894',
	'114895',
	'114896',
	'114960',
	'114970',
	'2009-133',
	'2009-199',
	'2009-225',
	'2010-0093C',
	'2010-063',
	'2010-065',
	'2010-072',
	'2010-086',
	'2010-098',
	'2010-108',
	'2010-142',
	'2010-143',
	'2010-145',
	'2010-153',
	'2010-155',
	'2010-168',
	'2010-182',
	'2010-204',
	'2010-208',
	'2010-209',
	'2010-213',
	'2010-218',
	'2010-224',
	'2010-253',
	'2010-272',
	'2010-288',
	'2010-297',
	'2010-313',
	'2010-338',
	'2011-024',
	'2011-028',
	'2011-089',
	'2011-135',
	'2011-136',
	'2011-138',
	'2012-013',
	'2012-078',
	'2012-093',
	'2012-170',
	'2012-205',
	'2012-232',
	'2012-236',
	'2012-243',
	'2012-247',
	'2012-249',
	'2012-251',
	'2012-254',
	'2012-268',
	'2012-285',
	'2012-318',
	'2012-343',
	'2012-347',
	'2012-370',
	'2012-373',
	'2012-377',
	'2012-378',
	'2012-393',
	'2012-408',
	'2012-423',
	'2012-445',
	'2012-448',
	'T2012-272',
	'T2012-273',
	'T2012-341'
	);

	keep id cnccfdid seq_day cvisit rgramamt rfdasrv;
run;

proc sort data=mixed_split;by id;run;
proc freq data=mixed_split;tables cvisit seq_day /missing ;run;

data mixed_split;	
	set mixed_split;
	by id;

	
	if cnccfdid='980' then do; ffqid=63; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2535' then do; ffqid=61.3; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=146; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='3565' then do; ffqid=139; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=116; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4135' then do; ffqid=126; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=15; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4137' then do; ffqid=126; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=15; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4138' then do; ffqid=126; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=15; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4193' then do; ffqid=163; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4662' then do; ffqid=63; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=109; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4663' then do; ffqid=63; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=109; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4666' then do; ffqid=63; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=109; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4815' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4816' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4819' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4823' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.3; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4824' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4829' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=53; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4830' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5072' then do; ffqid=36; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=10; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5424' then do; ffqid=81.1; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5434' then do; ffqid=126; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5448' then do; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5451' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5452' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5468' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5472' then do; ffqid=97; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5474' then do; ffqid=97; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5476' then do; ffqid=80; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5477' then do; ffqid=80; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5495' then do; ffqid=56; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5496' then do; ffqid=56; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5699' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5701' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5745' then do; ffqid=75; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5746' then do; ffqid=75; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5749' then do; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5750' then do; ffqid=154; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5751' then do; ffqid=75; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5762' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5764' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5768' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5769' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5771' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5773' then do; ffqid=95; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5777' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=75; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5778' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5779' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5787' then do; ffqid=162; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5788' then do; ffqid=162; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5794' then do; ffqid=163; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5860' then do; ffqid=93; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5870' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5886' then do; ffqid=73; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5899' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5903' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5904' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5905' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5937' then do; ffqid=98; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5938' then do; ffqid=98; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5943' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=78; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5955' then do; ffqid=131; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5956' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5957' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5962' then do; ffqid=67; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5978' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5986' then do; ffqid=95; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6054' then do; ffqid=85; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6061' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6062' then do; ffqid=93; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6063' then do; ffqid=93; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6069' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6071' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6679' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6686' then do; ffqid=59; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7328' then do; ffqid=42; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7330' then do; ffqid=42; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7397' then do; ffqid=47; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7403' then do; ffqid=43; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7439' then do; ffqid=48; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7568' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7569' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7576' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7577' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7589' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7620' then do; ffqid=54; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7697' then do; ffqid=137.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=139.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8357' then do; ffqid=20; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8429' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8504' then do; ffqid=94; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8505' then do; ffqid=94; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8581' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8583' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8584' then do; ffqid=93; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8669' then do; ffqid=59; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8797' then do; ffqid=93; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='9943' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='9944' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10009' then do; ffqid=163; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10029' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10030' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10040' then do; ffqid=49; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10162' then do; ffqid=110; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10174' then do; ffqid=142; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10212' then do; ffqid=49; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10243' then do; ffqid=49; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10254' then do; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10255' then do; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10256' then do; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10262' then do; ffqid=110; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10824' then do; ffqid=85; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10825' then do; ffqid=85; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10889' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=78; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10890' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10891' then do; ffqid=85; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10945' then do; ffqid=85; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=127; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='11130' then do; ffqid=142; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=38; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='11874' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='11875' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12348' then do; ffqid=49; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12350' then do; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12357' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=139; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12745' then do; ffqid=8; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=126; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13168' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13169' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13230' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13364' then do; ffqid=93; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13421' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13608' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13616' then do; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=95; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13617' then do; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=95; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13630' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14049' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14136' then do; ffqid=97; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14139' then do; ffqid=57; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14206' then do; ffqid=56; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14262' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15143' then do; ffqid=43; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=11; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15144' then do; ffqid=48; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=11; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15479' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15529' then do; ffqid=163; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15569' then do; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15583' then do; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='17107' then do; ffqid=142; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=38; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18372' then do; ffqid=73; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18394' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18395' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18396' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18397' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18402' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18431' then do; ffqid=163; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18432' then do; ffqid=163; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18433' then do; ffqid=97; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18536' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18688' then do; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18935' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18940' then do; ffqid=95; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='19285' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='19286' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='19356' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='19367' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='19402' then do; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='21138' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='21288' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='22028' then do; ffqid=158; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=146; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='23051' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='24354' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='24359' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='24362' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='25627' then do; ffqid=95; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='26346' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27114' then do; ffqid=94; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27283' then do; ffqid=44; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27433' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27444' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27462' then do; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27685' then do; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27733' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27734' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27735' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27750' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27812' then do; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27818' then do; ffqid=67; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27819' then do; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27836' then do; ffqid=59; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27849' then do; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27856' then do; ffqid=110; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27857' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='28158' then do; ffqid=93; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='28771' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='28773' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29219' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29459' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29497' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29498' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29499' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29500' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29544' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29603' then do; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='31085' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='31086' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='31088' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='31508' then do; ffqid=75; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=155; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='31619' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='31623' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='32530' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='32877' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103199' then do; ffqid=15; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103231' then do; ffqid=10; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=133; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103586' then do; ffqid=59; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103587' then do; ffqid=59; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103589' then do; ffqid=39; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103830' then do; ffqid=94; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103883' then do; ffqid=85; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106217' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106644' then do; ffqid=8; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=121; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106905' then do; ffqid=56; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106966' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106969' then do; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='107929' then do; ffqid=91; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=40; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='107943' then do; ffqid=50; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108605' then do; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108900' then do; ffqid=57; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108911' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108944' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='109124' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110231' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110232' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110234' then do; ffqid=80; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110235' then do; ffqid=80; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110240' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110253' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110254' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110375' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110479' then do; ffqid=163; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110489' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110537' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=78; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111017' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111086' then do; ffqid=22; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=60; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111436' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111460' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111545' then do; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=88; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111670' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=51; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111802' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111818' then do; ffqid=93; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111889' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112212' then do; ffqid=92; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112218' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112262' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112263' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112287' then do; ffqid=73; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112288' then do; ffqid=73; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112535' then do; ffqid=85; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112763' then do; ffqid=8; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=121; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112777' then do; ffqid=90; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112783' then do; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=89; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112794' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112795' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112797' then do; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112798' then do; ffqid=47; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=17; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112803' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112851' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112853' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112895' then do; ffqid=95; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112896' then do; ffqid=95; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112976' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112977' then do; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112981' then do; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112982' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113036' then do; ffqid=110; rgramamt=rgramamt*(0.9); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113054' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113055' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113060' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113061' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113064' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113340' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113341' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113344' then do; ffqid=93; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113345' then do; ffqid=93; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113360' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=17; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113371' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113401' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113411' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113413' then do; ffqid=94; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113475' then do; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113484' then do; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113491' then do; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113562' then do; ffqid=49; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113691' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113761' then do; ffqid=59; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113800' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113917' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114100' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114171' then do; ffqid=76.1; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=75; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114184' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114238' then do; ffqid=90; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114481' then do; ffqid=95; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=51; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114504' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=15; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114612' then do; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114732' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114890' then do; ffqid=17; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=116; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114892' then do; ffqid=139; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=117; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114896' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114970' then do; ffqid=126; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=116; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-0093C' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-063' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-065' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-098' then do; ffqid=10; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=133; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-142' then do; ffqid=85; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-145' then do; ffqid=88; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-153' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-168' then do; ffqid=54; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-182' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-204' then do; ffqid=162; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-208' then do; ffqid=85; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-224' then do; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=50; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-253' then do; ffqid=10; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=82; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-288' then do; ffqid=99; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-313' then do; ffqid=87; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2011-024' then do; ffqid=136; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=127; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2011-028' then do; ffqid=91; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2011-136' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-013' then do; ffqid=93; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-078' then do; ffqid=68; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-205' then do; ffqid=8; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=121; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-243' then do; ffqid=93; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-247' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-249' then do; ffqid=54; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-251' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-268' then do; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-318' then do; ffqid=42; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-378' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-393' then do; ffqid=80; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-408' then do; ffqid=85; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=78; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-423' then do; ffqid=163; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-445' then do; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=50; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='T2012-272' then do; ffqid=39; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=136; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='T2012-273' then do; ffqid=39; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=136; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4194' then do; ffqid=163; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=17; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4760' then do; ffqid=63; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=60; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4820' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='4827' then do; ffqid=63; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.3; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5405' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5420' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=14; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5435' then do; ffqid=126; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=137.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5454' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5457' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5461' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5471' then do; ffqid=97; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5473' then do; ffqid=97; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5475' then do; ffqid=80; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5480' then do; ffqid=79; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5492' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=22; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5493' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5494' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5502' then do; ffqid=67; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5700' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5702' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5704' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5705' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5707' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5725' then do; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5727' then do; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5763' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5765' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5767' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5770' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5772' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5858' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5861' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5871' then do; ffqid=93; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5874' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=142; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5915' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5939' then do; ffqid=98; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5940' then do; ffqid=98; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5989' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6041' then do; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6053' then do; ffqid=76.2; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6070' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6085' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6124' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6136' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6692' then do; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=142; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7392' then do; ffqid=44; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7574' then do; ffqid=97; rgramamt=rgramamt*(0.8); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7651' then do; ffqid=50; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=3; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7803' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8433' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=8; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='8955' then do; ffqid=97; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=3; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='9245' then do; ffqid=84; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=137; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=136; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10041' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10042' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10046' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10047' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10048' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10051' then do; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10054' then do; ffqid=49; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10055' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10056' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10059' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10064' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10065' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10106' then do; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10286' then do; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10287' then do; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10321' then do; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10648' then do; ffqid=59; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10887' then do; ffqid=63; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=85; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10946' then do; ffqid=85; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=127; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=126; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10973' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=77; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='11804' then do; ffqid=97; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='11823' then do; ffqid=126; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=15; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12254' then do; ffqid=48; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=51; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12373' then do; ffqid=163; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=41; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12520' then do; ffqid=73; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12528' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12851' then do; ffqid=63; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12852' then do; ffqid=63; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13118' then do; ffqid=85; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13368' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13369' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13373' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13403' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13404' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13405' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13409' then do; ffqid=67; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13412' then do; ffqid=80; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13413' then do; ffqid=80; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13473' then do; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=52; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13603' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13606' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13611' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14132' then do; ffqid=97; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14133' then do; ffqid=97; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14203' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=22; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14204' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14205' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14207' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=22; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14267' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14780' then do; ffqid=97; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=43; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15126' then do; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15278' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15469' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15473' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='17109' then do; ffqid=42; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18430' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18437' then do; ffqid=163; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18543' then do; ffqid=49; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18546' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18666' then do; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=48; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18667' then do; ffqid=78; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='19039' then do; ffqid=50; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=51; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='19258' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=37; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='21270' then do; ffqid=97; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='24311' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='25282' then do; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='25621' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='25628' then do; ffqid=95; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27449' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27782' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27783' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27809' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27810' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27813' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27814' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27816' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27820' then do; ffqid=41; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='28961' then do; ffqid=11; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='28962' then do; ffqid=11; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='28963' then do; ffqid=11; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='28964' then do; ffqid=11; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='29779' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='31758' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103828' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103829' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106084' then do; ffqid=97; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=60; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106128' then do; ffqid=97; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106129' then do; ffqid=97; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106212' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106907' then do; ffqid=57; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106908' then do; ffqid=57; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106910' then do; ffqid=57; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108207' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108945' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=22; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='109070' then do; ffqid=69; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='109074' then do; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='109870' then do; ffqid=98; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110017' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110045' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110054' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110182' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110188' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110200' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110206' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110376' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110484' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=77; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110485' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110505' then do; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=60; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111020' then do; ffqid=92; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111656' then do; ffqid=78; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111691' then do; ffqid=94; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111801' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112214' then do; ffqid=92; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112220' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112222' then do; ffqid=40; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=92; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112237' then do; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112238' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=43; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112256' then do; ffqid=92; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=48; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112590' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112592' then do; ffqid=94; rgramamt=rgramamt*(0.7); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=51; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112593' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112621' then do; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=85; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112974' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112975' then do; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113038' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113043' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113053' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113056' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113063' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113084' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113087' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113191' then do; ffqid=63; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113195' then do; ffqid=63; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113478' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113493' then do; ffqid=110; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113796' then do; ffqid=63; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=75; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113959' then do; ffqid=56; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113960' then do; ffqid=93; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114271' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114272' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114279' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114478' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114480' then do; ffqid=95; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114482' then do; ffqid=95; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=51; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114483' then do; ffqid=95; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=51; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114894' then do; ffqid=68; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=60; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114895' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2009-199' then do; ffqid=41; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2009-225' then do; ffqid=75; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=88; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-072' then do; ffqid=88; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-108' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-143' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-155' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-209' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-213' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-218' then do; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=88; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-272' then do; ffqid=92; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-297' then do; ffqid=93; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-338' then do; ffqid=88; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2011-089' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2011-135' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-093' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-170' then do; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-236' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-254' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=41; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-285' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-343' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-370' then do; ffqid=95; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-373' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='T2012-341' then do; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5404' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5406' then do; ffqid=56; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5423' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5426' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5442' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5443' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5453' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5456' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5460' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5470' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=41; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5478' then do; ffqid=77; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5481' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5484' then do; ffqid=49; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=60; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5490' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5500' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=77; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5501' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=77; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5503' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5695' then do; ffqid=70; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5703' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5706' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5726' then do; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5731' then do; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5732' then do; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5733' then do; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5734' then do; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6047' then do; ffqid=79; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6048' then do; ffqid=79; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6134' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6135' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='6143' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=53; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7585' then do; ffqid=97; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=3; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7586' then do; ffqid=97; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=3; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7587' then do; ffqid=97; rgramamt=rgramamt*(0.6); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=3; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7696' then do; ffqid=137.1; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=139.1; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=17; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=18; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='7699' then do; ffqid=137.1; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=139.1; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=17; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=18; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='9937' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10210' then do; ffqid=110; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=85; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='10972' then do; ffqid=85; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='11696' then do; ffqid=63; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='12358' then do; ffqid=52; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13301' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13302' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13310' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13311' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13312' then do; ffqid=94; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13314' then do; ffqid=94; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13315' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13316' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13317' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13318' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13359' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13360' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13372' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13374' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13376' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13377' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13418' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13420' then do; ffqid=163; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13457' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13924' then do; ffqid=44; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=75; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14201' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14202' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=149; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15167' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='17031' then do; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='17675' then do; ffqid=55; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='17732' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='18435' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='21837' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='21838' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='24350' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='25280' then do; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27565' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27568' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='32923' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=22; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='103588' then do; ffqid=39; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106225' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106464' then do; ffqid=20; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=32; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106900' then do; ffqid=89; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='107051' then do; ffqid=131; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108351' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108454' then do; ffqid=92; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=48; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='109633' then do; ffqid=85; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110046' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110047' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110183' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110184' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110185' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110189' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110190' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110191' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110203' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110204' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110214' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110486' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111452' then do; ffqid=95; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111800' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=41; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='111883' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112232' then do; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112300' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112618' then do; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=85; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112619' then do; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=149; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112620' then do; ffqid=57; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=149; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112622' then do; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=85; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112780' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112801' then do; ffqid=17; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112978' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113088' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113090' then do; ffqid=67; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113100' then do; ffqid=110; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113193' then do; ffqid=63; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113196' then do; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113891' then do; ffqid=89; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113962' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113963' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114093' then do; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114172' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114275' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='114960' then do; ffqid=20; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=32; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2009-133' then do; ffqid=95; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2011-138' then do; ffqid=90; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-232' then do; ffqid=41; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.25); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-377' then do; ffqid=163; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=110; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-448' then do; ffqid=41; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=54; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=85; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2236' then do; ffqid=137.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=139.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=17; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=18; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=119; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5422' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5429' then do; ffqid=23; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=25; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5430' then do; ffqid=126; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=32; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=25; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5431' then do; ffqid=23; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=25; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5432' then do; ffqid=126; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=32; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=25; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5482' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5487' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=22; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5488' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5489' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5499' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=77; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5505' then do; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=17; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=138; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5728' then do; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=93; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5729' then do; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=74; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=94; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13308' then do; ffqid=94; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=76.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13313' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13319' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13320' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61.4; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13362' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='13378' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14198' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=22; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14199' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='14200' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15492' then do; ffqid=23; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=25; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=5; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='16492' then do; ffqid=19; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=24; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=27; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=28; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=29; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='27113' then do; ffqid=56; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=55; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='28197' then do; ffqid=57; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=60; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=59; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=46; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='106897' then do; ffqid=90; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=11; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='108350' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=42; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=148; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110055' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=138; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110186' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110187' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110192' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110202' then do; ffqid=94; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=68; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=47; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110229' then do; ffqid=93; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112216' then do; ffqid=163; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=36; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=48; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='112223' then do; ffqid=49; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=40; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=95; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113197' then do; ffqid=63; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=71; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=97; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=61; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113955' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113957' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2010-086' then do; ffqid=20; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=50; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=53; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=84; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='2012-347' then do; ffqid=23; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=17; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5945' then do; ffqid=93; rgramamt=rgramamt*(0.5); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=67; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=79; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=80; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=81; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=49; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='15123' then do; ffqid=95; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=39; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=22; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='110481' then do; ffqid=3; rgramamt=rgramamt*(0.4); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=20; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=25; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113956' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=137.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='113958' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=57; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=23; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=30; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=31; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=137.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;
	if cnccfdid='5479' then do; ffqid=56; rgramamt=rgramamt*(0.3); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=34; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=60; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=41; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=63; rgramamt=rgramamt*(0.2); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=16.1; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; ffqid=69; rgramamt=rgramamt*(0.1); seq_day=seq_day; cvisit=cvisit; rfdasrv=.; cnccfdid='ko999'; output; end;

run;

proc sort data=mixed_split;by id;run;

data single;
set wlvs.dr_food_longform;

if cvisit="EXT" or cvisit=0 then delete; 

if cnccfdid in ( /*remove the lines of selected mixed dishes from the original food data*/
	'980',
	'2236',
	'2535',
	'3565',
	'4135',
	'4137',
	'4138',
	'4193',
	'4194',
	'4662',
	'4663',
	'4666',
	'4760',
	'4815',
	'4816',
	'4819',
	'4820',
	'4823',
	'4824',
	'4827',
	'4829',
	'4830',
	'5072',
	'5404',
	'5405',
	'5406',
	'5420',
	'5422',
	'5423',
	'5424',
	'5426',
	'5429',
	'5430',
	'5431',
	'5432',
	'5434',
	'5435',
	'5442',
	'5443',
	'5448',
	'5451',
	'5452',
	'5453',
	'5454',
	'5456',
	'5457',
	'5460',
	'5461',
	'5468',
	'5470',
	'5471',
	'5472',
	'5473',
	'5474',
	'5475',
	'5476',
	'5477',
	'5478',
	'5479',
	'5480',
	'5481',
	'5482',
	'5484',
	'5487',
	'5488',
	'5489',
	'5490',
	'5492',
	'5493',
	'5494',
	'5495',
	'5496',
	'5499',
	'5500',
	'5501',
	'5502',
	'5503',
	'5505',
	'5695',
	'5699',
	'5700',
	'5701',
	'5702',
	'5703',
	'5704',
	'5705',
	'5706',
	'5707',
	'5725',
	'5726',
	'5727',
	'5728',
	'5729',
	'5731',
	'5732',
	'5733',
	'5734',
	'5745',
	'5746',
	'5749',
	'5750',
	'5751',
	'5762',
	'5763',
	'5764',
	'5765',
	'5767',
	'5768',
	'5769',
	'5770',
	'5771',
	'5772',
	'5773',
	'5777',
	'5778',
	'5779',
	'5787',
	'5788',
	'5794',
	'5858',
	'5860',
	'5861',
	'5870',
	'5871',
	'5874',
	'5886',
	'5899',
	'5903',
	'5904',
	'5905',
	'5915',
	'5937',
	'5938',
	'5939',
	'5940',
	'5943',
	'5945',
	'5955',
	'5956',
	'5957',
	'5962',
	'5978',
	'5986',
	'5989',
	'6041',
	'6047',
	'6048',
	'6053',
	'6054',
	'6061',
	'6062',
	'6063',
	'6069',
	'6070',
	'6071',
	'6085',
	'6124',
	'6134',
	'6135',
	'6136',
	'6143',
	'6679',
	'6686',
	'6692',
	'7328',
	'7330',
	'7392',
	'7397',
	'7403',
	'7439',
	'7568',
	'7569',
	'7574',
	'7576',
	'7577',
	'7585',
	'7586',
	'7587',
	'7589',
	'7620',
	'7651',
	'7696',
	'7697',
	'7699',
	'7803',
	'8357',
	'8429',
	'8433',
	'8504',
	'8505',
	'8581',
	'8583',
	'8584',
	'8669',
	'8797',
	'8955',
	'9245',
	'9937',
	'9943',
	'9944',
	'10009',
	'10029',
	'10030',
	'10040',
	'10041',
	'10042',
	'10046',
	'10047',
	'10048',
	'10051',
	'10054',
	'10055',
	'10056',
	'10059',
	'10064',
	'10065',
	'10106',
	'10162',
	'10174',
	'10210',
	'10212',
	'10243',
	'10254',
	'10255',
	'10256',
	'10262',
	'10286',
	'10287',
	'10321',
	'10648',
	'10824',
	'10825',
	'10887',
	'10889',
	'10890',
	'10891',
	'10945',
	'10946',
	'10972',
	'10973',
	'11130',
	'11696',
	'11804',
	'11823',
	'11874',
	'11875',
	'12254',
	'12348',
	'12350',
	'12357',
	'12358',
	'12373',
	'12520',
	'12528',
	'12745',
	'12851',
	'12852',
	'13118',
	'13168',
	'13169',
	'13230',
	'13301',
	'13302',
	'13308',
	'13310',
	'13311',
	'13312',
	'13313',
	'13314',
	'13315',
	'13316',
	'13317',
	'13318',
	'13319',
	'13320',
	'13359',
	'13360',
	'13362',
	'13364',
	'13368',
	'13369',
	'13372',
	'13373',
	'13374',
	'13376',
	'13377',
	'13378',
	'13403',
	'13404',
	'13405',
	'13409',
	'13412',
	'13413',
	'13418',
	'13420',
	'13421',
	'13457',
	'13473',
	'13603',
	'13606',
	'13608',
	'13611',
	'13616',
	'13617',
	'13630',
	'13924',
	'14049',
	'14132',
	'14133',
	'14136',
	'14139',
	'14198',
	'14199',
	'14200',
	'14201',
	'14202',
	'14203',
	'14204',
	'14205',
	'14206',
	'14207',
	'14262',
	'14267',
	'14780',
	'15123',
	'15126',
	'15143',
	'15144',
	'15167',
	'15278',
	'15469',
	'15473',
	'15479',
	'15492',
	'15529',
	'15569',
	'15583',
	'16492',
	'17031',
	'17107',
	'17109',
	'17675',
	'17732',
	'18372',
	'18394',
	'18395',
	'18396',
	'18397',
	'18402',
	'18430',
	'18431',
	'18432',
	'18433',
	'18435',
	'18437',
	'18536',
	'18543',
	'18546',
	'18666',
	'18667',
	'18688',
	'18935',
	'18940',
	'19039',
	'19258',
	'19285',
	'19286',
	'19356',
	'19367',
	'19402',
	'21138',
	'21270',
	'21288',
	'21837',
	'21838',
	'22028',
	'23051',
	'24311',
	'24350',
	'24354',
	'24359',
	'24362',
	'25280',
	'25282',
	'25621',
	'25627',
	'25628',
	'26346',
	'27113',
	'27114',
	'27283',
	'27433',
	'27444',
	'27449',
	'27462',
	'27565',
	'27568',
	'27685',
	'27733',
	'27734',
	'27735',
	'27750',
	'27782',
	'27783',
	'27809',
	'27810',
	'27812',
	'27813',
	'27814',
	'27816',
	'27818',
	'27819',
	'27820',
	'27836',
	'27849',
	'27856',
	'27857',
	'28158',
	'28197',
	'28771',
	'28773',
	'28961',
	'28962',
	'28963',
	'28964',
	'29219',
	'29459',
	'29497',
	'29498',
	'29499',
	'29500',
	'29544',
	'29603',
	'29779',
	'31085',
	'31086',
	'31088',
	'31508',
	'31619',
	'31623',
	'31758',
	'32530',
	'32877',
	'32923',
	'103199',
	'103231',
	'103586',
	'103587',
	'103588',
	'103589',
	'103828',
	'103829',
	'103830',
	'103883',
	'106084',
	'106128',
	'106129',
	'106212',
	'106217',
	'106225',
	'106464',
	'106644',
	'106897',
	'106900',
	'106905',
	'106907',
	'106908',
	'106910',
	'106966',
	'106969',
	'107051',
	'107929',
	'107943',
	'108207',
	'108350',
	'108351',
	'108454',
	'108605',
	'108900',
	'108911',
	'108944',
	'108945',
	'109070',
	'109074',
	'109124',
	'109633',
	'109870',
	'110017',
	'110045',
	'110046',
	'110047',
	'110054',
	'110055',
	'110182',
	'110183',
	'110184',
	'110185',
	'110186',
	'110187',
	'110188',
	'110189',
	'110190',
	'110191',
	'110192',
	'110200',
	'110202',
	'110203',
	'110204',
	'110206',
	'110214',
	'110229',
	'110231',
	'110232',
	'110234',
	'110235',
	'110240',
	'110253',
	'110254',
	'110375',
	'110376',
	'110479',
	'110481',
	'110484',
	'110485',
	'110486',
	'110489',
	'110505',
	'110537',
	'111017',
	'111020',
	'111086',
	'111436',
	'111452',
	'111460',
	'111545',
	'111656',
	'111670',
	'111691',
	'111800',
	'111801',
	'111802',
	'111818',
	'111883',
	'111889',
	'112212',
	'112214',
	'112216',
	'112218',
	'112220',
	'112222',
	'112223',
	'112232',
	'112237',
	'112238',
	'112256',
	'112262',
	'112263',
	'112287',
	'112288',
	'112300',
	'112535',
	'112590',
	'112592',
	'112593',
	'112618',
	'112619',
	'112620',
	'112621',
	'112622',
	'112763',
	'112777',
	'112780',
	'112783',
	'112794',
	'112795',
	'112797',
	'112798',
	'112801',
	'112803',
	'112851',
	'112853',
	'112895',
	'112896',
	'112974',
	'112975',
	'112976',
	'112977',
	'112978',
	'112981',
	'112982',
	'113036',
	'113038',
	'113043',
	'113053',
	'113054',
	'113055',
	'113056',
	'113060',
	'113061',
	'113063',
	'113064',
	'113084',
	'113087',
	'113088',
	'113090',
	'113100',
	'113191',
	'113193',
	'113195',
	'113196',
	'113197',
	'113340',
	'113341',
	'113344',
	'113345',
	'113360',
	'113371',
	'113401',
	'113411',
	'113413',
	'113475',
	'113478',
	'113484',
	'113491',
	'113493',
	'113562',
	'113691',
	'113761',
	'113796',
	'113800',
	'113891',
	'113917',
	'113955',
	'113956',
	'113957',
	'113958',
	'113959',
	'113960',
	'113962',
	'113963',
	'114093',
	'114100',
	'114171',
	'114172',
	'114184',
	'114238',
	'114271',
	'114272',
	'114275',
	'114279',
	'114478',
	'114480',
	'114481',
	'114482',
	'114483',
	'114504',
	'114612',
	'114732',
	'114890',
	'114892',
	'114894',
	'114895',
	'114896',
	'114960',
	'114970',
	'2009-133',
	'2009-199',
	'2009-225',
	'2010-0093C',
	'2010-063',
	'2010-065',
	'2010-072',
	'2010-086',
	'2010-098',
	'2010-108',
	'2010-142',
	'2010-143',
	'2010-145',
	'2010-153',
	'2010-155',
	'2010-168',
	'2010-182',
	'2010-204',
	'2010-208',
	'2010-209',
	'2010-213',
	'2010-218',
	'2010-224',
	'2010-253',
	'2010-272',
	'2010-288',
	'2010-297',
	'2010-313',
	'2010-338',
	'2011-024',
	'2011-028',
	'2011-089',
	'2011-135',
	'2011-136',
	'2011-138',
	'2012-013',
	'2012-078',
	'2012-093',
	'2012-170',
	'2012-205',
	'2012-232',
	'2012-236',
	'2012-243',
	'2012-247',
	'2012-249',
	'2012-251',
	'2012-254',
	'2012-268',
	'2012-285',
	'2012-318',
	'2012-343',
	'2012-347',
	'2012-370',
	'2012-373',
	'2012-377',
	'2012-378',
	'2012-393',
	'2012-408',
	'2012-423',
	'2012-445',
	'2012-448',
	'T2012-272',
	'T2012-273',
	'T2012-341'
	) then delete;

	keep id cnccfdid seq_day cvisit rgramamt rfdasrv;
run;

proc sort data=single;by id;run;


/*save dr_food_longform updated the 999 mixed dishes*/
data dr_food_longform;
		set mixed_split single; run; /*concatenate data*/

		proc sort data=dr_food_longform;by cnccfdid;run;



/*read Food conversion database in 2011*/
data foods2011;
		set local.foods2011;
		cnccfdid=put(food_id, 10.); /*PUT(source, format.): Returns a value using a specified format.*/
		proc sort; by cnccfdid; run;


/*Merge conversion database with collected intake data*/
data merge1_ffq;
		merge dr_food_longform (in=cat) foods2011 (in=dog);
		by cnccfdid;
		if cat; /*keep foods reported in 7DDR only*/
		keep id cnccfdid seq_day cvisit ffqid
				rgramamt /*Gram Amount of Food from Food intake data*/ 
				rfdasrv /*FDA Serving Size (Grams) from Foods2011 database */; run;




/* Matching foods in diet records into FFQ categories*/
data merge1_ffq;
	set merge1_ffq;

	if cnccfdid = '2' then ffqid = 76;
	else if cnccfdid = '115' then ffqid = 76;
	else if cnccfdid = '117' then ffqid = 108;
	else if cnccfdid = '118' then ffqid = 108;
	else if cnccfdid = '119' then ffqid = 108;
	else if cnccfdid = '120' then ffqid = 107;
	else if cnccfdid = '121' then ffqid = 107;
	else if cnccfdid = '122' then ffqid = 107;
	else if cnccfdid = '123' then ffqid = 109.1;
	else if cnccfdid = '127' then ffqid = 107;
	else if cnccfdid = '128' then ffqid = 108;
	else if cnccfdid = '130' then ffqid = 108;
	else if cnccfdid = '131' then ffqid = 108;
	else if cnccfdid = '132' then ffqid = 107;
	else if cnccfdid = '133' then ffqid = 108;
	else if cnccfdid = '134' then ffqid = 109.1;
	else if cnccfdid = '135' then ffqid = 108;
	else if cnccfdid = '136' then ffqid = 108;
	else if cnccfdid = '137' then ffqid = 107;
	else if cnccfdid = '138' then ffqid = 109;
	else if cnccfdid = '139' then ffqid = 109;
	else if cnccfdid = '140' then ffqid = 108;
	else if cnccfdid = '141' then ffqid = 108;
	else if cnccfdid = '147' then ffqid = 107;
	else if cnccfdid = '148' then ffqid = 109.1;
	else if cnccfdid = '149' then ffqid = 105;
	else if cnccfdid = '150' then ffqid = 106;
	else if cnccfdid = '151' then ffqid = 105;
	else if cnccfdid = '152' then ffqid = 109;
	else if cnccfdid = '153' then ffqid = 109;
	else if cnccfdid = '156' then ffqid = 109.1;
	else if cnccfdid = '157' then ffqid = 109;
	else if cnccfdid = '159' then ffqid = 109;
	else if cnccfdid = '160' then ffqid = 109;
	else if cnccfdid = '161' then ffqid = 109;
	else if cnccfdid = '162' then ffqid = 109;
	else if cnccfdid = '163' then ffqid = 109;
	else if cnccfdid = '164' then ffqid = 109;
	else if cnccfdid = '166' then ffqid = 109;
	else if cnccfdid = '167' then ffqid = 109;
	else if cnccfdid = '168' then ffqid = 109;
	else if cnccfdid = '169' then ffqid = 109;
	else if cnccfdid = '186' then ffqid = 109;
	else if cnccfdid = '187' then ffqid = 109;
	else if cnccfdid = '188' then ffqid = 109;
	else if cnccfdid = '189' then ffqid = 109;
	else if cnccfdid = '197' then ffqid = 46;
	else if cnccfdid = '221' then ffqid = 109;
	else if cnccfdid = '224' then ffqid = 109;
	else if cnccfdid = '225' then ffqid = 109;
	else if cnccfdid = '231' then ffqid = 102;
	else if cnccfdid = '232' then ffqid = 103;
	else if cnccfdid = '236' then ffqid = 101;
	else if cnccfdid = '240' then ffqid = 101;
	else if cnccfdid = '241' then ffqid = 103;
	else if cnccfdid = '243' then ffqid = 110;
	else if cnccfdid = '244' then ffqid = 110;
	else if cnccfdid = '245' then ffqid = 103;
	else if cnccfdid = '247' then ffqid = 109;
	else if cnccfdid = '248' then ffqid = 109;
	else if cnccfdid = '249' then ffqid = 107;
	else if cnccfdid = '250' then ffqid = 112;
	else if cnccfdid = '251' then ffqid = 111;
	else if cnccfdid = '252' then ffqid = 111;
	else if cnccfdid = '257' then ffqid = 110;
	else if cnccfdid = '258' then ffqid = 110;
	else if cnccfdid = '260' then ffqid = 110;
	else if cnccfdid = '262' then ffqid = 103;
	else if cnccfdid = '263' then ffqid = 101;
	else if cnccfdid = '267' then ffqid = 107;
	else if cnccfdid = '268' then ffqid = 107;
	else if cnccfdid = '269' then ffqid = 107;
	else if cnccfdid = '377' then ffqid = 82;
	else if cnccfdid = '381' then ffqid = 82;
	else if cnccfdid = '385' then ffqid = 82;
	else if cnccfdid = '389' then ffqid = 82;
	else if cnccfdid = '399' then ffqid = 82;
	else if cnccfdid = '400' then ffqid = 82;
	else if cnccfdid = '401' then ffqid = 82;
	else if cnccfdid = '407' then ffqid = 82;
	else if cnccfdid = '417' then ffqid = 82;
	else if cnccfdid = '419' then ffqid = 82;
	else if cnccfdid = '430' then ffqid = 82;
	else if cnccfdid = '431' then ffqid = 82;
	else if cnccfdid = '436' then ffqid = 82;
	else if cnccfdid = '438' then ffqid = 82;
	else if cnccfdid = '454' then ffqid = 82;
	else if cnccfdid = '455' then ffqid = 82;
	else if cnccfdid = '462' then ffqid = 82;
	else if cnccfdid = '465' then ffqid = 82;
	else if cnccfdid = '469' then ffqid = 82;
	else if cnccfdid = '470' then ffqid = 82;
	else if cnccfdid = '471' then ffqid = 82;
	else if cnccfdid = '481' then ffqid = 82;
	else if cnccfdid = '494' then ffqid = 82;
	else if cnccfdid = '495' then ffqid = 82;
	else if cnccfdid = '496' then ffqid = 82;
	else if cnccfdid = '498' then ffqid = 82;
	else if cnccfdid = '500' then ffqid = 82;
	else if cnccfdid = '504' then ffqid = 82;
	else if cnccfdid = '513' then ffqid = 82;
	else if cnccfdid = '514' then ffqid = 82;
	else if cnccfdid = '517' then ffqid = 82;
	else if cnccfdid = '521' then ffqid = 82;
	else if cnccfdid = '581' then ffqid = 156;
	else if cnccfdid = '584' then ffqid = 143;
	else if cnccfdid = '585' then ffqid = 143;
	else if cnccfdid = '586' then ffqid = 143;
	else if cnccfdid = '590' then ffqid = 37;
	else if cnccfdid = '592' then ffqid = 61.1;
	else if cnccfdid = '593' then ffqid = 61.1;
	else if cnccfdid = '595' then ffqid = 61.1;
	else if cnccfdid = '596' then ffqid = 61.1;
	else if cnccfdid = '597' then ffqid = 61.1;
	else if cnccfdid = '598' then ffqid = 61.1;
	else if cnccfdid = '599' then ffqid = 37;
	else if cnccfdid = '695' then ffqid = 88;
	else if cnccfdid = '714' then ffqid = 121;
	else if cnccfdid = '715' then ffqid = 122;
	else if cnccfdid = '716' then ffqid = 121;
	else if cnccfdid = '717' then ffqid = 121;
	else if cnccfdid = '718' then ffqid = 121;
	else if cnccfdid = '719' then ffqid = 122;
	else if cnccfdid = '720' then ffqid = 121;
	else if cnccfdid = '721' then ffqid = 121;
	else if cnccfdid = '722' then ffqid = 121;
	else if cnccfdid = '726' then ffqid = 121;
	else if cnccfdid = '727' then ffqid = 121;
	else if cnccfdid = '730' then ffqid = 121;
	else if cnccfdid = '731' then ffqid = 122;
	else if cnccfdid = '733' then ffqid = 121;
	else if cnccfdid = '734' then ffqid = 88;
	else if cnccfdid = '735' then ffqid = 88;
	else if cnccfdid = '736' then ffqid = 88;
	else if cnccfdid = '737' then ffqid = 90;
	else if cnccfdid = '738' then ffqid = 122;
	else if cnccfdid = '739' then ffqid = 121;
	else if cnccfdid = '740' then ffqid = 121;
	else if cnccfdid = '742' then ffqid = 121;
	else if cnccfdid = '743' then ffqid = 121;
	else if cnccfdid = '744' then ffqid = 121;
	else if cnccfdid = '745' then ffqid = 122;
	else if cnccfdid = '747' then ffqid = 121;
	else if cnccfdid = '748' then ffqid = 121;
	else if cnccfdid = '749' then ffqid = 122;
	else if cnccfdid = '750' then ffqid = 121;
	else if cnccfdid = '751' then ffqid = 121;
	else if cnccfdid = '752' then ffqid = 121;
	else if cnccfdid = '753' then ffqid = 122;
	else if cnccfdid = '754' then ffqid = 121;
	else if cnccfdid = '755' then ffqid = 121;
	else if cnccfdid = '756' then ffqid = 122;
	else if cnccfdid = '757' then ffqid = 121;
	else if cnccfdid = '758' then ffqid = 122;
	else if cnccfdid = '761' then ffqid = 122;
	else if cnccfdid = '763' then ffqid = 121;
	else if cnccfdid = '768' then ffqid = 121;
	else if cnccfdid = '769' then ffqid = 122;
	else if cnccfdid = '771' then ffqid = 121;
	else if cnccfdid = '776' then ffqid = 121;
	else if cnccfdid = '777' then ffqid = 121;
	else if cnccfdid = '778' then ffqid = 121;
	else if cnccfdid = '779' then ffqid = 121;
	else if cnccfdid = '780' then ffqid = 121;
	else if cnccfdid = '840' then ffqid = 88;
	else if cnccfdid = '843' then ffqid = 88;
	else if cnccfdid = '844' then ffqid = 88;
	else if cnccfdid = '845' then ffqid = 88;
	else if cnccfdid = '846' then ffqid = 88;
	else if cnccfdid = '862' then ffqid = 88;
	else if cnccfdid = '871' then ffqid = 6;
	else if cnccfdid = '872' then ffqid = 6;
	else if cnccfdid = '874' then ffqid = 5;
	else if cnccfdid = '875' then ffqid = 5;
	else if cnccfdid = '884' then ffqid = 6;
	else if cnccfdid = '885' then ffqid = 5;
	else if cnccfdid = '886' then ffqid = 5;
	else if cnccfdid = '888' then ffqid = 5;
	else if cnccfdid = '898' then ffqid = 151;
	else if cnccfdid = '905' then ffqid = 153;
	else if cnccfdid = '917' then ffqid = 153;
	else if cnccfdid = '918' then ffqid = 153;
	else if cnccfdid = '924' then ffqid = 151;
	else if cnccfdid = '928' then ffqid = 153;
	else if cnccfdid = '935' then ffqid = 148;
	else if cnccfdid = '937' then ffqid = 153;
	else if cnccfdid = '942' then ffqid = 147;
	else if cnccfdid = '944' then ffqid = 153;
	else if cnccfdid = '945' then ffqid = 148;
	else if cnccfdid = '946' then ffqid = 153;
	else if cnccfdid = '957' then ffqid = 153;
	else if cnccfdid = '960' then ffqid = 153;
	else if cnccfdid = '964' then ffqid = 151;
	else if cnccfdid = '967' then ffqid = 153;
	else if cnccfdid = '975' then ffqid = 63;
	else if cnccfdid = '976' then ffqid = 63;
	else if cnccfdid = '977' then ffqid = 63;
	else if cnccfdid = '979' then ffqid = 63;
	else if cnccfdid = '987' then ffqid = 63;
	else if cnccfdid = '1058' then ffqid = 11;
	else if cnccfdid = '1059' then ffqid = 11;
	else if cnccfdid = '1060' then ffqid = 11;
	else if cnccfdid = '1061' then ffqid = 11;
	else if cnccfdid = '1062' then ffqid = 11;
	else if cnccfdid = '1096' then ffqid = 12;
	else if cnccfdid = '1099' then ffqid = 12;
	else if cnccfdid = '1106' then ffqid = 12;
	else if cnccfdid = '1108' then ffqid = 12;
	else if cnccfdid = '1117' then ffqid = 12;
	else if cnccfdid = '1161' then ffqid = 12;
	else if cnccfdid = '1163' then ffqid = 158;
	else if cnccfdid = '1164' then ffqid = 156;
	else if cnccfdid = '1165' then ffqid = 158;
	else if cnccfdid = '1166' then ffqid = 158;
	else if cnccfdid = '1168' then ffqid = 156;
	else if cnccfdid = '1169' then ffqid = 146;
	else if cnccfdid = '1170' then ffqid = 158;
	else if cnccfdid = '1171' then ffqid = 158;
	else if cnccfdid = '1172' then ffqid = 158;
	else if cnccfdid = '1174' then ffqid = 158;
	else if cnccfdid = '1175' then ffqid = 158;
	else if cnccfdid = '1177' then ffqid = 158;
	else if cnccfdid = '1179' then ffqid = 158;
	else if cnccfdid = '1182' then ffqid = 158;
	else if cnccfdid = '1183' then ffqid = 158;
	else if cnccfdid = '1184' then ffqid = 158;
	else if cnccfdid = '1192' then ffqid = 156;
	else if cnccfdid = '1193' then ffqid = 156;
	else if cnccfdid = '1194' then ffqid = 156;
	else if cnccfdid = '1195' then ffqid = 156;
	else if cnccfdid = '1595' then ffqid = 11;
	else if cnccfdid = '1596' then ffqid = 76;
	else if cnccfdid = '1605' then ffqid = 67;
	else if cnccfdid = '1635' then ffqid = 61.2;
	else if cnccfdid = '1636' then ffqid = 61.2;
	else if cnccfdid = '1637' then ffqid = 76.1;
	else if cnccfdid = '1639' then ffqid = 76.1;
	else if cnccfdid = '1640' then ffqid = 76.1;
	else if cnccfdid = '1641' then ffqid = 76.1;
	else if cnccfdid = '1652' then ffqid = 61.2;
	else if cnccfdid = '1653' then ffqid = 61.2;
	else if cnccfdid = '1654' then ffqid = 61.2;
	else if cnccfdid = '1655' then ffqid = 61.2;
	else if cnccfdid = '1747' then ffqid = 160;
	else if cnccfdid = '1748' then ffqid = 161;
	else if cnccfdid = '1749' then ffqid = 161;
	else if cnccfdid = '1751' then ffqid = 161;
	else if cnccfdid = '1754' then ffqid = 76.1;
	else if cnccfdid = '1756' then ffqid = 162;
	else if cnccfdid = '1757' then ffqid = 162;
	else if cnccfdid = '1759' then ffqid = 117;
	else if cnccfdid = '1761' then ffqid = 160;
	else if cnccfdid = '1762' then ffqid = 161;
	else if cnccfdid = '1777' then ffqid = 142;
	else if cnccfdid = '1778' then ffqid = 61.2;
	else if cnccfdid = '1779' then ffqid = 142;
	else if cnccfdid = '1780' then ffqid = 142;
	else if cnccfdid = '1785' then ffqid = 41;
	else if cnccfdid = '1786' then ffqid = 142;
	else if cnccfdid = '1788' then ffqid = 142;
	else if cnccfdid = '1789' then ffqid = 131;
	else if cnccfdid = '1790' then ffqid = 160;
	else if cnccfdid = '1791' then ffqid = 161;
	else if cnccfdid = '1798' then ffqid = 63;
	else if cnccfdid = '1801' then ffqid = 63;
	else if cnccfdid = '1805' then ffqid = 91;
	else if cnccfdid = '1806' then ffqid = 163;
	else if cnccfdid = '1809' then ffqid = 163;
	else if cnccfdid = '1816' then ffqid = 163;
	else if cnccfdid = '1821' then ffqid = 163;
	else if cnccfdid = '1822' then ffqid = 162;
	else if cnccfdid = '1880' then ffqid = 161;
	else if cnccfdid = '1895' then ffqid = 83;
	else if cnccfdid = '1898' then ffqid = 97;
	else if cnccfdid = '1900' then ffqid = 160;
	else if cnccfdid = '1901' then ffqid = 160;
	else if cnccfdid = '1902' then ffqid = 160;
	else if cnccfdid = '1903' then ffqid = 93;
	else if cnccfdid = '1904' then ffqid = 92;
	else if cnccfdid = '1906' then ffqid = 163;
	else if cnccfdid = '1907' then ffqid = 161;
	else if cnccfdid = '1908' then ffqid = 149;
	else if cnccfdid = '1912' then ffqid = 161;
	else if cnccfdid = '1913' then ffqid = 161;
	else if cnccfdid = '1916' then ffqid = 76;
	else if cnccfdid = '1920' then ffqid = 76;
	else if cnccfdid = '1922' then ffqid = 76;
	else if cnccfdid = '1923' then ffqid = 76;
	else if cnccfdid = '1924' then ffqid = 76;
	else if cnccfdid = '1925' then ffqid = 76;
	else if cnccfdid = '1926' then ffqid = 76;
	else if cnccfdid = '1927' then ffqid = 76;
	else if cnccfdid = '1928' then ffqid = 76;
	else if cnccfdid = '1934' then ffqid = 76;
	else if cnccfdid = '1939' then ffqid = 76;
	else if cnccfdid = '1944' then ffqid = 76;
	else if cnccfdid = '1945' then ffqid = 76;
	else if cnccfdid = '1949' then ffqid = 76;
	else if cnccfdid = '1951' then ffqid = 76;
	else if cnccfdid = '1952' then ffqid = 76;
	else if cnccfdid = '2140' then ffqid = 139;
	else if cnccfdid = '2141' then ffqid = 139;
	else if cnccfdid = '2142' then ffqid = 139;
	else if cnccfdid = '2143' then ffqid = 139;
	else if cnccfdid = '2144' then ffqid = 139;
	else if cnccfdid = '2145' then ffqid = 139;
	else if cnccfdid = '2149' then ffqid = 139;
	else if cnccfdid = '2150' then ffqid = 139;
	else if cnccfdid = '2151' then ffqid = 139;
	else if cnccfdid = '2153' then ffqid = 119;
	else if cnccfdid = '2154' then ffqid = 139;
	else if cnccfdid = '2155' then ffqid = 139;
	else if cnccfdid = '2157' then ffqid = 139;
	else if cnccfdid = '2158' then ffqid = 139;
	else if cnccfdid = '2159' then ffqid = 139;
	else if cnccfdid = '2160' then ffqid = 139;
	else if cnccfdid = '2162' then ffqid = 139;
	else if cnccfdid = '2163' then ffqid = 139;
	else if cnccfdid = '2165' then ffqid = 139;
	else if cnccfdid = '2166' then ffqid = 139;
	else if cnccfdid = '2167' then ffqid = 139;
	else if cnccfdid = '2168' then ffqid = 29;
	else if cnccfdid = '2169' then ffqid = 18;
	else if cnccfdid = '2170' then ffqid = 18;
	else if cnccfdid = '2171' then ffqid = 18;
	else if cnccfdid = '2172' then ffqid = 101;
	else if cnccfdid = '2173' then ffqid = 175;
	else if cnccfdid = '2174' then ffqid = 139;
	else if cnccfdid = '2176' then ffqid = 139;
	else if cnccfdid = '2177' then ffqid = 139;
	else if cnccfdid = '2183' then ffqid = 139;
	else if cnccfdid = '2184' then ffqid = 139;
	else if cnccfdid = '2185' then ffqid = 139;
	else if cnccfdid = '2186' then ffqid = 137.1;
	else if cnccfdid = '2187' then ffqid = 137.1;
	else if cnccfdid = '2188' then ffqid = 137.1;
	else if cnccfdid = '2189' then ffqid = 137.1;
	else if cnccfdid = '2193' then ffqid = 139;
	else if cnccfdid = '2194' then ffqid = 139;
	else if cnccfdid = '2196' then ffqid = 137;
	else if cnccfdid = '2197' then ffqid = 137;
	else if cnccfdid = '2198' then ffqid = 137;
	else if cnccfdid = '2199' then ffqid = 137;
	else if cnccfdid = '2200' then ffqid = 137;
	else if cnccfdid = '2203' then ffqid = 127;
	else if cnccfdid = '2204' then ffqid = 127;
	else if cnccfdid = '2205' then ffqid = 127;
	else if cnccfdid = '2207' then ffqid = 139;
	else if cnccfdid = '2208' then ffqid = 139;
	else if cnccfdid = '2209' then ffqid = 139;
	else if cnccfdid = '2210' then ffqid = 139;
	else if cnccfdid = '2211' then ffqid = 139;
	else if cnccfdid = '2213' then ffqid = 139;
	else if cnccfdid = '2216' then ffqid = 139.1;
	else if cnccfdid = '2217' then ffqid = 139.1;
	else if cnccfdid = '2218' then ffqid = 139.1;
	else if cnccfdid = '2219' then ffqid = 139.1;
	else if cnccfdid = '2220' then ffqid = 139.1;
	else if cnccfdid = '2221' then ffqid = 139.1;
	else if cnccfdid = '2222' then ffqid = 139.1;
	else if cnccfdid = '2227' then ffqid = 139.1;
	else if cnccfdid = '2228' then ffqid = 139.1;
	else if cnccfdid = '2229' then ffqid = 139.1;
	else if cnccfdid = '2230' then ffqid = 139.1;
	else if cnccfdid = '2231' then ffqid = 139.1;
	else if cnccfdid = '2233' then ffqid = 139.1;
	else if cnccfdid = '2234' then ffqid = 175;
	else if cnccfdid = '2235' then ffqid = 175;
	else if cnccfdid = '2237' then ffqid = 138;
	else if cnccfdid = '2267' then ffqid = 154;
	else if cnccfdid = '2273' then ffqid = 154;
	else if cnccfdid = '2278' then ffqid = 154;
	else if cnccfdid = '2279' then ffqid = 69;
	else if cnccfdid = '2280' then ffqid = 69;
	else if cnccfdid = '2283' then ffqid = 69;
	else if cnccfdid = '2284' then ffqid = 69;
	else if cnccfdid = '2285' then ffqid = 69;
	else if cnccfdid = '2286' then ffqid = 75;
	else if cnccfdid = '2287' then ffqid = 75;
	else if cnccfdid = '2288' then ffqid = 75;
	else if cnccfdid = '2289' then ffqid = 75;
	else if cnccfdid = '2290' then ffqid = 75;
	else if cnccfdid = '2291' then ffqid = 75;
	else if cnccfdid = '2292' then ffqid = 75;
	else if cnccfdid = '2293' then ffqid = 75;
	else if cnccfdid = '2294' then ffqid = 75;
	else if cnccfdid = '2295' then ffqid = 75;
	else if cnccfdid = '2297' then ffqid = 75;
	else if cnccfdid = '2298' then ffqid = 75;
	else if cnccfdid = '2304' then ffqid = 75;
	else if cnccfdid = '2307' then ffqid = 75;
	else if cnccfdid = '2336' then ffqid = 75;
	else if cnccfdid = '2342' then ffqid = 154;
	else if cnccfdid = '2345' then ffqid = 75;
	else if cnccfdid = '2347' then ffqid = 75;
	else if cnccfdid = '2348' then ffqid = 75;
	else if cnccfdid = '2349' then ffqid = 75;
	else if cnccfdid = '2350' then ffqid = 75;
	else if cnccfdid = '2351' then ffqid = 75;
	else if cnccfdid = '2354' then ffqid = 75;
	else if cnccfdid = '2357' then ffqid = 75;
	else if cnccfdid = '2359' then ffqid = 75;
	else if cnccfdid = '2361' then ffqid = 75;
	else if cnccfdid = '2363' then ffqid = 75;
	else if cnccfdid = '2364' then ffqid = 75;
	else if cnccfdid = '2366' then ffqid = 75;
	else if cnccfdid = '2370' then ffqid = 75;
	else if cnccfdid = '2371' then ffqid = 75;
	else if cnccfdid = '2373' then ffqid = 75;
	else if cnccfdid = '2376' then ffqid = 75;
	else if cnccfdid = '2378' then ffqid = 75;
	else if cnccfdid = '2381' then ffqid = 75;
	else if cnccfdid = '2382' then ffqid = 74;
	else if cnccfdid = '2496' then ffqid = 143;
	else if cnccfdid = '2497' then ffqid = 148;
	else if cnccfdid = '2509' then ffqid = 160;
	else if cnccfdid = '2510' then ffqid = 160;
	else if cnccfdid = '2511' then ffqid = 160;
	else if cnccfdid = '2512' then ffqid = 126;
	else if cnccfdid = '2513' then ffqid = 126;
	else if cnccfdid = '2515' then ffqid = 160;
	else if cnccfdid = '2516' then ffqid = 160;
	else if cnccfdid = '2517' then ffqid = 148;
	else if cnccfdid = '2518' then ffqid = 160;
	else if cnccfdid = '2524' then ffqid = 148;
	else if cnccfdid = '2525' then ffqid = 148;
	else if cnccfdid = '2527' then ffqid = 74;
	else if cnccfdid = '2528' then ffqid = 74;
	else if cnccfdid = '2530' then ffqid = 36;
	else if cnccfdid = '2531' then ffqid = 36;
	else if cnccfdid = '2532' then ffqid = 36;
	else if cnccfdid = '2538' then ffqid = 160;
	else if cnccfdid = '2539' then ffqid = 160;
	else if cnccfdid = '2540' then ffqid = 160;
	else if cnccfdid = '2541' then ffqid = 143;
	else if cnccfdid = '2542' then ffqid = 143;
	else if cnccfdid = '2543' then ffqid = 143;
	else if cnccfdid = '2545' then ffqid = 143;
	else if cnccfdid = '2546' then ffqid = 36;
	else if cnccfdid = '2547' then ffqid = 36;
	else if cnccfdid = '2552' then ffqid = 160;
	else if cnccfdid = '2749' then ffqid = 161;
	else if cnccfdid = '2751' then ffqid = 61.3;
	else if cnccfdid = '2754' then ffqid = 59;
	else if cnccfdid = '2755' then ffqid = 58;
	else if cnccfdid = '2756' then ffqid = 160;
	else if cnccfdid = '2758' then ffqid = 161;
	else if cnccfdid = '2759' then ffqid = 161;
	else if cnccfdid = '2760' then ffqid = 161;
	else if cnccfdid = '2765' then ffqid = 161;
	else if cnccfdid = '2767' then ffqid = 161;
	else if cnccfdid = '2772' then ffqid = 161;
	else if cnccfdid = '2776' then ffqid = 160;
	else if cnccfdid = '2777' then ffqid = 161;
	else if cnccfdid = '2778' then ffqid = 161;
	else if cnccfdid = '2779' then ffqid = 161;
	else if cnccfdid = '2780' then ffqid = 160;
	else if cnccfdid = '2781' then ffqid = 161;
	else if cnccfdid = '2782' then ffqid = 161;
	else if cnccfdid = '2783' then ffqid = 161;
	else if cnccfdid = '2784' then ffqid = 161;
	else if cnccfdid = '2785' then ffqid = 161;
	else if cnccfdid = '2789' then ffqid = 161;
	else if cnccfdid = '2792' then ffqid = 161;
	else if cnccfdid = '2793' then ffqid = 160;
	else if cnccfdid = '2794' then ffqid = 160;
	else if cnccfdid = '2795' then ffqid = 160;
	else if cnccfdid = '2796' then ffqid = 160;
	else if cnccfdid = '2799' then ffqid = 161;
	else if cnccfdid = '2800' then ffqid = 161;
	else if cnccfdid = '2801' then ffqid = 126;
	else if cnccfdid = '2805' then ffqid = 126;
	else if cnccfdid = '2808' then ffqid = 126;
	else if cnccfdid = '2809' then ffqid = 126;
	else if cnccfdid = '2810' then ffqid = 126;
	else if cnccfdid = '2811' then ffqid = 126;
	else if cnccfdid = '2813' then ffqid = 160;
	else if cnccfdid = '2814' then ffqid = 160;
	else if cnccfdid = '2816' then ffqid = 126;
	else if cnccfdid = '2817' then ffqid = 126;
	else if cnccfdid = '2822' then ffqid = 126;
	else if cnccfdid = '2825' then ffqid = 76;
	else if cnccfdid = '2826' then ffqid = 76;
	else if cnccfdid = '2829' then ffqid = 76;
	else if cnccfdid = '2834' then ffqid = 76;
	else if cnccfdid = '2840' then ffqid = 154;
	else if cnccfdid = '2852' then ffqid = 76;
	else if cnccfdid = '2853' then ffqid = 76;
	else if cnccfdid = '2856' then ffqid = 76;
	else if cnccfdid = '2867' then ffqid = 76;
	else if cnccfdid = '2873' then ffqid = 61.3;
	else if cnccfdid = '2874' then ffqid = 61.3;
	else if cnccfdid = '2875' then ffqid = 61.3;
	else if cnccfdid = '2879' then ffqid = 61.3;
	else if cnccfdid = '2880' then ffqid = 61.3;
	else if cnccfdid = '2881' then ffqid = 39;
	else if cnccfdid = '2883' then ffqid = 39;
	else if cnccfdid = '2884' then ffqid = 39;
	else if cnccfdid = '2885' then ffqid = 39;
	else if cnccfdid = '2886' then ffqid = 39;
	else if cnccfdid = '2887' then ffqid = 39;
	else if cnccfdid = '2889' then ffqid = 39;
	else if cnccfdid = '2890' then ffqid = 39;
	else if cnccfdid = '2891' then ffqid = 39;
	else if cnccfdid = '2892' then ffqid = 39;
	else if cnccfdid = '2893' then ffqid = 38;
	else if cnccfdid = '2894' then ffqid = 38;
	else if cnccfdid = '2895' then ffqid = 38;
	else if cnccfdid = '2898' then ffqid = 38;
	else if cnccfdid = '2899' then ffqid = 38;
	else if cnccfdid = '2900' then ffqid = 39;
	else if cnccfdid = '2901' then ffqid = 39;
	else if cnccfdid = '2902' then ffqid = 39;
	else if cnccfdid = '2903' then ffqid = 41;
	else if cnccfdid = '2904' then ffqid = 39;
	else if cnccfdid = '2905' then ffqid = 41;
	else if cnccfdid = '2908' then ffqid = 39;
	else if cnccfdid = '2909' then ffqid = 41;
	else if cnccfdid = '2910' then ffqid = 39;
	else if cnccfdid = '2912' then ffqid = 39;
	else if cnccfdid = '2913' then ffqid = 39;
	else if cnccfdid = '2914' then ffqid = 39;
	else if cnccfdid = '2916' then ffqid = 39;
	else if cnccfdid = '2917' then ffqid = 39;
	else if cnccfdid = '2918' then ffqid = 39;
	else if cnccfdid = '2920' then ffqid = 39;
	else if cnccfdid = '2921' then ffqid = 39;
	else if cnccfdid = '2923' then ffqid = 39;
	else if cnccfdid = '2925' then ffqid = 40;
	else if cnccfdid = '2926' then ffqid = 40;
	else if cnccfdid = '2927' then ffqid = 40;
	else if cnccfdid = '2932' then ffqid = 39;
	else if cnccfdid = '2933' then ffqid = 39;
	else if cnccfdid = '2934' then ffqid = 39;
	else if cnccfdid = '2938' then ffqid = 39;
	else if cnccfdid = '2940' then ffqid = 46;
	else if cnccfdid = '2941' then ffqid = 47;
	else if cnccfdid = '2944' then ffqid = 47;
	else if cnccfdid = '2945' then ffqid = 46;
	else if cnccfdid = '2946' then ffqid = 50;
	else if cnccfdid = '2947' then ffqid = 50;
	else if cnccfdid = '2948' then ffqid = 44;
	else if cnccfdid = '2949' then ffqid = 44;
	else if cnccfdid = '2950' then ffqid = 42;
	else if cnccfdid = '2951' then ffqid = 42;
	else if cnccfdid = '2952' then ffqid = 42;
	else if cnccfdid = '2953' then ffqid = 42;
	else if cnccfdid = '2954' then ffqid = 45;
	else if cnccfdid = '2955' then ffqid = 45;
	else if cnccfdid = '2956' then ffqid = 45;
	else if cnccfdid = '2957' then ffqid = 44;
	else if cnccfdid = '2958' then ffqid = 44;
	else if cnccfdid = '2959' then ffqid = 44;
	else if cnccfdid = '2960' then ffqid = 44;
	else if cnccfdid = '2961' then ffqid = 44;
	else if cnccfdid = '2962' then ffqid = 44;
	else if cnccfdid = '2963' then ffqid = 46;
	else if cnccfdid = '2964' then ffqid = 47;
	else if cnccfdid = '2965' then ffqid = 47;
	else if cnccfdid = '2969' then ffqid = 47;
	else if cnccfdid = '2971' then ffqid = 43;
	else if cnccfdid = '2972' then ffqid = 43;
	else if cnccfdid = '2973' then ffqid = 43;
	else if cnccfdid = '2974' then ffqid = 43;
	else if cnccfdid = '2975' then ffqid = 58;
	else if cnccfdid = '2976' then ffqid = 58;
	else if cnccfdid = '2977' then ffqid = 53;
	else if cnccfdid = '2978' then ffqid = 53;
	else if cnccfdid = '2980' then ffqid = 44;
	else if cnccfdid = '2981' then ffqid = 44;
	else if cnccfdid = '2982' then ffqid = 44;
	else if cnccfdid = '2983' then ffqid = 53;
	else if cnccfdid = '2984' then ffqid = 44;
	else if cnccfdid = '2991' then ffqid = 48;
	else if cnccfdid = '2994' then ffqid = 61.3;
	else if cnccfdid = '2995' then ffqid = 61.3;
	else if cnccfdid = '2996' then ffqid = 61.3;
	else if cnccfdid = '2997' then ffqid = 61.3;
	else if cnccfdid = '2999' then ffqid = 44;
	else if cnccfdid = '3009' then ffqid = 50;
	else if cnccfdid = '3010' then ffqid = 50;
	else if cnccfdid = '3011' then ffqid = 53;
	else if cnccfdid = '3012' then ffqid = 53;
	else if cnccfdid = '3013' then ffqid = 53;
	else if cnccfdid = '3014' then ffqid = 53;
	else if cnccfdid = '3015' then ffqid = 53;
	else if cnccfdid = '3016' then ffqid = 53;
	else if cnccfdid = '3017' then ffqid = 61.3;
	else if cnccfdid = '3018' then ffqid = 61.3;
	else if cnccfdid = '3019' then ffqid = 39;
	else if cnccfdid = '3022' then ffqid = 56;
	else if cnccfdid = '3023' then ffqid = 56;
	else if cnccfdid = '3024' then ffqid = 57;
	else if cnccfdid = '3025' then ffqid = 56;
	else if cnccfdid = '3027' then ffqid = 50;
	else if cnccfdid = '3028' then ffqid = 53;
	else if cnccfdid = '3029' then ffqid = 53;
	else if cnccfdid = '3030' then ffqid = 53;
	else if cnccfdid = '3031' then ffqid = 53;
	else if cnccfdid = '3032' then ffqid = 61.3;
	else if cnccfdid = '3033' then ffqid = 61.3;
	else if cnccfdid = '3036' then ffqid = 61.4;
	else if cnccfdid = '3037' then ffqid = 61.3;
	else if cnccfdid = '3038' then ffqid = 61.3;
	else if cnccfdid = '3039' then ffqid = 61.3;
	else if cnccfdid = '3040' then ffqid = 61.3;
	else if cnccfdid = '3041' then ffqid = 61.3;
	else if cnccfdid = '3043' then ffqid = 61;
	else if cnccfdid = '3045' then ffqid = 61;
	else if cnccfdid = '3046' then ffqid = 60;
	else if cnccfdid = '3047' then ffqid = 61.3;
	else if cnccfdid = '3048' then ffqid = 61.3;
	else if cnccfdid = '3050' then ffqid = 61.3;
	else if cnccfdid = '3052' then ffqid = 41;
	else if cnccfdid = '3053' then ffqid = 41;
	else if cnccfdid = '3054' then ffqid = 41;
	else if cnccfdid = '3055' then ffqid = 41;
	else if cnccfdid = '3056' then ffqid = 41;
	else if cnccfdid = '3057' then ffqid = 41;
	else if cnccfdid = '3058' then ffqid = 41;
	else if cnccfdid = '3061' then ffqid = 41;
	else if cnccfdid = '3062' then ffqid = 41;
	else if cnccfdid = '3063' then ffqid = 41;
	else if cnccfdid = '3064' then ffqid = 41;
	else if cnccfdid = '3065' then ffqid = 41;
	else if cnccfdid = '3066' then ffqid = 41;
	else if cnccfdid = '3069' then ffqid = 59;
	else if cnccfdid = '3070' then ffqid = 59;
	else if cnccfdid = '3071' then ffqid = 59;
	else if cnccfdid = '3072' then ffqid = 59;
	else if cnccfdid = '3075' then ffqid = 97;
	else if cnccfdid = '3076' then ffqid = 97;
	else if cnccfdid = '3081' then ffqid = 97;
	else if cnccfdid = '3082' then ffqid = 97;
	else if cnccfdid = '3083' then ffqid = 97;
	else if cnccfdid = '3084' then ffqid = 97;
	else if cnccfdid = '3085' then ffqid = 96;
	else if cnccfdid = '3087' then ffqid = 96;
	else if cnccfdid = '3088' then ffqid = 96;
	else if cnccfdid = '3089' then ffqid = 96;
	else if cnccfdid = '3090' then ffqid = 96;
	else if cnccfdid = '3091' then ffqid = 96;
	else if cnccfdid = '3092' then ffqid = 97;
	else if cnccfdid = '3096' then ffqid = 97;
	else if cnccfdid = '3098' then ffqid = 51;
	else if cnccfdid = '3099' then ffqid = 51;
	else if cnccfdid = '3101' then ffqid = 51;
	else if cnccfdid = '3104' then ffqid = 61.3;
	else if cnccfdid = '3107' then ffqid = 61;
	else if cnccfdid = '3108' then ffqid = 61;
	else if cnccfdid = '3110' then ffqid = 60;
	else if cnccfdid = '3111' then ffqid = 61;
	else if cnccfdid = '3112' then ffqid = 55;
	else if cnccfdid = '3113' then ffqid = 54;
	else if cnccfdid = '3114' then ffqid = 54;
	else if cnccfdid = '3118' then ffqid = 54;
	else if cnccfdid = '3119' then ffqid = 45;
	else if cnccfdid = '3120' then ffqid = 39;
	else if cnccfdid = '3122' then ffqid = 39;
	else if cnccfdid = '3123' then ffqid = 45;
	else if cnccfdid = '3126' then ffqid = 45;
	else if cnccfdid = '3127' then ffqid = 45;
	else if cnccfdid = '3128' then ffqid = 45;
	else if cnccfdid = '3136' then ffqid = 52;
	else if cnccfdid = '3137' then ffqid = 52;
	else if cnccfdid = '3142' then ffqid = 52;
	else if cnccfdid = '3143' then ffqid = 52;
	else if cnccfdid = '3144' then ffqid = 52;
	else if cnccfdid = '3146' then ffqid = 52;
	else if cnccfdid = '3147' then ffqid = 52;
	else if cnccfdid = '3150' then ffqid = 50;
	else if cnccfdid = '3151' then ffqid = 50;
	else if cnccfdid = '3155' then ffqid = 50;
	else if cnccfdid = '3157' then ffqid = 50;
	else if cnccfdid = '3159' then ffqid = 34;
	else if cnccfdid = '3160' then ffqid = 34;
	else if cnccfdid = '3161' then ffqid = 34;
	else if cnccfdid = '3169' then ffqid = 36;
	else if cnccfdid = '3172' then ffqid = 61.3;
	else if cnccfdid = '3173' then ffqid = 61.3;
	else if cnccfdid = '3174' then ffqid = 61.3;
	else if cnccfdid = '3175' then ffqid = 61.3;
	else if cnccfdid = '3176' then ffqid = 61.3;
	else if cnccfdid = '3177' then ffqid = 61.3;
	else if cnccfdid = '3181' then ffqid = 61.3;
	else if cnccfdid = '3182' then ffqid = 61.3;
	else if cnccfdid = '3184' then ffqid = 50;
	else if cnccfdid = '3186' then ffqid = 50;
	else if cnccfdid = '3187' then ffqid = 110;
	else if cnccfdid = '3203' then ffqid = 16.1;
	else if cnccfdid = '3204' then ffqid = 16.1;
	else if cnccfdid = '3205' then ffqid = 16.1;
	else if cnccfdid = '3207' then ffqid = 16;
	else if cnccfdid = '3208' then ffqid = 16.1;
	else if cnccfdid = '3214' then ffqid = 16;
	else if cnccfdid = '3215' then ffqid = 16;
	else if cnccfdid = '3216' then ffqid = 16.1;
	else if cnccfdid = '3218' then ffqid = 16.1;
	else if cnccfdid = '3219' then ffqid = 16.1;
	else if cnccfdid = '3224' then ffqid = 16;
	else if cnccfdid = '3226' then ffqid = 16.1;
	else if cnccfdid = '3235' then ffqid = 14;
	else if cnccfdid = '3240' then ffqid = 14;
	else if cnccfdid = '3244' then ffqid = 15;
	else if cnccfdid = '3246' then ffqid = 16.1;
	else if cnccfdid = '3248' then ffqid = 16.1;
	else if cnccfdid = '3249' then ffqid = 16.1;
	else if cnccfdid = '3250' then ffqid = 16;
	else if cnccfdid = '3252' then ffqid = 16.1;
	else if cnccfdid = '3253' then ffqid = 16.1;
	else if cnccfdid = '3254' then ffqid = 16.1;
	else if cnccfdid = '3255' then ffqid = 16.1;
	else if cnccfdid = '3256' then ffqid = 16.1;
	else if cnccfdid = '3264' then ffqid = 16.1;
	else if cnccfdid = '3265' then ffqid = 16.2;
	else if cnccfdid = '3267' then ffqid = 16.1;
	else if cnccfdid = '3269' then ffqid = 15;
	else if cnccfdid = '3271' then ffqid = 16.1;
	else if cnccfdid = '3272' then ffqid = 16.1;
	else if cnccfdid = '3273' then ffqid = 16;
	else if cnccfdid = '3277' then ffqid = 16.1;
	else if cnccfdid = '3279' then ffqid = 14;
	else if cnccfdid = '3281' then ffqid = 16;
	else if cnccfdid = '3284' then ffqid = 16.1;
	else if cnccfdid = '3288' then ffqid = 16.1;
	else if cnccfdid = '3289' then ffqid = 16.1;
	else if cnccfdid = '3292' then ffqid = 16.1;
	else if cnccfdid = '3297' then ffqid = 16;
	else if cnccfdid = '3299' then ffqid = 16.1;
	else if cnccfdid = '3300' then ffqid = 15;
	else if cnccfdid = '3301' then ffqid = 16;
	else if cnccfdid = '3302' then ffqid = 5;
	else if cnccfdid = '3307' then ffqid = 39;
	else if cnccfdid = '3308' then ffqid = 16.1;
	else if cnccfdid = '3309' then ffqid = 22;
	else if cnccfdid = '3310' then ffqid = 39;
	else if cnccfdid = '3316' then ffqid = 118;
	else if cnccfdid = '3323' then ffqid = 116;
	else if cnccfdid = '3324' then ffqid = 116;
	else if cnccfdid = '3325' then ffqid = 116;
	else if cnccfdid = '3326' then ffqid = 116;
	else if cnccfdid = '3328' then ffqid = 118;
	else if cnccfdid = '3331' then ffqid = 117;
	else if cnccfdid = '3336' then ffqid = 116;
	else if cnccfdid = '3337' then ffqid = 116;
	else if cnccfdid = '3340' then ffqid = 118;
	else if cnccfdid = '3341' then ffqid = 116;
	else if cnccfdid = '3344' then ffqid = 118;
	else if cnccfdid = '3346' then ffqid = 118;
	else if cnccfdid = '3348' then ffqid = 118;
	else if cnccfdid = '3349' then ffqid = 116;
	else if cnccfdid = '3354' then ffqid = 118;
	else if cnccfdid = '3356' then ffqid = 118;
	else if cnccfdid = '3357' then ffqid = 118;
	else if cnccfdid = '3360' then ffqid = 118;
	else if cnccfdid = '3363' then ffqid = 118;
	else if cnccfdid = '3364' then ffqid = 118;
	else if cnccfdid = '3366' then ffqid = 118;
	else if cnccfdid = '3372' then ffqid = 117;
	else if cnccfdid = '3374' then ffqid = 118;
	else if cnccfdid = '3392' then ffqid = 116;
	else if cnccfdid = '3394' then ffqid = 118;
	else if cnccfdid = '3396' then ffqid = 118;
	else if cnccfdid = '3398' then ffqid = 119;
	else if cnccfdid = '3399' then ffqid = 118;
	else if cnccfdid = '3400' then ffqid = 118;
	else if cnccfdid = '3402' then ffqid = 118;
	else if cnccfdid = '3403' then ffqid = 118;
	else if cnccfdid = '3404' then ffqid = 118;
	else if cnccfdid = '3410' then ffqid = 118;
	else if cnccfdid = '3411' then ffqid = 118;
	else if cnccfdid = '3412' then ffqid = 118;
	else if cnccfdid = '3414' then ffqid = 118;
	else if cnccfdid = '3416' then ffqid = 119;
	else if cnccfdid = '3418' then ffqid = 119;
	else if cnccfdid = '3419' then ffqid = 119;
	else if cnccfdid = '3420' then ffqid = 118;
	else if cnccfdid = '3423' then ffqid = 119;
	else if cnccfdid = '3439' then ffqid = 118;
	else if cnccfdid = '3444' then ffqid = 119;
	else if cnccfdid = '3445' then ffqid = 119;
	else if cnccfdid = '3448' then ffqid = 119;
	else if cnccfdid = '3449' then ffqid = 119;
	else if cnccfdid = '3451' then ffqid = 119;
	else if cnccfdid = '3459' then ffqid = 119;
	else if cnccfdid = '3467' then ffqid = 119;
	else if cnccfdid = '3472' then ffqid = 119;
	else if cnccfdid = '3482' then ffqid = 119;
	else if cnccfdid = '3486' then ffqid = 119;
	else if cnccfdid = '3488' then ffqid = 119;
	else if cnccfdid = '3490' then ffqid = 119;
	else if cnccfdid = '3491' then ffqid = 119;
	else if cnccfdid = '3497' then ffqid = 119;
	else if cnccfdid = '3498' then ffqid = 119;
	else if cnccfdid = '3499' then ffqid = 119;
	else if cnccfdid = '3506' then ffqid = 119;
	else if cnccfdid = '3512' then ffqid = 116;
	else if cnccfdid = '3513' then ffqid = 116;
	else if cnccfdid = '3516' then ffqid = 117;
	else if cnccfdid = '3517' then ffqid = 116;
	else if cnccfdid = '3519' then ffqid = 116;
	else if cnccfdid = '3521' then ffqid = 117;
	else if cnccfdid = '3522' then ffqid = 116;
	else if cnccfdid = '3523' then ffqid = 118;
	else if cnccfdid = '3524' then ffqid = 118;
	else if cnccfdid = '3525' then ffqid = 118;
	else if cnccfdid = '3526' then ffqid = 118;
	else if cnccfdid = '3529' then ffqid = 118;
	else if cnccfdid = '3530' then ffqid = 118;
	else if cnccfdid = '3531' then ffqid = 116;
	else if cnccfdid = '3532' then ffqid = 116;
	else if cnccfdid = '3534' then ffqid = 116;
	else if cnccfdid = '3535' then ffqid = 116;
	else if cnccfdid = '3536' then ffqid = 116;
	else if cnccfdid = '3537' then ffqid = 116;
	else if cnccfdid = '3538' then ffqid = 116;
	else if cnccfdid = '3539' then ffqid = 116;
	else if cnccfdid = '3540' then ffqid = 116;
	else if cnccfdid = '3541' then ffqid = 118;
	else if cnccfdid = '3542' then ffqid = 118;
	else if cnccfdid = '3543' then ffqid = 116;
	else if cnccfdid = '3544' then ffqid = 116;
	else if cnccfdid = '3545' then ffqid = 116;
	else if cnccfdid = '3546' then ffqid = 118;
	else if cnccfdid = '3547' then ffqid = 118;
	else if cnccfdid = '3548' then ffqid = 118;
	else if cnccfdid = '3549' then ffqid = 118;
	else if cnccfdid = '3550' then ffqid = 118;
	else if cnccfdid = '3554' then ffqid = 118;
	else if cnccfdid = '3555' then ffqid = 118;
	else if cnccfdid = '3556' then ffqid = 118;
	else if cnccfdid = '3558' then ffqid = 119;
	else if cnccfdid = '3562' then ffqid = 119;
	else if cnccfdid = '3564' then ffqid = 119;
	else if cnccfdid = '3566' then ffqid = 119;
	else if cnccfdid = '3568' then ffqid = 119;
	else if cnccfdid = '3569' then ffqid = 119;
	else if cnccfdid = '3570' then ffqid = 119;
	else if cnccfdid = '3571' then ffqid = 119;
	else if cnccfdid = '3572' then ffqid = 119;
	else if cnccfdid = '3574' then ffqid = 118;
	else if cnccfdid = '3575' then ffqid = 119;
	else if cnccfdid = '3577' then ffqid = 139;
	else if cnccfdid = '3580' then ffqid = 61.3;
	else if cnccfdid = '3583' then ffqid = 119;
	else if cnccfdid = '3585' then ffqid = 119;
	else if cnccfdid = '3589' then ffqid = 118;
	else if cnccfdid = '3594' then ffqid = 119;
	else if cnccfdid = '3596' then ffqid = 119;
	else if cnccfdid = '3597' then ffqid = 118;
	else if cnccfdid = '3598' then ffqid = 116;
	else if cnccfdid = '3602' then ffqid = 119;
	else if cnccfdid = '3603' then ffqid = 121;
	else if cnccfdid = '3604' then ffqid = 121;
	else if cnccfdid = '3605' then ffqid = 121;
	else if cnccfdid = '3607' then ffqid = 121;
	else if cnccfdid = '3609' then ffqid = 121;
	else if cnccfdid = '3610' then ffqid = 121;
	else if cnccfdid = '3611' then ffqid = 160;
	else if cnccfdid = '3612' then ffqid = 126.1;
	else if cnccfdid = '3614' then ffqid = 119;
	else if cnccfdid = '3616' then ffqid = 119;
	else if cnccfdid = '3617' then ffqid = 119;
	else if cnccfdid = '3618' then ffqid = 119;
	else if cnccfdid = '3619' then ffqid = 119;
	else if cnccfdid = '3621' then ffqid = 119;
	else if cnccfdid = '3622' then ffqid = 119;
	else if cnccfdid = '3625' then ffqid = 119;
	else if cnccfdid = '3627' then ffqid = 119;
	else if cnccfdid = '3631' then ffqid = 119;
	else if cnccfdid = '3635' then ffqid = 119;
	else if cnccfdid = '3636' then ffqid = 119;
	else if cnccfdid = '3637' then ffqid = 119;
	else if cnccfdid = '3639' then ffqid = 119;
	else if cnccfdid = '3643' then ffqid = 17;
	else if cnccfdid = '3644' then ffqid = 119;
	else if cnccfdid = '3645' then ffqid = 119;
	else if cnccfdid = '3662' then ffqid = 5;
	else if cnccfdid = '3663' then ffqid = 5;
	else if cnccfdid = '3664' then ffqid = 5;
	else if cnccfdid = '3668' then ffqid = 6;
	else if cnccfdid = '3671' then ffqid = 5;
	else if cnccfdid = '3673' then ffqid = 160;
	else if cnccfdid = '3677' then ffqid = 5;
	else if cnccfdid = '3678' then ffqid = 5;
	else if cnccfdid = '3679' then ffqid = 5;
	else if cnccfdid = '3688' then ffqid = 5;
	else if cnccfdid = '3968' then ffqid = 126.1;
	else if cnccfdid = '3969' then ffqid = 125;
	else if cnccfdid = '3970' then ffqid = 125;
	else if cnccfdid = '3971' then ffqid = 8;
	else if cnccfdid = '3973' then ffqid = 125;
	else if cnccfdid = '3974' then ffqid = 125;
	else if cnccfdid = '3975' then ffqid = 124;
	else if cnccfdid = '3977' then ffqid = 125;
	else if cnccfdid = '3979' then ffqid = 125;
	else if cnccfdid = '3984' then ffqid = 125;
	else if cnccfdid = '3987' then ffqid = 131;
	else if cnccfdid = '3988' then ffqid = 125;
	else if cnccfdid = '3989' then ffqid = 125;
	else if cnccfdid = '3991' then ffqid = 125;
	else if cnccfdid = '3993' then ffqid = 125;
	else if cnccfdid = '3996' then ffqid = 125;
	else if cnccfdid = '3997' then ffqid = 125;
	else if cnccfdid = '3999' then ffqid = 125;
	else if cnccfdid = '4000' then ffqid = 125;
	else if cnccfdid = '4001' then ffqid = 125;
	else if cnccfdid = '4004' then ffqid = 125;
	else if cnccfdid = '4005' then ffqid = 125;
	else if cnccfdid = '4007' then ffqid = 125;
	else if cnccfdid = '4020' then ffqid = 125;
	else if cnccfdid = '4024' then ffqid = 125;
	else if cnccfdid = '4025' then ffqid = 125;
	else if cnccfdid = '4027' then ffqid = 125;
	else if cnccfdid = '4030' then ffqid = 124;
	else if cnccfdid = '4033' then ffqid = 124;
	else if cnccfdid = '4041' then ffqid = 131;
	else if cnccfdid = '4043' then ffqid = 160;
	else if cnccfdid = '4044' then ffqid = 160;
	else if cnccfdid = '4045' then ffqid = 125;
	else if cnccfdid = '4046' then ffqid = 125;
	else if cnccfdid = '4047' then ffqid = 125;
	else if cnccfdid = '4048' then ffqid = 160;
	else if cnccfdid = '4049' then ffqid = 160;
	else if cnccfdid = '4050' then ffqid = 160;
	else if cnccfdid = '4056' then ffqid = 125;
	else if cnccfdid = '4061' then ffqid = 124;
	else if cnccfdid = '4075' then ffqid = 126.1;
	else if cnccfdid = '4083' then ffqid = 131;
	else if cnccfdid = '4084' then ffqid = 131;
	else if cnccfdid = '4091' then ffqid = 119;
	else if cnccfdid = '4092' then ffqid = 116;
	else if cnccfdid = '4093' then ffqid = 175;
	else if cnccfdid = '4094' then ffqid = 175;
	else if cnccfdid = '4096' then ffqid = 175;
	else if cnccfdid = '4098' then ffqid = 116;
	else if cnccfdid = '4099' then ffqid = 15;
	else if cnccfdid = '4101' then ffqid = 15;
	else if cnccfdid = '4102' then ffqid = 15;
	else if cnccfdid = '4103' then ffqid = 116;
	else if cnccfdid = '4108' then ffqid = 175;
	else if cnccfdid = '4110' then ffqid = 175;
	else if cnccfdid = '4111' then ffqid = 175;
	else if cnccfdid = '4112' then ffqid = 119;
	else if cnccfdid = '4115' then ffqid = 175;
	else if cnccfdid = '4116' then ffqid = 119;
	else if cnccfdid = '4120' then ffqid = 119;
	else if cnccfdid = '4121' then ffqid = 124;
	else if cnccfdid = '4122' then ffqid = 126;
	else if cnccfdid = '4123' then ffqid = 126;
	else if cnccfdid = '4124' then ffqid = 126;
	else if cnccfdid = '4128' then ffqid = 126;
	else if cnccfdid = '4130' then ffqid = 126;
	else if cnccfdid = '4131' then ffqid = 126;
	else if cnccfdid = '4133' then ffqid = 126;
	else if cnccfdid = '4139' then ffqid = 126;
	else if cnccfdid = '4140' then ffqid = 126;
	else if cnccfdid = '4148' then ffqid = 131;
	else if cnccfdid = '4149' then ffqid = 126;
	else if cnccfdid = '4150' then ffqid = 126;
	else if cnccfdid = '4151' then ffqid = 131;
	else if cnccfdid = '4163' then ffqid = 126.1;
	else if cnccfdid = '4166' then ffqid = 126.1;
	else if cnccfdid = '4169' then ffqid = 126.1;
	else if cnccfdid = '4170' then ffqid = 126.1;
	else if cnccfdid = '4171' then ffqid = 126.1;
	else if cnccfdid = '4175' then ffqid = 126.1;
	else if cnccfdid = '4178' then ffqid = 126.1;
	else if cnccfdid = '4179' then ffqid = 126.1;
	else if cnccfdid = '4180' then ffqid = 125;
	else if cnccfdid = '4181' then ffqid = 125;
	else if cnccfdid = '4187' then ffqid = 8;
	else if cnccfdid = '4188' then ffqid = 125;
	else if cnccfdid = '4189' then ffqid = 125;
	else if cnccfdid = '4192' then ffqid = 125;
	else if cnccfdid = '4200' then ffqid = 163;
	else if cnccfdid = '4201' then ffqid = 163;
	else if cnccfdid = '4202' then ffqid = 163;
	else if cnccfdid = '4206' then ffqid = 131;
	else if cnccfdid = '4207' then ffqid = 125;
	else if cnccfdid = '4208' then ffqid = 131;
	else if cnccfdid = '4210' then ffqid = 131;
	else if cnccfdid = '4218' then ffqid = 126;
	else if cnccfdid = '4219' then ffqid = 126;
	else if cnccfdid = '4222' then ffqid = 175;
	else if cnccfdid = '4226' then ffqid = 131;
	else if cnccfdid = '4227' then ffqid = 131;
	else if cnccfdid = '4228' then ffqid = 131;
	else if cnccfdid = '4229' then ffqid = 131;
	else if cnccfdid = '4230' then ffqid = 131;
	else if cnccfdid = '4262' then ffqid = 158;
	else if cnccfdid = '4268' then ffqid = 131;
	else if cnccfdid = '4273' then ffqid = 161;
	else if cnccfdid = '4274' then ffqid = 161;
	else if cnccfdid = '4278' then ffqid = 145;
	else if cnccfdid = '4284' then ffqid = 145;
	else if cnccfdid = '4286' then ffqid = 145;
	else if cnccfdid = '4287' then ffqid = 145;
	else if cnccfdid = '4288' then ffqid = 145;
	else if cnccfdid = '4290' then ffqid = 145;
	else if cnccfdid = '4291' then ffqid = 145;
	else if cnccfdid = '4293' then ffqid = 145;
	else if cnccfdid = '4296' then ffqid = 126;
	else if cnccfdid = '4297' then ffqid = 126;
	else if cnccfdid = '4299' then ffqid = 126;
	else if cnccfdid = '4300' then ffqid = 126;
	else if cnccfdid = '4301' then ffqid = 126;
	else if cnccfdid = '4307' then ffqid = 160;
	else if cnccfdid = '4309' then ffqid = 160;
	else if cnccfdid = '4310' then ffqid = 126;
	else if cnccfdid = '4311' then ffqid = 126;
	else if cnccfdid = '4312' then ffqid = 126;
	else if cnccfdid = '4313' then ffqid = 126;
	else if cnccfdid = '4314' then ffqid = 126;
	else if cnccfdid = '4315' then ffqid = 126;
	else if cnccfdid = '4322' then ffqid = 126;
	else if cnccfdid = '4324' then ffqid = 126;
	else if cnccfdid = '4338' then ffqid = 3;
	else if cnccfdid = '4339' then ffqid = 2;
	else if cnccfdid = '4340' then ffqid = 2;
	else if cnccfdid = '4341' then ffqid = 1;
	else if cnccfdid = '4343' then ffqid = 3;
	else if cnccfdid = '4346' then ffqid = 1;
	else if cnccfdid = '4347' then ffqid = 3;
	else if cnccfdid = '4350' then ffqid = 3;
	else if cnccfdid = '4351' then ffqid = 2;
	else if cnccfdid = '4352' then ffqid = 1;
	else if cnccfdid = '4353' then ffqid = 3;
	else if cnccfdid = '4356' then ffqid = 1;
	else if cnccfdid = '4358' then ffqid = 1;
	else if cnccfdid = '4361' then ffqid = 116;
	else if cnccfdid = '4363' then ffqid = 116;
	else if cnccfdid = '4364' then ffqid = 116;
	else if cnccfdid = '4367' then ffqid = 126;
	else if cnccfdid = '4369' then ffqid = 3;
	else if cnccfdid = '4370' then ffqid = 3;
	else if cnccfdid = '4371' then ffqid = 3;
	else if cnccfdid = '4373' then ffqid = 2;
	else if cnccfdid = '4374' then ffqid = 3;
	else if cnccfdid = '4379' then ffqid = 124;
	else if cnccfdid = '4381' then ffqid = 124;
	else if cnccfdid = '4382' then ffqid = 131;
	else if cnccfdid = '4391' then ffqid = 124;
	else if cnccfdid = '4399' then ffqid = 124;
	else if cnccfdid = '4412' then ffqid = 124;
	else if cnccfdid = '4414' then ffqid = 124;
	else if cnccfdid = '4435' then ffqid = 124;
	else if cnccfdid = '4440' then ffqid = 124;
	else if cnccfdid = '4441' then ffqid = 124;
	else if cnccfdid = '4442' then ffqid = 124;
	else if cnccfdid = '4443' then ffqid = 124;
	else if cnccfdid = '4447' then ffqid = 125;
	else if cnccfdid = '4448' then ffqid = 124;
	else if cnccfdid = '4450' then ffqid = 124;
	else if cnccfdid = '4455' then ffqid = 124;
	else if cnccfdid = '4457' then ffqid = 124;
	else if cnccfdid = '4458' then ffqid = 124;
	else if cnccfdid = '4460' then ffqid = 124;
	else if cnccfdid = '4469' then ffqid = 124;
	else if cnccfdid = '4471' then ffqid = 124;
	else if cnccfdid = '4472' then ffqid = 124;
	else if cnccfdid = '4473' then ffqid = 124;
	else if cnccfdid = '4474' then ffqid = 124;
	else if cnccfdid = '4476' then ffqid = 124;
	else if cnccfdid = '4477' then ffqid = 124;
	else if cnccfdid = '4478' then ffqid = 124;
	else if cnccfdid = '4480' then ffqid = 124;
	else if cnccfdid = '4481' then ffqid = 124;
	else if cnccfdid = '4482' then ffqid = 124;
	else if cnccfdid = '4488' then ffqid = 124;
	else if cnccfdid = '4490' then ffqid = 124;
	else if cnccfdid = '4491' then ffqid = 124;
	else if cnccfdid = '4493' then ffqid = 124;
	else if cnccfdid = '4494' then ffqid = 124;
	else if cnccfdid = '4495' then ffqid = 124;
	else if cnccfdid = '4497' then ffqid = 124;
	else if cnccfdid = '4499' then ffqid = 124;
	else if cnccfdid = '4501' then ffqid = 131;
	else if cnccfdid = '4507' then ffqid = 124;
	else if cnccfdid = '4508' then ffqid = 124;
	else if cnccfdid = '4510' then ffqid = 124;
	else if cnccfdid = '4511' then ffqid = 124;
	else if cnccfdid = '4513' then ffqid = 124;
	else if cnccfdid = '4517' then ffqid = 124;
	else if cnccfdid = '4521' then ffqid = 124;
	else if cnccfdid = '4523' then ffqid = 124;
	else if cnccfdid = '4525' then ffqid = 124;
	else if cnccfdid = '4526' then ffqid = 124;
	else if cnccfdid = '4528' then ffqid = 124;
	else if cnccfdid = '4530' then ffqid = 124;
	else if cnccfdid = '4533' then ffqid = 124;
	else if cnccfdid = '4535' then ffqid = 124;
	else if cnccfdid = '4536' then ffqid = 90;
	else if cnccfdid = '4537' then ffqid = 124;
	else if cnccfdid = '4538' then ffqid = 90;
	else if cnccfdid = '4539' then ffqid = 124;
	else if cnccfdid = '4544' then ffqid = 124;
	else if cnccfdid = '4546' then ffqid = 124;
	else if cnccfdid = '4550' then ffqid = 124;
	else if cnccfdid = '4554' then ffqid = 124;
	else if cnccfdid = '4556' then ffqid = 124;
	else if cnccfdid = '4557' then ffqid = 124;
	else if cnccfdid = '4559' then ffqid = 124;
	else if cnccfdid = '4563' then ffqid = 124;
	else if cnccfdid = '4564' then ffqid = 124;
	else if cnccfdid = '4566' then ffqid = 124;
	else if cnccfdid = '4567' then ffqid = 124;
	else if cnccfdid = '4568' then ffqid = 124;
	else if cnccfdid = '4570' then ffqid = 124;
	else if cnccfdid = '4574' then ffqid = 124;
	else if cnccfdid = '4576' then ffqid = 124;
	else if cnccfdid = '4581' then ffqid = 124;
	else if cnccfdid = '4583' then ffqid = 124;
	else if cnccfdid = '4584' then ffqid = 124;
	else if cnccfdid = '4586' then ffqid = 124;
	else if cnccfdid = '4588' then ffqid = 124;
	else if cnccfdid = '4589' then ffqid = 124;
	else if cnccfdid = '4590' then ffqid = 124;
	else if cnccfdid = '4591' then ffqid = 124;
	else if cnccfdid = '4592' then ffqid = 124;
	else if cnccfdid = '4593' then ffqid = 124;
	else if cnccfdid = '4595' then ffqid = 124;
	else if cnccfdid = '4597' then ffqid = 124;
	else if cnccfdid = '4600' then ffqid = 1;
	else if cnccfdid = '4601' then ffqid = 1;
	else if cnccfdid = '4607' then ffqid = 3;
	else if cnccfdid = '4619' then ffqid = 1;
	else if cnccfdid = '4636' then ffqid = 104;
	else if cnccfdid = '4638' then ffqid = 104;
	else if cnccfdid = '4640' then ffqid = 104;
	else if cnccfdid = '4643' then ffqid = 104;
	else if cnccfdid = '4648' then ffqid = 104;
	else if cnccfdid = '4650' then ffqid = 101;
	else if cnccfdid = '4661' then ffqid = 104;
	else if cnccfdid = '4669' then ffqid = 104;
	else if cnccfdid = '4677' then ffqid = 175;
	else if cnccfdid = '4704' then ffqid = 4;
	else if cnccfdid = '4715' then ffqid = 124;
	else if cnccfdid = '4716' then ffqid = 124;
	else if cnccfdid = '4717' then ffqid = 142;
	else if cnccfdid = '4718' then ffqid = 142;
	else if cnccfdid = '4720' then ffqid = 142;
	else if cnccfdid = '4742' then ffqid = 88;
	else if cnccfdid = '4755' then ffqid = 124;
	else if cnccfdid = '4756' then ffqid = 119;
	else if cnccfdid = '4758' then ffqid = 63;
	else if cnccfdid = '4759' then ffqid = 63;
	else if cnccfdid = '4761' then ffqid = 63;
	else if cnccfdid = '4762' then ffqid = 63;
	else if cnccfdid = '4765' then ffqid = 63;
	else if cnccfdid = '4766' then ffqid = 63;
	else if cnccfdid = '4771' then ffqid = 63;
	else if cnccfdid = '4772' then ffqid = 63;
	else if cnccfdid = '4775' then ffqid = 125;
	else if cnccfdid = '4776' then ffqid = 125;
	else if cnccfdid = '4777' then ffqid = 125;
	else if cnccfdid = '4778' then ffqid = 125;
	else if cnccfdid = '4780' then ffqid = 125;
	else if cnccfdid = '4781' then ffqid = 125;
	else if cnccfdid = '4783' then ffqid = 9;
	else if cnccfdid = '4785' then ffqid = 9;
	else if cnccfdid = '4786' then ffqid = 9;
	else if cnccfdid = '4787' then ffqid = 10;
	else if cnccfdid = '4788' then ffqid = 10;
	else if cnccfdid = '4789' then ffqid = 10;
	else if cnccfdid = '4790' then ffqid = 10;
	else if cnccfdid = '4791' then ffqid = 10;
	else if cnccfdid = '4792' then ffqid = 10;
	else if cnccfdid = '4793' then ffqid = 10;
	else if cnccfdid = '4794' then ffqid = 10;
	else if cnccfdid = '4796' then ffqid = 10;
	else if cnccfdid = '4797' then ffqid = 10;
	else if cnccfdid = '4798' then ffqid = 10;
	else if cnccfdid = '4803' then ffqid = 10;
	else if cnccfdid = '4804' then ffqid = 10;
	else if cnccfdid = '4805' then ffqid = 10;
	else if cnccfdid = '4806' then ffqid = 10;
	else if cnccfdid = '4807' then ffqid = 7;
	else if cnccfdid = '4808' then ffqid = 7;
	else if cnccfdid = '4809' then ffqid = 7;
	else if cnccfdid = '4814' then ffqid = 63;
	else if cnccfdid = '4833' then ffqid = 124;
	else if cnccfdid = '4834' then ffqid = 124;
	else if cnccfdid = '4837' then ffqid = 74;
	else if cnccfdid = '4848' then ffqid = 63;
	else if cnccfdid = '4855' then ffqid = 63;
	else if cnccfdid = '4857' then ffqid = 63;
	else if cnccfdid = '4864' then ffqid = 16.2;
	else if cnccfdid = '4870' then ffqid = 14;
	else if cnccfdid = '4871' then ffqid = 14;
	else if cnccfdid = '4872' then ffqid = 14;
	else if cnccfdid = '4876' then ffqid = 15;
	else if cnccfdid = '4878' then ffqid = 15;
	else if cnccfdid = '4880' then ffqid = 15;
	else if cnccfdid = '4881' then ffqid = 16.1;
	else if cnccfdid = '4882' then ffqid = 16.1;
	else if cnccfdid = '4883' then ffqid = 16;
	else if cnccfdid = '4885' then ffqid = 16.1;
	else if cnccfdid = '4886' then ffqid = 16.1;
	else if cnccfdid = '4887' then ffqid = 16.3;
	else if cnccfdid = '4889' then ffqid = 16.2;
	else if cnccfdid = '4892' then ffqid = 16.1;
	else if cnccfdid = '4893' then ffqid = 16.1;
	else if cnccfdid = '4898' then ffqid = 16.1;
	else if cnccfdid = '4899' then ffqid = 16.1;
	else if cnccfdid = '4900' then ffqid = 16;
	else if cnccfdid = '4913' then ffqid = 154;
	else if cnccfdid = '4916' then ffqid = 132;
	else if cnccfdid = '4918' then ffqid = 124;
	else if cnccfdid = '4922' then ffqid = 23;
	else if cnccfdid = '4923' then ffqid = 23;
	else if cnccfdid = '4925' then ffqid = 18.1;
	else if cnccfdid = '4926' then ffqid = 18.1;
	else if cnccfdid = '4928' then ffqid = 18.1;
	else if cnccfdid = '4933' then ffqid = 18.1;
	else if cnccfdid = '4934' then ffqid = 18.1;
	else if cnccfdid = '4936' then ffqid = 18.1;
	else if cnccfdid = '4938' then ffqid = 18.1;
	else if cnccfdid = '4939' then ffqid = 18.1;
	else if cnccfdid = '4940' then ffqid = 18.1;
	else if cnccfdid = '4943' then ffqid = 33.1;
	else if cnccfdid = '4945' then ffqid = 18.1;
	else if cnccfdid = '4947' then ffqid = 18.1;
	else if cnccfdid = '4949' then ffqid = 18.1;
	else if cnccfdid = '4951' then ffqid = 18.1;
	else if cnccfdid = '4953' then ffqid = 18.1;
	else if cnccfdid = '4954' then ffqid = 33;
	else if cnccfdid = '4955' then ffqid = 33;
	else if cnccfdid = '4956' then ffqid = 33;
	else if cnccfdid = '4957' then ffqid = 33;
	else if cnccfdid = '4958' then ffqid = 33;
	else if cnccfdid = '4960' then ffqid = 33;
	else if cnccfdid = '4961' then ffqid = 33;
	else if cnccfdid = '4963' then ffqid = 33;
	else if cnccfdid = '4966' then ffqid = 33;
	else if cnccfdid = '4968' then ffqid = 33;
	else if cnccfdid = '4969' then ffqid = 33;
	else if cnccfdid = '4971' then ffqid = 22;
	else if cnccfdid = '4972' then ffqid = 22;
	else if cnccfdid = '4973' then ffqid = 22;
	else if cnccfdid = '4974' then ffqid = 20;
	else if cnccfdid = '4987' then ffqid = 18.1;
	else if cnccfdid = '4988' then ffqid = 18.1;
	else if cnccfdid = '5006' then ffqid = 33.1;
	else if cnccfdid = '5014' then ffqid = 33.1;
	else if cnccfdid = '5017' then ffqid = 31;
	else if cnccfdid = '5018' then ffqid = 31;
	else if cnccfdid = '5019' then ffqid = 31;
	else if cnccfdid = '5021' then ffqid = 31;
	else if cnccfdid = '5025' then ffqid = 31;
	else if cnccfdid = '5026' then ffqid = 31;
	else if cnccfdid = '5027' then ffqid = 31;
	else if cnccfdid = '5028' then ffqid = 31;
	else if cnccfdid = '5029' then ffqid = 33.1;
	else if cnccfdid = '5033' then ffqid = 126;
	else if cnccfdid = '5034' then ffqid = 21;
	else if cnccfdid = '5035' then ffqid = 21;
	else if cnccfdid = '5037' then ffqid = 18.1;
	else if cnccfdid = '5039' then ffqid = 21;
	else if cnccfdid = '5040' then ffqid = 33.1;
	else if cnccfdid = '5044' then ffqid = 18.1;
	else if cnccfdid = '5045' then ffqid = 18.1;
	else if cnccfdid = '5048' then ffqid = 33.1;
	else if cnccfdid = '5050' then ffqid = 33.1;
	else if cnccfdid = '5068' then ffqid = 33.1;
	else if cnccfdid = '5069' then ffqid = 18.1;
	else if cnccfdid = '5073' then ffqid = 33.1;
	else if cnccfdid = '5074' then ffqid = 33.1;
	else if cnccfdid = '5075' then ffqid = 33.1;
	else if cnccfdid = '5077' then ffqid = 33.1;
	else if cnccfdid = '5078' then ffqid = 33.1;
	else if cnccfdid = '5079' then ffqid = 18.1;
	else if cnccfdid = '5080' then ffqid = 18.1;
	else if cnccfdid = '5085' then ffqid = 33.1;
	else if cnccfdid = '5086' then ffqid = 18.1;
	else if cnccfdid = '5091' then ffqid = 33.1;
	else if cnccfdid = '5092' then ffqid = 17;
	else if cnccfdid = '5095' then ffqid = 33.1;
	else if cnccfdid = '5097' then ffqid = 18.1;
	else if cnccfdid = '5102' then ffqid = 33.1;
	else if cnccfdid = '5103' then ffqid = 33.1;
	else if cnccfdid = '5104' then ffqid = 33.1;
	else if cnccfdid = '5110' then ffqid = 33.1;
	else if cnccfdid = '5111' then ffqid = 33.1;
	else if cnccfdid = '5113' then ffqid = 33.1;
	else if cnccfdid = '5114' then ffqid = 33.1;
	else if cnccfdid = '5117' then ffqid = 33.1;
	else if cnccfdid = '5119' then ffqid = 28;
	else if cnccfdid = '5120' then ffqid = 28;
	else if cnccfdid = '5121' then ffqid = 28;
	else if cnccfdid = '5122' then ffqid = 28;
	else if cnccfdid = '5123' then ffqid = 28;
	else if cnccfdid = '5145' then ffqid = 21;
	else if cnccfdid = '5150' then ffqid = 33.1;
	else if cnccfdid = '5155' then ffqid = 33.1;
	else if cnccfdid = '5158' then ffqid = 33.1;
	else if cnccfdid = '5175' then ffqid = 25;
	else if cnccfdid = '5176' then ffqid = 25;
	else if cnccfdid = '5177' then ffqid = 25;
	else if cnccfdid = '5178' then ffqid = 25;
	else if cnccfdid = '5182' then ffqid = 33.1;
	else if cnccfdid = '5183' then ffqid = 33.1;
	else if cnccfdid = '5198' then ffqid = 21;
	else if cnccfdid = '5212' then ffqid = 33.1;
	else if cnccfdid = '5217' then ffqid = 25;
	else if cnccfdid = '5221' then ffqid = 33.1;
	else if cnccfdid = '5230' then ffqid = 32;
	else if cnccfdid = '5231' then ffqid = 32;
	else if cnccfdid = '5232' then ffqid = 32;
	else if cnccfdid = '5233' then ffqid = 32;
	else if cnccfdid = '5234' then ffqid = 32;
	else if cnccfdid = '5235' then ffqid = 32;
	else if cnccfdid = '5236' then ffqid = 32;
	else if cnccfdid = '5237' then ffqid = 32;
	else if cnccfdid = '5238' then ffqid = 32;
	else if cnccfdid = '5240' then ffqid = 32;
	else if cnccfdid = '5242' then ffqid = 32;
	else if cnccfdid = '5246' then ffqid = 32;
	else if cnccfdid = '5247' then ffqid = 32;
	else if cnccfdid = '5252' then ffqid = 23;
	else if cnccfdid = '5253' then ffqid = 23;
	else if cnccfdid = '5254' then ffqid = 23;
	else if cnccfdid = '5255' then ffqid = 33.1;
	else if cnccfdid = '5256' then ffqid = 23;
	else if cnccfdid = '5257' then ffqid = 23;
	else if cnccfdid = '5258' then ffqid = 23;
	else if cnccfdid = '5259' then ffqid = 23;
	else if cnccfdid = '5264' then ffqid = 23;
	else if cnccfdid = '5272' then ffqid = 33.1;
	else if cnccfdid = '5274' then ffqid = 33.1;
	else if cnccfdid = '5276' then ffqid = 33.1;
	else if cnccfdid = '5277' then ffqid = 33.1;
	else if cnccfdid = '5278' then ffqid = 33.1;
	else if cnccfdid = '5279' then ffqid = 33.1;
	else if cnccfdid = '5280' then ffqid = 33.1;
	else if cnccfdid = '5281' then ffqid = 33.1;
	else if cnccfdid = '5285' then ffqid = 33.1;
	else if cnccfdid = '5286' then ffqid = 33.1;
	else if cnccfdid = '5288' then ffqid = 33.1;
	else if cnccfdid = '5290' then ffqid = 20;
	else if cnccfdid = '5300' then ffqid = 32;
	else if cnccfdid = '5302' then ffqid = 32;
	else if cnccfdid = '5303' then ffqid = 32;
	else if cnccfdid = '5313' then ffqid = 32;
	else if cnccfdid = '5314' then ffqid = 126;
	else if cnccfdid = '5315' then ffqid = 33.1;
	else if cnccfdid = '5316' then ffqid = 18;
	else if cnccfdid = '5317' then ffqid = 18;
	else if cnccfdid = '5318' then ffqid = 18;
	else if cnccfdid = '5319' then ffqid = 18;
	else if cnccfdid = '5320' then ffqid = 18;
	else if cnccfdid = '5324' then ffqid = 17;
	else if cnccfdid = '5325' then ffqid = 17;
	else if cnccfdid = '5326' then ffqid = 17;
	else if cnccfdid = '5327' then ffqid = 17;
	else if cnccfdid = '5328' then ffqid = 33.1;
	else if cnccfdid = '5329' then ffqid = 33.1;
	else if cnccfdid = '5330' then ffqid = 33.1;
	else if cnccfdid = '5331' then ffqid = 33.1;
	else if cnccfdid = '5332' then ffqid = 33.1;
	else if cnccfdid = '5333' then ffqid = 33.1;
	else if cnccfdid = '5338' then ffqid = 33.1;
	else if cnccfdid = '5339' then ffqid = 33.1;
	else if cnccfdid = '5340' then ffqid = 33.1;
	else if cnccfdid = '5343' then ffqid = 33.1;
	else if cnccfdid = '5344' then ffqid = 33.1;
	else if cnccfdid = '5345' then ffqid = 33.1;
	else if cnccfdid = '5356' then ffqid = 33.1;
	else if cnccfdid = '5363' then ffqid = 30;
	else if cnccfdid = '5364' then ffqid = 30;
	else if cnccfdid = '5365' then ffqid = 30;
	else if cnccfdid = '5367' then ffqid = 30;
	else if cnccfdid = '5368' then ffqid = 30;
	else if cnccfdid = '5370' then ffqid = 30;
	else if cnccfdid = '5371' then ffqid = 30;
	else if cnccfdid = '5372' then ffqid = 30;
	else if cnccfdid = '5374' then ffqid = 30;
	else if cnccfdid = '5386' then ffqid = 33.1;
	else if cnccfdid = '5387' then ffqid = 33.1;
	else if cnccfdid = '5389' then ffqid = 160;
	else if cnccfdid = '5394' then ffqid = 44;
	else if cnccfdid = '5395' then ffqid = 49;
	else if cnccfdid = '5396' then ffqid = 39;
	else if cnccfdid = '5397' then ffqid = 39;
	else if cnccfdid = '5400' then ffqid = 49;
	else if cnccfdid = '5402' then ffqid = 46;
	else if cnccfdid = '5403' then ffqid = 49;
	else if cnccfdid = '5412' then ffqid = 44;
	else if cnccfdid = '5414' then ffqid = 44;
	else if cnccfdid = '5415' then ffqid = 44;
	else if cnccfdid = '5416' then ffqid = 44;
	else if cnccfdid = '5417' then ffqid = 14;
	else if cnccfdid = '5419' then ffqid = 126;
	else if cnccfdid = '5446' then ffqid = 57;
	else if cnccfdid = '5467' then ffqid = 94;
	else if cnccfdid = '5485' then ffqid = 74;
	else if cnccfdid = '5498' then ffqid = 53;
	else if cnccfdid = '5507' then ffqid = 8;
	else if cnccfdid = '5508' then ffqid = 8;
	else if cnccfdid = '5509' then ffqid = 8;
	else if cnccfdid = '5510' then ffqid = 8;
	else if cnccfdid = '5511' then ffqid = 8;
	else if cnccfdid = '5513' then ffqid = 7;
	else if cnccfdid = '5514' then ffqid = 7;
	else if cnccfdid = '5516' then ffqid = 8;
	else if cnccfdid = '5517' then ffqid = 8;
	else if cnccfdid = '5518' then ffqid = 8;
	else if cnccfdid = '5519' then ffqid = 8;
	else if cnccfdid = '5521' then ffqid = 8;
	else if cnccfdid = '5532' then ffqid = 91;
	else if cnccfdid = '5533' then ffqid = 91;
	else if cnccfdid = '5534' then ffqid = 8;
	else if cnccfdid = '5535' then ffqid = 8;
	else if cnccfdid = '5536' then ffqid = 8;
	else if cnccfdid = '5538' then ffqid = 8;
	else if cnccfdid = '5539' then ffqid = 104;
	else if cnccfdid = '5541' then ffqid = 104;
	else if cnccfdid = '5543' then ffqid = 104;
	else if cnccfdid = '5544' then ffqid = 104;
	else if cnccfdid = '5546' then ffqid = 7;
	else if cnccfdid = '5550' then ffqid = 103;
	else if cnccfdid = '5551' then ffqid = 7;
	else if cnccfdid = '5560' then ffqid = 7;
	else if cnccfdid = '5597' then ffqid = 8;
	else if cnccfdid = '5598' then ffqid = 8;
	else if cnccfdid = '5603' then ffqid = 8;
	else if cnccfdid = '5607' then ffqid = 7;
	else if cnccfdid = '5608' then ffqid = 7;
	else if cnccfdid = '5610' then ffqid = 8;
	else if cnccfdid = '5612' then ffqid = 8;
	else if cnccfdid = '5613' then ffqid = 126;
	else if cnccfdid = '5627' then ffqid = 53;
	else if cnccfdid = '5630' then ffqid = 61.1;
	else if cnccfdid = '5631' then ffqid = 61.1;
	else if cnccfdid = '5639' then ffqid = 61.1;
	else if cnccfdid = '5645' then ffqid = 126;
	else if cnccfdid = '5646' then ffqid = 126;
	else if cnccfdid = '5648' then ffqid = 37;
	else if cnccfdid = '5651' then ffqid = 126;
	else if cnccfdid = '5658' then ffqid = 82;
	else if cnccfdid = '5670' then ffqid = 82;
	else if cnccfdid = '5690' then ffqid = 160;
	else if cnccfdid = '5691' then ffqid = 160;
	else if cnccfdid = '5692' then ffqid = 160;
	else if cnccfdid = '5693' then ffqid = 68;
	else if cnccfdid = '5694' then ffqid = 68;
	else if cnccfdid = '5696' then ffqid = 79;
	else if cnccfdid = '5697' then ffqid = 76;
	else if cnccfdid = '5708' then ffqid = 67;
	else if cnccfdid = '5710' then ffqid = 78;
	else if cnccfdid = '5711' then ffqid = 78;
	else if cnccfdid = '5713' then ffqid = 78;
	else if cnccfdid = '5715' then ffqid = 78;
	else if cnccfdid = '5716' then ffqid = 78;
	else if cnccfdid = '5718' then ffqid = 78;
	else if cnccfdid = '5719' then ffqid = 67;
	else if cnccfdid = '5720' then ffqid = 99;
	else if cnccfdid = '5735' then ffqid = 68;
	else if cnccfdid = '5736' then ffqid = 76;
	else if cnccfdid = '5739' then ffqid = 79;
	else if cnccfdid = '5742' then ffqid = 78;
	else if cnccfdid = '5743' then ffqid = 78;
	else if cnccfdid = '5748' then ffqid = 74;
	else if cnccfdid = '5752' then ffqid = 52;
	else if cnccfdid = '5757' then ffqid = 74;
	else if cnccfdid = '5758' then ffqid = 74;
	else if cnccfdid = '5759' then ffqid = 79;
	else if cnccfdid = '5760' then ffqid = 49;
	else if cnccfdid = '5761' then ffqid = 49;
	else if cnccfdid = '5774' then ffqid = 94;
	else if cnccfdid = '5776' then ffqid = 63;
	else if cnccfdid = '5793' then ffqid = 81;
	else if cnccfdid = '5795' then ffqid = 74;
	else if cnccfdid = '5796' then ffqid = 74;
	else if cnccfdid = '5800' then ffqid = 74;
	else if cnccfdid = '5801' then ffqid = 74;
	else if cnccfdid = '5813' then ffqid = 155;
	else if cnccfdid = '5856' then ffqid = 74;
	else if cnccfdid = '5863' then ffqid = 74;
	else if cnccfdid = '5884' then ffqid = 99;
	else if cnccfdid = '5887' then ffqid = 77;
	else if cnccfdid = '5890' then ffqid = 79;
	else if cnccfdid = '5891' then ffqid = 66;
	else if cnccfdid = '5896' then ffqid = 74;
	else if cnccfdid = '5897' then ffqid = 74;
	else if cnccfdid = '5898' then ffqid = 74;
	else if cnccfdid = '5900' then ffqid = 74;
	else if cnccfdid = '5912' then ffqid = 74;
	else if cnccfdid = '5919' then ffqid = 76;
	else if cnccfdid = '5921' then ffqid = 68;
	else if cnccfdid = '5922' then ffqid = 68;
	else if cnccfdid = '5923' then ffqid = 75;
	else if cnccfdid = '5924' then ffqid = 74;
	else if cnccfdid = '5925' then ffqid = 68;
	else if cnccfdid = '5926' then ffqid = 80;
	else if cnccfdid = '5927' then ffqid = 76;
	else if cnccfdid = '5928' then ffqid = 68;
	else if cnccfdid = '5930' then ffqid = 76;
	else if cnccfdid = '5931' then ffqid = 74;
	else if cnccfdid = '5932' then ffqid = 74;
	else if cnccfdid = '5933' then ffqid = 74;
	else if cnccfdid = '5935' then ffqid = 75;
	else if cnccfdid = '5936' then ffqid = 74;
	else if cnccfdid = '5941' then ffqid = 79;
	else if cnccfdid = '5942' then ffqid = 79;
	else if cnccfdid = '5946' then ffqid = 74;
	else if cnccfdid = '5961' then ffqid = 74;
	else if cnccfdid = '5963' then ffqid = 66;
	else if cnccfdid = '5970' then ffqid = 66;
	else if cnccfdid = '5975' then ffqid = 93;
	else if cnccfdid = '5977' then ffqid = 74;
	else if cnccfdid = '5979' then ffqid = 39;
	else if cnccfdid = '5985' then ffqid = 74;
	else if cnccfdid = '5990' then ffqid = 94;
	else if cnccfdid = '5992' then ffqid = 74;
	else if cnccfdid = '5993' then ffqid = 74;
	else if cnccfdid = '5995' then ffqid = 76.2;
	else if cnccfdid = '5998' then ffqid = 74;
	else if cnccfdid = '5999' then ffqid = 74;
	else if cnccfdid = '6026' then ffqid = 94;
	else if cnccfdid = '6027' then ffqid = 74;
	else if cnccfdid = '6029' then ffqid = 94;
	else if cnccfdid = '6030' then ffqid = 94;
	else if cnccfdid = '6031' then ffqid = 94;
	else if cnccfdid = '6034' then ffqid = 74;
	else if cnccfdid = '6035' then ffqid = 74;
	else if cnccfdid = '6037' then ffqid = 74;
	else if cnccfdid = '6038' then ffqid = 74;
	else if cnccfdid = '6039' then ffqid = 66;
	else if cnccfdid = '6042' then ffqid = 66;
	else if cnccfdid = '6045' then ffqid = 74;
	else if cnccfdid = '6046' then ffqid = 74;
	else if cnccfdid = '6051' then ffqid = 142;
	else if cnccfdid = '6052' then ffqid = 76.2;
	else if cnccfdid = '6055' then ffqid = 74;
	else if cnccfdid = '6056' then ffqid = 74;
	else if cnccfdid = '6057' then ffqid = 74;
	else if cnccfdid = '6064' then ffqid = 76;
	else if cnccfdid = '6067' then ffqid = 74;
	else if cnccfdid = '6072' then ffqid = 74;
	else if cnccfdid = '6076' then ffqid = 74;
	else if cnccfdid = '6078' then ffqid = 49;
	else if cnccfdid = '6079' then ffqid = 76;
	else if cnccfdid = '6080' then ffqid = 68;
	else if cnccfdid = '6082' then ffqid = 68;
	else if cnccfdid = '6083' then ffqid = 80;
	else if cnccfdid = '6086' then ffqid = 39;
	else if cnccfdid = '6087' then ffqid = 74;
	else if cnccfdid = '6089' then ffqid = 74;
	else if cnccfdid = '6093' then ffqid = 74;
	else if cnccfdid = '6150' then ffqid = 76;
	else if cnccfdid = '6152' then ffqid = 76;
	else if cnccfdid = '6158' then ffqid = 76;
	else if cnccfdid = '6164' then ffqid = 76;
	else if cnccfdid = '6166' then ffqid = 76;
	else if cnccfdid = '6169' then ffqid = 76;
	else if cnccfdid = '6170' then ffqid = 76;
	else if cnccfdid = '6182' then ffqid = 76;
	else if cnccfdid = '6188' then ffqid = 76;
	else if cnccfdid = '6195' then ffqid = 76;
	else if cnccfdid = '6205' then ffqid = 74;
	else if cnccfdid = '6206' then ffqid = 68;
	else if cnccfdid = '6208' then ffqid = 79;
	else if cnccfdid = '6212' then ffqid = 74;
	else if cnccfdid = '6213' then ffqid = 68;
	else if cnccfdid = '6214' then ffqid = 74;
	else if cnccfdid = '6215' then ffqid = 79;
	else if cnccfdid = '6219' then ffqid = 76.1;
	else if cnccfdid = '6220' then ffqid = 76.1;
	else if cnccfdid = '6221' then ffqid = 76.1;
	else if cnccfdid = '6222' then ffqid = 76.1;
	else if cnccfdid = '6224' then ffqid = 76.1;
	else if cnccfdid = '6225' then ffqid = 76.1;
	else if cnccfdid = '6226' then ffqid = 76.1;
	else if cnccfdid = '6227' then ffqid = 76.1;
	else if cnccfdid = '6228' then ffqid = 76.1;
	else if cnccfdid = '6229' then ffqid = 76.1;
	else if cnccfdid = '6233' then ffqid = 76.1;
	else if cnccfdid = '6234' then ffqid = 160;
	else if cnccfdid = '6236' then ffqid = 76.1;
	else if cnccfdid = '6237' then ffqid = 160;
	else if cnccfdid = '6238' then ffqid = 160;
	else if cnccfdid = '6239' then ffqid = 76.1;
	else if cnccfdid = '6240' then ffqid = 160;
	else if cnccfdid = '6241' then ffqid = 76.1;
	else if cnccfdid = '6243' then ffqid = 76.1;
	else if cnccfdid = '6245' then ffqid = 76.1;
	else if cnccfdid = '6246' then ffqid = 76.1;
	else if cnccfdid = '6250' then ffqid = 76.1;
	else if cnccfdid = '6252' then ffqid = 68;
	else if cnccfdid = '6254' then ffqid = 68;
	else if cnccfdid = '6255' then ffqid = 67;
	else if cnccfdid = '6256' then ffqid = 68;
	else if cnccfdid = '6257' then ffqid = 68;
	else if cnccfdid = '6258' then ffqid = 68;
	else if cnccfdid = '6259' then ffqid = 67;
	else if cnccfdid = '6260' then ffqid = 68;
	else if cnccfdid = '6261' then ffqid = 68;
	else if cnccfdid = '6263' then ffqid = 67;
	else if cnccfdid = '6264' then ffqid = 68;
	else if cnccfdid = '6265' then ffqid = 68;
	else if cnccfdid = '6266' then ffqid = 68;
	else if cnccfdid = '6271' then ffqid = 67;
	else if cnccfdid = '6272' then ffqid = 68;
	else if cnccfdid = '6273' then ffqid = 68;
	else if cnccfdid = '6274' then ffqid = 68;
	else if cnccfdid = '6275' then ffqid = 67;
	else if cnccfdid = '6276' then ffqid = 68;
	else if cnccfdid = '6277' then ffqid = 68;
	else if cnccfdid = '6278' then ffqid = 68;
	else if cnccfdid = '6279' then ffqid = 67;
	else if cnccfdid = '6280' then ffqid = 68;
	else if cnccfdid = '6281' then ffqid = 68;
	else if cnccfdid = '6282' then ffqid = 68;
	else if cnccfdid = '6283' then ffqid = 67;
	else if cnccfdid = '6284' then ffqid = 68;
	else if cnccfdid = '6285' then ffqid = 68;
	else if cnccfdid = '6286' then ffqid = 68;
	else if cnccfdid = '6287' then ffqid = 67;
	else if cnccfdid = '6288' then ffqid = 68;
	else if cnccfdid = '6289' then ffqid = 68;
	else if cnccfdid = '6290' then ffqid = 68;
	else if cnccfdid = '6291' then ffqid = 67;
	else if cnccfdid = '6296' then ffqid = 68;
	else if cnccfdid = '6297' then ffqid = 68;
	else if cnccfdid = '6298' then ffqid = 67;
	else if cnccfdid = '6300' then ffqid = 68;
	else if cnccfdid = '6302' then ffqid = 155;
	else if cnccfdid = '6311' then ffqid = 67;
	else if cnccfdid = '6313' then ffqid = 68;
	else if cnccfdid = '6315' then ffqid = 68.1;
	else if cnccfdid = '6317' then ffqid = 68.1;
	else if cnccfdid = '6318' then ffqid = 68.1;
	else if cnccfdid = '6330' then ffqid = 68.1;
	else if cnccfdid = '6331' then ffqid = 68.1;
	else if cnccfdid = '6332' then ffqid = 68.1;
	else if cnccfdid = '6333' then ffqid = 68.1;
	else if cnccfdid = '6334' then ffqid = 68.1;
	else if cnccfdid = '6340' then ffqid = 76;
	else if cnccfdid = '6342' then ffqid = 76;
	else if cnccfdid = '6343' then ffqid = 76;
	else if cnccfdid = '6345' then ffqid = 76;
	else if cnccfdid = '6346' then ffqid = 76;
	else if cnccfdid = '6348' then ffqid = 76;
	else if cnccfdid = '6349' then ffqid = 76;
	else if cnccfdid = '6357' then ffqid = 76;
	else if cnccfdid = '6360' then ffqid = 76;
	else if cnccfdid = '6374' then ffqid = 73;
	else if cnccfdid = '6375' then ffqid = 72;
	else if cnccfdid = '6376' then ffqid = 73;
	else if cnccfdid = '6379' then ffqid = 73;
	else if cnccfdid = '6381' then ffqid = 71;
	else if cnccfdid = '6391' then ffqid = 76;
	else if cnccfdid = '6393' then ffqid = 76.2;
	else if cnccfdid = '6395' then ffqid = 154;
	else if cnccfdid = '6398' then ffqid = 76.2;
	else if cnccfdid = '6400' then ffqid = 76;
	else if cnccfdid = '6401' then ffqid = 76;
	else if cnccfdid = '6404' then ffqid = 76;
	else if cnccfdid = '6409' then ffqid = 76;
	else if cnccfdid = '6410' then ffqid = 74;
	else if cnccfdid = '6411' then ffqid = 76;
	else if cnccfdid = '6414' then ffqid = 74;
	else if cnccfdid = '6415' then ffqid = 76;
	else if cnccfdid = '6417' then ffqid = 153;
	else if cnccfdid = '6442' then ffqid = 76;
	else if cnccfdid = '6447' then ffqid = 76;
	else if cnccfdid = '6448' then ffqid = 76;
	else if cnccfdid = '6449' then ffqid = 76;
	else if cnccfdid = '6453' then ffqid = 76;
	else if cnccfdid = '6454' then ffqid = 76;
	else if cnccfdid = '6455' then ffqid = 76;
	else if cnccfdid = '6459' then ffqid = 76;
	else if cnccfdid = '6460' then ffqid = 76;
	else if cnccfdid = '6462' then ffqid = 76;
	else if cnccfdid = '6463' then ffqid = 76;
	else if cnccfdid = '6466' then ffqid = 76;
	else if cnccfdid = '6467' then ffqid = 76;
	else if cnccfdid = '6468' then ffqid = 76;
	else if cnccfdid = '6469' then ffqid = 76;
	else if cnccfdid = '6470' then ffqid = 76;
	else if cnccfdid = '6479' then ffqid = 76;
	else if cnccfdid = '6481' then ffqid = 76;
	else if cnccfdid = '6484' then ffqid = 76;
	else if cnccfdid = '6486' then ffqid = 76;
	else if cnccfdid = '6487' then ffqid = 76;
	else if cnccfdid = '6489' then ffqid = 76;
	else if cnccfdid = '6490' then ffqid = 76;
	else if cnccfdid = '6492' then ffqid = 76;
	else if cnccfdid = '6497' then ffqid = 76;
	else if cnccfdid = '6498' then ffqid = 76;
	else if cnccfdid = '6499' then ffqid = 76;
	else if cnccfdid = '6501' then ffqid = 76;
	else if cnccfdid = '6502' then ffqid = 76;
	else if cnccfdid = '6505' then ffqid = 76;
	else if cnccfdid = '6508' then ffqid = 76;
	else if cnccfdid = '6510' then ffqid = 76;
	else if cnccfdid = '6511' then ffqid = 76;
	else if cnccfdid = '6512' then ffqid = 76;
	else if cnccfdid = '6513' then ffqid = 76;
	else if cnccfdid = '6514' then ffqid = 76;
	else if cnccfdid = '6515' then ffqid = 76;
	else if cnccfdid = '6516' then ffqid = 76;
	else if cnccfdid = '6517' then ffqid = 76;
	else if cnccfdid = '6519' then ffqid = 76;
	else if cnccfdid = '6520' then ffqid = 76;
	else if cnccfdid = '6522' then ffqid = 76;
	else if cnccfdid = '6523' then ffqid = 76;
	else if cnccfdid = '6524' then ffqid = 76;
	else if cnccfdid = '6525' then ffqid = 76;
	else if cnccfdid = '6526' then ffqid = 76;
	else if cnccfdid = '6527' then ffqid = 76;
	else if cnccfdid = '6564' then ffqid = 66;
	else if cnccfdid = '6569' then ffqid = 66;
	else if cnccfdid = '6570' then ffqid = 66;
	else if cnccfdid = '6576' then ffqid = 66;
	else if cnccfdid = '6582' then ffqid = 74;
	else if cnccfdid = '6589' then ffqid = 68;
	else if cnccfdid = '6592' then ffqid = 67;
	else if cnccfdid = '6593' then ffqid = 68;
	else if cnccfdid = '6594' then ffqid = 67;
	else if cnccfdid = '6595' then ffqid = 67;
	else if cnccfdid = '6596' then ffqid = 67;
	else if cnccfdid = '6597' then ffqid = 68;
	else if cnccfdid = '6598' then ffqid = 68;
	else if cnccfdid = '6601' then ffqid = 68;
	else if cnccfdid = '6604' then ffqid = 67;
	else if cnccfdid = '6605' then ffqid = 68;
	else if cnccfdid = '6606' then ffqid = 68;
	else if cnccfdid = '6608' then ffqid = 67;
	else if cnccfdid = '6609' then ffqid = 68;
	else if cnccfdid = '6612' then ffqid = 67;
	else if cnccfdid = '6613' then ffqid = 68;
	else if cnccfdid = '6614' then ffqid = 68;
	else if cnccfdid = '6615' then ffqid = 68;
	else if cnccfdid = '6616' then ffqid = 68;
	else if cnccfdid = '6617' then ffqid = 68;
	else if cnccfdid = '6618' then ffqid = 68;
	else if cnccfdid = '6619' then ffqid = 68;
	else if cnccfdid = '6624' then ffqid = 67;
	else if cnccfdid = '6625' then ffqid = 67;
	else if cnccfdid = '6626' then ffqid = 67;
	else if cnccfdid = '6629' then ffqid = 68.1;
	else if cnccfdid = '6631' then ffqid = 67;
	else if cnccfdid = '6662' then ffqid = 66;
	else if cnccfdid = '6671' then ffqid = 74;
	else if cnccfdid = '6672' then ffqid = 66;
	else if cnccfdid = '6676' then ffqid = 74;
	else if cnccfdid = '6678' then ffqid = 74;
	else if cnccfdid = '6687' then ffqid = 74;
	else if cnccfdid = '6726' then ffqid = 99;
	else if cnccfdid = '6728' then ffqid = 66;
	else if cnccfdid = '6806' then ffqid = 69;
	else if cnccfdid = '6905' then ffqid = 153;
	else if cnccfdid = '6906' then ffqid = 151;
	else if cnccfdid = '6907' then ffqid = 153;
	else if cnccfdid = '6908' then ffqid = 149;
	else if cnccfdid = '6910' then ffqid = 153;
	else if cnccfdid = '6912' then ffqid = 153;
	else if cnccfdid = '6913' then ffqid = 151;
	else if cnccfdid = '6914' then ffqid = 153;
	else if cnccfdid = '6932' then ffqid = 149;
	else if cnccfdid = '6933' then ffqid = 153;
	else if cnccfdid = '6934' then ffqid = 153;
	else if cnccfdid = '6950' then ffqid = 148;
	else if cnccfdid = '6952' then ffqid = 148;
	else if cnccfdid = '6954' then ffqid = 149;
	else if cnccfdid = '6955' then ffqid = 151;
	else if cnccfdid = '6957' then ffqid = 153;
	else if cnccfdid = '6958' then ffqid = 150;
	else if cnccfdid = '6965' then ffqid = 153;
	else if cnccfdid = '6972' then ffqid = 153;
	else if cnccfdid = '7020' then ffqid = 82;
	else if cnccfdid = '7021' then ffqid = 82;
	else if cnccfdid = '7030' then ffqid = 82;
	else if cnccfdid = '7037' then ffqid = 82;
	else if cnccfdid = '7040' then ffqid = 141;
	else if cnccfdid = '7041' then ffqid = 141;
	else if cnccfdid = '7054' then ffqid = 133;
	else if cnccfdid = '7058' then ffqid = 82;
	else if cnccfdid = '7060' then ffqid = 133;
	else if cnccfdid = '7068' then ffqid = 133;
	else if cnccfdid = '7069' then ffqid = 133;
	else if cnccfdid = '7073' then ffqid = 82;
	else if cnccfdid = '7074' then ffqid = 82;
	else if cnccfdid = '7075' then ffqid = 82;
	else if cnccfdid = '7077' then ffqid = 82;
	else if cnccfdid = '7079' then ffqid = 82;
	else if cnccfdid = '7146' then ffqid = 160;
	else if cnccfdid = '7147' then ffqid = 160;
	else if cnccfdid = '7148' then ffqid = 160;
	else if cnccfdid = '7150' then ffqid = 76.2;
	else if cnccfdid = '7151' then ffqid = 76.2;
	else if cnccfdid = '7152' then ffqid = 76.2;
	else if cnccfdid = '7156' then ffqid = 76.2;
	else if cnccfdid = '7160' then ffqid = 76.2;
	else if cnccfdid = '7162' then ffqid = 76.2;
	else if cnccfdid = '7168' then ffqid = 76.2;
	else if cnccfdid = '7173' then ffqid = 76.2;
	else if cnccfdid = '7176' then ffqid = 69;
	else if cnccfdid = '7181' then ffqid = 75;
	else if cnccfdid = '7183' then ffqid = 75;
	else if cnccfdid = '7184' then ffqid = 75;
	else if cnccfdid = '7185' then ffqid = 75;
	else if cnccfdid = '7189' then ffqid = 75;
	else if cnccfdid = '7191' then ffqid = 75;
	else if cnccfdid = '7193' then ffqid = 75;
	else if cnccfdid = '7194' then ffqid = 75;
	else if cnccfdid = '7195' then ffqid = 75;
	else if cnccfdid = '7196' then ffqid = 75;
	else if cnccfdid = '7199' then ffqid = 75;
	else if cnccfdid = '7201' then ffqid = 75;
	else if cnccfdid = '7202' then ffqid = 75;
	else if cnccfdid = '7203' then ffqid = 75;
	else if cnccfdid = '7204' then ffqid = 75;
	else if cnccfdid = '7206' then ffqid = 75;
	else if cnccfdid = '7207' then ffqid = 75;
	else if cnccfdid = '7208' then ffqid = 75;
	else if cnccfdid = '7209' then ffqid = 75;
	else if cnccfdid = '7210' then ffqid = 75;
	else if cnccfdid = '7211' then ffqid = 75;
	else if cnccfdid = '7212' then ffqid = 75;
	else if cnccfdid = '7213' then ffqid = 75;
	else if cnccfdid = '7216' then ffqid = 75;
	else if cnccfdid = '7220' then ffqid = 75;
	else if cnccfdid = '7221' then ffqid = 75;
	else if cnccfdid = '7228' then ffqid = 61.3;
	else if cnccfdid = '7229' then ffqid = 61.3;
	else if cnccfdid = '7231' then ffqid = 61.3;
	else if cnccfdid = '7236' then ffqid = 39;
	else if cnccfdid = '7244' then ffqid = 39;
	else if cnccfdid = '7245' then ffqid = 75;
	else if cnccfdid = '7256' then ffqid = 75;
	else if cnccfdid = '7259' then ffqid = 75;
	else if cnccfdid = '7260' then ffqid = 75;
	else if cnccfdid = '7265' then ffqid = 75;
	else if cnccfdid = '7268' then ffqid = 75;
	else if cnccfdid = '7269' then ffqid = 75;
	else if cnccfdid = '7272' then ffqid = 75;
	else if cnccfdid = '7284' then ffqid = 38;
	else if cnccfdid = '7285' then ffqid = 38;
	else if cnccfdid = '7286' then ffqid = 38;
	else if cnccfdid = '7287' then ffqid = 38;
	else if cnccfdid = '7290' then ffqid = 39;
	else if cnccfdid = '7293' then ffqid = 41;
	else if cnccfdid = '7307' then ffqid = 39;
	else if cnccfdid = '7310' then ffqid = 39;
	else if cnccfdid = '7311' then ffqid = 39;
	else if cnccfdid = '7320' then ffqid = 61.3;
	else if cnccfdid = '7321' then ffqid = 61.3;
	else if cnccfdid = '7322' then ffqid = 61.3;
	else if cnccfdid = '7334' then ffqid = 44;
	else if cnccfdid = '7335' then ffqid = 44;
	else if cnccfdid = '7337' then ffqid = 76.2;
	else if cnccfdid = '7340' then ffqid = 160;
	else if cnccfdid = '7341' then ffqid = 36;
	else if cnccfdid = '7342' then ffqid = 16;
	else if cnccfdid = '7343' then ffqid = 74;
	else if cnccfdid = '7346' then ffqid = 160;
	else if cnccfdid = '7348' then ffqid = 126;
	else if cnccfdid = '7349' then ffqid = 126;
	else if cnccfdid = '7350' then ffqid = 160;
	else if cnccfdid = '7354' then ffqid = 126;
	else if cnccfdid = '7356' then ffqid = 160;
	else if cnccfdid = '7358' then ffqid = 160;
	else if cnccfdid = '7362' then ffqid = 36;
	else if cnccfdid = '7367' then ffqid = 160;
	else if cnccfdid = '7369' then ffqid = 37;
	else if cnccfdid = '7370' then ffqid = 36;
	else if cnccfdid = '7375' then ffqid = 160;
	else if cnccfdid = '7379' then ffqid = 160;
	else if cnccfdid = '7383' then ffqid = 160;
	else if cnccfdid = '7386' then ffqid = 44;
	else if cnccfdid = '7396' then ffqid = 47;
	else if cnccfdid = '7399' then ffqid = 47;
	else if cnccfdid = '7404' then ffqid = 43;
	else if cnccfdid = '7405' then ffqid = 43;
	else if cnccfdid = '7406' then ffqid = 43;
	else if cnccfdid = '7414' then ffqid = 61.3;
	else if cnccfdid = '7415' then ffqid = 160;
	else if cnccfdid = '7420' then ffqid = 48;
	else if cnccfdid = '7421' then ffqid = 48;
	else if cnccfdid = '7422' then ffqid = 48;
	else if cnccfdid = '7423' then ffqid = 48;
	else if cnccfdid = '7424' then ffqid = 48;
	else if cnccfdid = '7433' then ffqid = 160;
	else if cnccfdid = '7434' then ffqid = 160;
	else if cnccfdid = '7436' then ffqid = 160;
	else if cnccfdid = '7437' then ffqid = 160;
	else if cnccfdid = '7441' then ffqid = 48;
	else if cnccfdid = '7442' then ffqid = 126.1;
	else if cnccfdid = '7443' then ffqid = 48;
	else if cnccfdid = '7449' then ffqid = 61.3;
	else if cnccfdid = '7456' then ffqid = 52;
	else if cnccfdid = '7457' then ffqid = 52;
	else if cnccfdid = '7458' then ffqid = 52;
	else if cnccfdid = '7459' then ffqid = 52;
	else if cnccfdid = '7461' then ffqid = 61.3;
	else if cnccfdid = '7483' then ffqid = 57;
	else if cnccfdid = '7487' then ffqid = 49;
	else if cnccfdid = '7488' then ffqid = 49;
	else if cnccfdid = '7489' then ffqid = 49;
	else if cnccfdid = '7492' then ffqid = 49;
	else if cnccfdid = '7494' then ffqid = 49;
	else if cnccfdid = '7496' then ffqid = 49;
	else if cnccfdid = '7497' then ffqid = 49;
	else if cnccfdid = '7498' then ffqid = 49;
	else if cnccfdid = '7500' then ffqid = 49;
	else if cnccfdid = '7501' then ffqid = 49;
	else if cnccfdid = '7502' then ffqid = 49;
	else if cnccfdid = '7503' then ffqid = 49;
	else if cnccfdid = '7505' then ffqid = 49;
	else if cnccfdid = '7506' then ffqid = 49;
	else if cnccfdid = '7507' then ffqid = 49;
	else if cnccfdid = '7508' then ffqid = 49;
	else if cnccfdid = '7509' then ffqid = 49;
	else if cnccfdid = '7512' then ffqid = 49;
	else if cnccfdid = '7514' then ffqid = 49;
	else if cnccfdid = '7515' then ffqid = 49;
	else if cnccfdid = '7520' then ffqid = 61.4;
	else if cnccfdid = '7522' then ffqid = 61.4;
	else if cnccfdid = '7523' then ffqid = 61.4;
	else if cnccfdid = '7525' then ffqid = 61.4;
	else if cnccfdid = '7528' then ffqid = 61.3;
	else if cnccfdid = '7530' then ffqid = 61.3;
	else if cnccfdid = '7531' then ffqid = 61.1;
	else if cnccfdid = '7533' then ffqid = 60;
	else if cnccfdid = '7536' then ffqid = 60;
	else if cnccfdid = '7537' then ffqid = 61;
	else if cnccfdid = '7538' then ffqid = 60;
	else if cnccfdid = '7539' then ffqid = 61;
	else if cnccfdid = '7545' then ffqid = 41;
	else if cnccfdid = '7546' then ffqid = 41;
	else if cnccfdid = '7547' then ffqid = 41;
	else if cnccfdid = '7549' then ffqid = 41;
	else if cnccfdid = '7550' then ffqid = 41;
	else if cnccfdid = '7556' then ffqid = 59;
	else if cnccfdid = '7557' then ffqid = 59;
	else if cnccfdid = '7558' then ffqid = 59;
	else if cnccfdid = '7560' then ffqid = 59;
	else if cnccfdid = '7580' then ffqid = 97;
	else if cnccfdid = '7581' then ffqid = 97;
	else if cnccfdid = '7582' then ffqid = 97;
	else if cnccfdid = '7584' then ffqid = 97;
	else if cnccfdid = '7591' then ffqid = 96;
	else if cnccfdid = '7592' then ffqid = 96;
	else if cnccfdid = '7594' then ffqid = 96;
	else if cnccfdid = '7595' then ffqid = 96;
	else if cnccfdid = '7596' then ffqid = 96;
	else if cnccfdid = '7597' then ffqid = 96;
	else if cnccfdid = '7600' then ffqid = 97;
	else if cnccfdid = '7601' then ffqid = 97;
	else if cnccfdid = '7602' then ffqid = 97;
	else if cnccfdid = '7603' then ffqid = 97;
	else if cnccfdid = '7604' then ffqid = 96;
	else if cnccfdid = '7607' then ffqid = 61.3;
	else if cnccfdid = '7617' then ffqid = 54;
	else if cnccfdid = '7619' then ffqid = 54;
	else if cnccfdid = '7622' then ffqid = 39;
	else if cnccfdid = '7623' then ffqid = 40;
	else if cnccfdid = '7624' then ffqid = 40;
	else if cnccfdid = '7626' then ffqid = 52;
	else if cnccfdid = '7628' then ffqid = 52;
	else if cnccfdid = '7630' then ffqid = 51;
	else if cnccfdid = '7633' then ffqid = 52;
	else if cnccfdid = '7641' then ffqid = 51;
	else if cnccfdid = '7646' then ffqid = 49;
	else if cnccfdid = '7647' then ffqid = 50;
	else if cnccfdid = '7660' then ffqid = 61.3;
	else if cnccfdid = '7664' then ffqid = 160;
	else if cnccfdid = '7665' then ffqid = 40;
	else if cnccfdid = '7667' then ffqid = 34;
	else if cnccfdid = '7675' then ffqid = 36;
	else if cnccfdid = '7677' then ffqid = 36;
	else if cnccfdid = '7678' then ffqid = 34;
	else if cnccfdid = '7680' then ffqid = 34;
	else if cnccfdid = '7686' then ffqid = 61.1;
	else if cnccfdid = '7688' then ffqid = 61.3;
	else if cnccfdid = '7693' then ffqid = 139;
	else if cnccfdid = '7704' then ffqid = 137;
	else if cnccfdid = '7707' then ffqid = 139;
	else if cnccfdid = '7718' then ffqid = 139.1;
	else if cnccfdid = '7721' then ffqid = 139;
	else if cnccfdid = '7723' then ffqid = 82;
	else if cnccfdid = '7727' then ffqid = 61.3;
	else if cnccfdid = '7728' then ffqid = 105;
	else if cnccfdid = '7730' then ffqid = 106;
	else if cnccfdid = '7731' then ffqid = 106;
	else if cnccfdid = '7737' then ffqid = 109;
	else if cnccfdid = '7738' then ffqid = 109;
	else if cnccfdid = '7739' then ffqid = 109.1;
	else if cnccfdid = '7741' then ffqid = 109.1;
	else if cnccfdid = '7743' then ffqid = 109;
	else if cnccfdid = '7744' then ffqid = 109;
	else if cnccfdid = '7750' then ffqid = 109;
	else if cnccfdid = '7751' then ffqid = 109;
	else if cnccfdid = '7752' then ffqid = 109;
	else if cnccfdid = '7753' then ffqid = 109;
	else if cnccfdid = '7754' then ffqid = 109;
	else if cnccfdid = '7755' then ffqid = 109;
	else if cnccfdid = '7756' then ffqid = 109;
	else if cnccfdid = '7758' then ffqid = 109;
	else if cnccfdid = '7760' then ffqid = 109;
	else if cnccfdid = '7768' then ffqid = 109;
	else if cnccfdid = '7769' then ffqid = 109;
	else if cnccfdid = '7772' then ffqid = 114;
	else if cnccfdid = '7773' then ffqid = 114;
	else if cnccfdid = '7775' then ffqid = 114;
	else if cnccfdid = '7782' then ffqid = 113;
	else if cnccfdid = '7783' then ffqid = 113;
	else if cnccfdid = '7784' then ffqid = 113;
	else if cnccfdid = '7785' then ffqid = 113;
	else if cnccfdid = '7792' then ffqid = 115;
	else if cnccfdid = '7795' then ffqid = 115;
	else if cnccfdid = '7799' then ffqid = 114;
	else if cnccfdid = '7800' then ffqid = 113;
	else if cnccfdid = '7801' then ffqid = 114;
	else if cnccfdid = '7804' then ffqid = 74;
	else if cnccfdid = '7806' then ffqid = 114;
	else if cnccfdid = '7822' then ffqid = 114;
	else if cnccfdid = '7823' then ffqid = 113;
	else if cnccfdid = '7826' then ffqid = 114;
	else if cnccfdid = '7846' then ffqid = 160;
	else if cnccfdid = '7858' then ffqid = 160;
	else if cnccfdid = '7860' then ffqid = 109;
	else if cnccfdid = '7861' then ffqid = 121;
	else if cnccfdid = '7863' then ffqid = 109;
	else if cnccfdid = '7864' then ffqid = 109;
	else if cnccfdid = '7865' then ffqid = 109;
	else if cnccfdid = '7866' then ffqid = 109;
	else if cnccfdid = '7868' then ffqid = 109;
	else if cnccfdid = '7869' then ffqid = 109;
	else if cnccfdid = '7870' then ffqid = 109;
	else if cnccfdid = '7871' then ffqid = 109;
	else if cnccfdid = '7872' then ffqid = 109;
	else if cnccfdid = '7873' then ffqid = 160;
	else if cnccfdid = '7874' then ffqid = 109;
	else if cnccfdid = '7879' then ffqid = 109;
	else if cnccfdid = '7882' then ffqid = 109;
	else if cnccfdid = '7883' then ffqid = 109;
	else if cnccfdid = '7899' then ffqid = 29;
	else if cnccfdid = '7902' then ffqid = 175;
	else if cnccfdid = '7906' then ffqid = 29;
	else if cnccfdid = '7907' then ffqid = 24;
	else if cnccfdid = '7908' then ffqid = 29;
	else if cnccfdid = '7909' then ffqid = 24;
	else if cnccfdid = '7911' then ffqid = 29;
	else if cnccfdid = '7913' then ffqid = 24;
	else if cnccfdid = '7919' then ffqid = 29;
	else if cnccfdid = '7922' then ffqid = 104;
	else if cnccfdid = '7924' then ffqid = 104;
	else if cnccfdid = '7927' then ffqid = 29;
	else if cnccfdid = '7937' then ffqid = 29;
	else if cnccfdid = '7942' then ffqid = 29;
	else if cnccfdid = '7948' then ffqid = 104;
	else if cnccfdid = '7955' then ffqid = 29;
	else if cnccfdid = '7956' then ffqid = 29;
	else if cnccfdid = '7959' then ffqid = 29;
	else if cnccfdid = '7960' then ffqid = 29;
	else if cnccfdid = '7975' then ffqid = 29;
	else if cnccfdid = '7985' then ffqid = 28;
	else if cnccfdid = '7986' then ffqid = 28;
	else if cnccfdid = '7987' then ffqid = 28;
	else if cnccfdid = '7995' then ffqid = 29;
	else if cnccfdid = '8002' then ffqid = 28;
	else if cnccfdid = '8008' then ffqid = 104;
	else if cnccfdid = '8014' then ffqid = 29;
	else if cnccfdid = '8015' then ffqid = 29;
	else if cnccfdid = '8016' then ffqid = 29;
	else if cnccfdid = '8017' then ffqid = 29;
	else if cnccfdid = '8018' then ffqid = 104;
	else if cnccfdid = '8019' then ffqid = 104;
	else if cnccfdid = '8020' then ffqid = 104;
	else if cnccfdid = '8023' then ffqid = 104;
	else if cnccfdid = '8026' then ffqid = 104;
	else if cnccfdid = '8027' then ffqid = 104;
	else if cnccfdid = '8030' then ffqid = 29;
	else if cnccfdid = '8031' then ffqid = 29;
	else if cnccfdid = '8033' then ffqid = 29;
	else if cnccfdid = '8036' then ffqid = 29;
	else if cnccfdid = '8037' then ffqid = 29;
	else if cnccfdid = '8038' then ffqid = 29;
	else if cnccfdid = '8064' then ffqid = 27;
	else if cnccfdid = '8066' then ffqid = 27;
	else if cnccfdid = '8069' then ffqid = 27;
	else if cnccfdid = '8071' then ffqid = 27;
	else if cnccfdid = '8073' then ffqid = 27;
	else if cnccfdid = '8075' then ffqid = 27;
	else if cnccfdid = '8077' then ffqid = 29;
	else if cnccfdid = '8098' then ffqid = 29;
	else if cnccfdid = '8099' then ffqid = 29;
	else if cnccfdid = '8103' then ffqid = 29;
	else if cnccfdid = '8109' then ffqid = 29;
	else if cnccfdid = '8114' then ffqid = 29;
	else if cnccfdid = '8121' then ffqid = 29;
	else if cnccfdid = '8139' then ffqid = 104;
	else if cnccfdid = '8140' then ffqid = 104;
	else if cnccfdid = '8143' then ffqid = 29;
	else if cnccfdid = '8156' then ffqid = 35;
	else if cnccfdid = '8157' then ffqid = 35;
	else if cnccfdid = '8160' then ffqid = 35;
	else if cnccfdid = '8161' then ffqid = 35;
	else if cnccfdid = '8162' then ffqid = 35;
	else if cnccfdid = '8165' then ffqid = 29;
	else if cnccfdid = '8168' then ffqid = 29;
	else if cnccfdid = '8173' then ffqid = 109;
	else if cnccfdid = '8174' then ffqid = 109;
	else if cnccfdid = '8176' then ffqid = 109;
	else if cnccfdid = '8177' then ffqid = 109;
	else if cnccfdid = '8180' then ffqid = 109;
	else if cnccfdid = '8183' then ffqid = 109;
	else if cnccfdid = '8188' then ffqid = 109;
	else if cnccfdid = '8189' then ffqid = 109;
	else if cnccfdid = '8192' then ffqid = 109;
	else if cnccfdid = '8194' then ffqid = 109;
	else if cnccfdid = '8197' then ffqid = 109;
	else if cnccfdid = '8204' then ffqid = 110;
	else if cnccfdid = '8205' then ffqid = 100;
	else if cnccfdid = '8208' then ffqid = 100;
	else if cnccfdid = '8209' then ffqid = 101;
	else if cnccfdid = '8212' then ffqid = 101;
	else if cnccfdid = '8214' then ffqid = 101;
	else if cnccfdid = '8217' then ffqid = 101;
	else if cnccfdid = '8219' then ffqid = 101;
	else if cnccfdid = '8221' then ffqid = 102;
	else if cnccfdid = '8222' then ffqid = 103;
	else if cnccfdid = '8227' then ffqid = 103;
	else if cnccfdid = '8228' then ffqid = 101;
	else if cnccfdid = '8230' then ffqid = 101;
	else if cnccfdid = '8231' then ffqid = 101;
	else if cnccfdid = '8232' then ffqid = 101;
	else if cnccfdid = '8233' then ffqid = 101;
	else if cnccfdid = '8241' then ffqid = 111;
	else if cnccfdid = '8245' then ffqid = 112;
	else if cnccfdid = '8246' then ffqid = 112;
	else if cnccfdid = '8247' then ffqid = 112;
	else if cnccfdid = '8249' then ffqid = 112;
	else if cnccfdid = '8250' then ffqid = 111;
	else if cnccfdid = '8251' then ffqid = 111;
	else if cnccfdid = '8253' then ffqid = 111;
	else if cnccfdid = '8255' then ffqid = 112;
	else if cnccfdid = '8256' then ffqid = 112;
	else if cnccfdid = '8257' then ffqid = 112;
	else if cnccfdid = '8259' then ffqid = 112;
	else if cnccfdid = '8262' then ffqid = 111;
	else if cnccfdid = '8271' then ffqid = 110;
	else if cnccfdid = '8276' then ffqid = 29;
	else if cnccfdid = '8279' then ffqid = 107;
	else if cnccfdid = '8281' then ffqid = 108;
	else if cnccfdid = '8296' then ffqid = 107;
	else if cnccfdid = '8297' then ffqid = 108;
	else if cnccfdid = '8298' then ffqid = 107;
	else if cnccfdid = '8299' then ffqid = 107;
	else if cnccfdid = '8304' then ffqid = 107;
	else if cnccfdid = '8305' then ffqid = 107;
	else if cnccfdid = '8306' then ffqid = 108;
	else if cnccfdid = '8308' then ffqid = 108;
	else if cnccfdid = '8309' then ffqid = 125;
	else if cnccfdid = '8323' then ffqid = 160;
	else if cnccfdid = '8325' then ffqid = 96;
	else if cnccfdid = '8326' then ffqid = 104;
	else if cnccfdid = '8328' then ffqid = 102;
	else if cnccfdid = '8329' then ffqid = 100;
	else if cnccfdid = '8331' then ffqid = 101;
	else if cnccfdid = '8332' then ffqid = 74;
	else if cnccfdid = '8333' then ffqid = 73;
	else if cnccfdid = '8339' then ffqid = 73;
	else if cnccfdid = '8341' then ffqid = 73;
	else if cnccfdid = '8342' then ffqid = 66;
	else if cnccfdid = '8343' then ffqid = 73;
	else if cnccfdid = '8345' then ffqid = 96;
	else if cnccfdid = '8346' then ffqid = 61;
	else if cnccfdid = '8347' then ffqid = 125;
	else if cnccfdid = '8348' then ffqid = 104;
	else if cnccfdid = '8350' then ffqid = 103;
	else if cnccfdid = '8351' then ffqid = 100;
	else if cnccfdid = '8352' then ffqid = 103;
	else if cnccfdid = '8358' then ffqid = 8;
	else if cnccfdid = '8359' then ffqid = 8;
	else if cnccfdid = '8360' then ffqid = 8;
	else if cnccfdid = '8362' then ffqid = 8;
	else if cnccfdid = '8363' then ffqid = 8;
	else if cnccfdid = '8365' then ffqid = 8;
	else if cnccfdid = '8366' then ffqid = 8;
	else if cnccfdid = '8376' then ffqid = 8;
	else if cnccfdid = '8378' then ffqid = 8;
	else if cnccfdid = '8381' then ffqid = 8;
	else if cnccfdid = '8386' then ffqid = 73;
	else if cnccfdid = '8387' then ffqid = 73;
	else if cnccfdid = '8389' then ffqid = 64;
	else if cnccfdid = '8395' then ffqid = 96;
	else if cnccfdid = '8398' then ffqid = 70;
	else if cnccfdid = '8401' then ffqid = 70;
	else if cnccfdid = '8402' then ffqid = 70;
	else if cnccfdid = '8413' then ffqid = 70;
	else if cnccfdid = '8416' then ffqid = 96;
	else if cnccfdid = '8419' then ffqid = 103;
	else if cnccfdid = '8420' then ffqid = 100;
	else if cnccfdid = '8421' then ffqid = 101;
	else if cnccfdid = '8430' then ffqid = 96;
	else if cnccfdid = '8434' then ffqid = 103;
	else if cnccfdid = '8438' then ffqid = 162;
	else if cnccfdid = '8439' then ffqid = 162;
	else if cnccfdid = '8461' then ffqid = 84;
	else if cnccfdid = '8463' then ffqid = 162;
	else if cnccfdid = '8464' then ffqid = 84;
	else if cnccfdid = '8465' then ffqid = 84;
	else if cnccfdid = '8469' then ffqid = 94;
	else if cnccfdid = '8470' then ffqid = 94;
	else if cnccfdid = '8471' then ffqid = 94;
	else if cnccfdid = '8472' then ffqid = 94;
	else if cnccfdid = '8473' then ffqid = 94;
	else if cnccfdid = '8474' then ffqid = 94;
	else if cnccfdid = '8476' then ffqid = 94;
	else if cnccfdid = '8477' then ffqid = 94;
	else if cnccfdid = '8478' then ffqid = 94;
	else if cnccfdid = '8480' then ffqid = 94;
	else if cnccfdid = '8482' then ffqid = 94;
	else if cnccfdid = '8483' then ffqid = 94;
	else if cnccfdid = '8484' then ffqid = 94;
	else if cnccfdid = '8485' then ffqid = 94;
	else if cnccfdid = '8486' then ffqid = 94;
	else if cnccfdid = '8487' then ffqid = 94;
	else if cnccfdid = '8489' then ffqid = 94;
	else if cnccfdid = '8490' then ffqid = 94;
	else if cnccfdid = '8491' then ffqid = 94;
	else if cnccfdid = '8492' then ffqid = 94;
	else if cnccfdid = '8493' then ffqid = 94;
	else if cnccfdid = '8495' then ffqid = 94;
	else if cnccfdid = '8498' then ffqid = 94;
	else if cnccfdid = '8499' then ffqid = 94;
	else if cnccfdid = '8500' then ffqid = 94;
	else if cnccfdid = '8501' then ffqid = 94;
	else if cnccfdid = '8502' then ffqid = 94;
	else if cnccfdid = '8507' then ffqid = 94;
	else if cnccfdid = '8508' then ffqid = 94;
	else if cnccfdid = '8509' then ffqid = 94;
	else if cnccfdid = '8510' then ffqid = 94;
	else if cnccfdid = '8511' then ffqid = 94;
	else if cnccfdid = '8512' then ffqid = 94;
	else if cnccfdid = '8513' then ffqid = 94;
	else if cnccfdid = '8514' then ffqid = 94;
	else if cnccfdid = '8516' then ffqid = 94;
	else if cnccfdid = '8517' then ffqid = 94;
	else if cnccfdid = '8520' then ffqid = 94;
	else if cnccfdid = '8528' then ffqid = 94;
	else if cnccfdid = '8529' then ffqid = 94;
	else if cnccfdid = '8530' then ffqid = 94;
	else if cnccfdid = '8531' then ffqid = 94;
	else if cnccfdid = '8532' then ffqid = 94;
	else if cnccfdid = '8533' then ffqid = 94;
	else if cnccfdid = '8534' then ffqid = 94;
	else if cnccfdid = '8535' then ffqid = 94;
	else if cnccfdid = '8536' then ffqid = 94;
	else if cnccfdid = '8540' then ffqid = 94;
	else if cnccfdid = '8541' then ffqid = 94;
	else if cnccfdid = '8542' then ffqid = 94;
	else if cnccfdid = '8558' then ffqid = 93;
	else if cnccfdid = '8559' then ffqid = 93;
	else if cnccfdid = '8560' then ffqid = 93;
	else if cnccfdid = '8561' then ffqid = 93;
	else if cnccfdid = '8562' then ffqid = 93;
	else if cnccfdid = '8563' then ffqid = 93;
	else if cnccfdid = '8564' then ffqid = 93;
	else if cnccfdid = '8565' then ffqid = 93;
	else if cnccfdid = '8566' then ffqid = 93;
	else if cnccfdid = '8568' then ffqid = 92;
	else if cnccfdid = '8569' then ffqid = 92;
	else if cnccfdid = '8570' then ffqid = 92;
	else if cnccfdid = '8572' then ffqid = 92.1;
	else if cnccfdid = '8573' then ffqid = 92;
	else if cnccfdid = '8576' then ffqid = 93;
	else if cnccfdid = '8578' then ffqid = 93;
	else if cnccfdid = '8579' then ffqid = 93;
	else if cnccfdid = '8580' then ffqid = 74;
	else if cnccfdid = '8582' then ffqid = 74;
	else if cnccfdid = '8586' then ffqid = 68;
	else if cnccfdid = '8587' then ffqid = 68;
	else if cnccfdid = '8588' then ffqid = 67;
	else if cnccfdid = '8589' then ffqid = 67;
	else if cnccfdid = '8591' then ffqid = 90;
	else if cnccfdid = '8592' then ffqid = 44;
	else if cnccfdid = '8596' then ffqid = 90;
	else if cnccfdid = '8597' then ffqid = 70;
	else if cnccfdid = '8598' then ffqid = 90;
	else if cnccfdid = '8599' then ffqid = 70;
	else if cnccfdid = '8601' then ffqid = 63;
	else if cnccfdid = '8602' then ffqid = 89;
	else if cnccfdid = '8603' then ffqid = 96;
	else if cnccfdid = '8604' then ffqid = 91;
	else if cnccfdid = '8605' then ffqid = 63;
	else if cnccfdid = '8606' then ffqid = 70;
	else if cnccfdid = '8607' then ffqid = 65;
	else if cnccfdid = '8609' then ffqid = 73;
	else if cnccfdid = '8610' then ffqid = 67;
	else if cnccfdid = '8612' then ffqid = 73;
	else if cnccfdid = '8613' then ffqid = 73;
	else if cnccfdid = '8617' then ffqid = 73;
	else if cnccfdid = '8618' then ffqid = 73;
	else if cnccfdid = '8623' then ffqid = 96;
	else if cnccfdid = '8624' then ffqid = 160;
	else if cnccfdid = '8625' then ffqid = 126;
	else if cnccfdid = '8627' then ffqid = 160;
	else if cnccfdid = '8633' then ffqid = 8;
	else if cnccfdid = '8634' then ffqid = 8;
	else if cnccfdid = '8635' then ffqid = 103;
	else if cnccfdid = '8636' then ffqid = 100;
	else if cnccfdid = '8638' then ffqid = 101;
	else if cnccfdid = '8639' then ffqid = 8;
	else if cnccfdid = '8644' then ffqid = 125;
	else if cnccfdid = '8645' then ffqid = 8;
	else if cnccfdid = '8646' then ffqid = 8;
	else if cnccfdid = '8647' then ffqid = 8;
	else if cnccfdid = '8663' then ffqid = 74;
	else if cnccfdid = '8668' then ffqid = 66;
	else if cnccfdid = '8670' then ffqid = 96;
	else if cnccfdid = '8671' then ffqid = 8;
	else if cnccfdid = '8672' then ffqid = 72;
	else if cnccfdid = '8673' then ffqid = 73;
	else if cnccfdid = '8674' then ffqid = 96;
	else if cnccfdid = '8676' then ffqid = 100;
	else if cnccfdid = '8687' then ffqid = 85;
	else if cnccfdid = '8689' then ffqid = 85;
	else if cnccfdid = '8691' then ffqid = 85;
	else if cnccfdid = '8695' then ffqid = 85;
	else if cnccfdid = '8697' then ffqid = 87;
	else if cnccfdid = '8699' then ffqid = 87;
	else if cnccfdid = '8701' then ffqid = 87;
	else if cnccfdid = '8709' then ffqid = 87;
	else if cnccfdid = '8711' then ffqid = 87;
	else if cnccfdid = '8712' then ffqid = 87;
	else if cnccfdid = '8715' then ffqid = 87;
	else if cnccfdid = '8721' then ffqid = 85;
	else if cnccfdid = '8723' then ffqid = 85;
	else if cnccfdid = '8725' then ffqid = 86;
	else if cnccfdid = '8727' then ffqid = 85;
	else if cnccfdid = '8732' then ffqid = 85;
	else if cnccfdid = '8737' then ffqid = 85;
	else if cnccfdid = '8739' then ffqid = 85;
	else if cnccfdid = '8741' then ffqid = 85;
	else if cnccfdid = '8743' then ffqid = 85;
	else if cnccfdid = '8747' then ffqid = 87;
	else if cnccfdid = '8749' then ffqid = 85;
	else if cnccfdid = '8751' then ffqid = 85;
	else if cnccfdid = '8757' then ffqid = 87;
	else if cnccfdid = '8758' then ffqid = 85;
	else if cnccfdid = '8760' then ffqid = 85;
	else if cnccfdid = '8762' then ffqid = 85;
	else if cnccfdid = '8764' then ffqid = 86;
	else if cnccfdid = '8766' then ffqid = 85;
	else if cnccfdid = '8768' then ffqid = 86;
	else if cnccfdid = '8770' then ffqid = 85;
	else if cnccfdid = '8774' then ffqid = 40;
	else if cnccfdid = '8787' then ffqid = 85;
	else if cnccfdid = '8789' then ffqid = 85;
	else if cnccfdid = '8794' then ffqid = 93;
	else if cnccfdid = '8796' then ffqid = 74;
	else if cnccfdid = '8798' then ffqid = 93;
	else if cnccfdid = '8800' then ffqid = 93;
	else if cnccfdid = '8821' then ffqid = 141;
	else if cnccfdid = '8822' then ffqid = 162;
	else if cnccfdid = '8829' then ffqid = 84;
	else if cnccfdid = '8832' then ffqid = 92;
	else if cnccfdid = '8833' then ffqid = 92;
	else if cnccfdid = '8834' then ffqid = 92;
	else if cnccfdid = '8835' then ffqid = 84;
	else if cnccfdid = '8836' then ffqid = 84;
	else if cnccfdid = '8839' then ffqid = 84;
	else if cnccfdid = '8843' then ffqid = 48;
	else if cnccfdid = '8845' then ffqid = 89;
	else if cnccfdid = '8846' then ffqid = 89;
	else if cnccfdid = '8847' then ffqid = 89;
	else if cnccfdid = '8848' then ffqid = 89;
	else if cnccfdid = '8849' then ffqid = 90;
	else if cnccfdid = '8850' then ffqid = 90;
	else if cnccfdid = '8851' then ffqid = 90;
	else if cnccfdid = '8852' then ffqid = 90;
	else if cnccfdid = '8855' then ffqid = 123;
	else if cnccfdid = '8856' then ffqid = 123;
	else if cnccfdid = '8857' then ffqid = 131;
	else if cnccfdid = '8858' then ffqid = 123;
	else if cnccfdid = '8859' then ffqid = 123;
	else if cnccfdid = '8861' then ffqid = 123;
	else if cnccfdid = '8862' then ffqid = 123;
	else if cnccfdid = '8863' then ffqid = 90;
	else if cnccfdid = '8864' then ffqid = 87;
	else if cnccfdid = '8865' then ffqid = 85;
	else if cnccfdid = '8866' then ffqid = 89;
	else if cnccfdid = '8867' then ffqid = 89;
	else if cnccfdid = '8868' then ffqid = 89;
	else if cnccfdid = '8870' then ffqid = 85;
	else if cnccfdid = '8871' then ffqid = 132;
	else if cnccfdid = '8874' then ffqid = 132;
	else if cnccfdid = '8875' then ffqid = 132;
	else if cnccfdid = '8876' then ffqid = 132;
	else if cnccfdid = '8877' then ffqid = 132;
	else if cnccfdid = '8878' then ffqid = 132;
	else if cnccfdid = '8879' then ffqid = 132;
	else if cnccfdid = '8880' then ffqid = 132;
	else if cnccfdid = '8881' then ffqid = 132;
	else if cnccfdid = '8882' then ffqid = 132;
	else if cnccfdid = '8890' then ffqid = 132;
	else if cnccfdid = '8894' then ffqid = 132;
	else if cnccfdid = '8897' then ffqid = 87;
	else if cnccfdid = '8899' then ffqid = 162;
	else if cnccfdid = '8902' then ffqid = 131;
	else if cnccfdid = '8903' then ffqid = 131;
	else if cnccfdid = '8904' then ffqid = 131;
	else if cnccfdid = '8905' then ffqid = 16;
	else if cnccfdid = '8906' then ffqid = 131;
	else if cnccfdid = '8907' then ffqid = 131;
	else if cnccfdid = '8908' then ffqid = 131;
	else if cnccfdid = '8909' then ffqid = 131;
	else if cnccfdid = '8910' then ffqid = 91;
	else if cnccfdid = '8911' then ffqid = 131;
	else if cnccfdid = '8912' then ffqid = 131;
	else if cnccfdid = '8913' then ffqid = 131;
	else if cnccfdid = '8915' then ffqid = 131;
	else if cnccfdid = '8916' then ffqid = 131;
	else if cnccfdid = '8917' then ffqid = 131;
	else if cnccfdid = '8918' then ffqid = 131;
	else if cnccfdid = '8920' then ffqid = 131;
	else if cnccfdid = '8921' then ffqid = 123;
	else if cnccfdid = '8922' then ffqid = 123;
	else if cnccfdid = '8923' then ffqid = 123;
	else if cnccfdid = '8924' then ffqid = 123;
	else if cnccfdid = '8925' then ffqid = 123;
	else if cnccfdid = '8926' then ffqid = 123;
	else if cnccfdid = '8937' then ffqid = 123;
	else if cnccfdid = '8939' then ffqid = 123;
	else if cnccfdid = '8940' then ffqid = 123;
	else if cnccfdid = '8941' then ffqid = 123;
	else if cnccfdid = '8948' then ffqid = 131;
	else if cnccfdid = '8950' then ffqid = 85;
	else if cnccfdid = '8951' then ffqid = 85;
	else if cnccfdid = '8952' then ffqid = 162;
	else if cnccfdid = '8953' then ffqid = 85;
	else if cnccfdid = '8957' then ffqid = 88;
	else if cnccfdid = '8958' then ffqid = 88;
	else if cnccfdid = '8959' then ffqid = 88;
	else if cnccfdid = '8961' then ffqid = 90;
	else if cnccfdid = '8962' then ffqid = 90;
	else if cnccfdid = '8963' then ffqid = 90;
	else if cnccfdid = '8964' then ffqid = 90;
	else if cnccfdid = '8965' then ffqid = 90;
	else if cnccfdid = '8966' then ffqid = 90;
	else if cnccfdid = '8967' then ffqid = 89;
	else if cnccfdid = '8968' then ffqid = 89;
	else if cnccfdid = '8969' then ffqid = 89;
	else if cnccfdid = '8970' then ffqid = 89;
	else if cnccfdid = '8972' then ffqid = 89;
	else if cnccfdid = '8977' then ffqid = 90;
	else if cnccfdid = '8982' then ffqid = 90;
	else if cnccfdid = '8983' then ffqid = 90;
	else if cnccfdid = '8985' then ffqid = 90;
	else if cnccfdid = '8986' then ffqid = 85;
	else if cnccfdid = '8987' then ffqid = 91;
	else if cnccfdid = '8988' then ffqid = 91;
	else if cnccfdid = '8991' then ffqid = 91;
	else if cnccfdid = '8992' then ffqid = 91;
	else if cnccfdid = '9008' then ffqid = 91;
	else if cnccfdid = '9009' then ffqid = 91;
	else if cnccfdid = '9012' then ffqid = 91;
	else if cnccfdid = '9013' then ffqid = 90;
	else if cnccfdid = '9014' then ffqid = 87;
	else if cnccfdid = '9015' then ffqid = 85;
	else if cnccfdid = '9016' then ffqid = 87;
	else if cnccfdid = '9017' then ffqid = 90;
	else if cnccfdid = '9018' then ffqid = 85;
	else if cnccfdid = '9019' then ffqid = 85;
	else if cnccfdid = '9020' then ffqid = 89;
	else if cnccfdid = '9021' then ffqid = 89;
	else if cnccfdid = '9023' then ffqid = 89;
	else if cnccfdid = '9024' then ffqid = 87;
	else if cnccfdid = '9027' then ffqid = 78;
	else if cnccfdid = '9041' then ffqid = 80;
	else if cnccfdid = '9053' then ffqid = 81;
	else if cnccfdid = '9055' then ffqid = 81;
	else if cnccfdid = '9057' then ffqid = 81;
	else if cnccfdid = '9061' then ffqid = 80;
	else if cnccfdid = '9063' then ffqid = 80;
	else if cnccfdid = '9064' then ffqid = 80;
	else if cnccfdid = '9079' then ffqid = 81;
	else if cnccfdid = '9086' then ffqid = 81;
	else if cnccfdid = '9087' then ffqid = 81.1;
	else if cnccfdid = '9092' then ffqid = 79;
	else if cnccfdid = '9093' then ffqid = 79;
	else if cnccfdid = '9094' then ffqid = 79;
	else if cnccfdid = '9096' then ffqid = 79;
	else if cnccfdid = '9097' then ffqid = 81;
	else if cnccfdid = '9099' then ffqid = 81;
	else if cnccfdid = '9100' then ffqid = 81;
	else if cnccfdid = '9101' then ffqid = 81.1;
	else if cnccfdid = '9102' then ffqid = 81.1;
	else if cnccfdid = '9103' then ffqid = 81.1;
	else if cnccfdid = '9104' then ffqid = 81.1;
	else if cnccfdid = '9105' then ffqid = 81.1;
	else if cnccfdid = '9106' then ffqid = 81.1;
	else if cnccfdid = '9107' then ffqid = 81.1;
	else if cnccfdid = '9108' then ffqid = 81.1;
	else if cnccfdid = '9109' then ffqid = 48;
	else if cnccfdid = '9110' then ffqid = 81;
	else if cnccfdid = '9111' then ffqid = 81;
	else if cnccfdid = '9112' then ffqid = 81.1;
	else if cnccfdid = '9116' then ffqid = 81;
	else if cnccfdid = '9123' then ffqid = 80;
	else if cnccfdid = '9127' then ffqid = 81;
	else if cnccfdid = '9134' then ffqid = 81.1;
	else if cnccfdid = '9143' then ffqid = 81;
	else if cnccfdid = '9148' then ffqid = 76.2;
	else if cnccfdid = '9156' then ffqid = 81;
	else if cnccfdid = '9157' then ffqid = 81;
	else if cnccfdid = '9160' then ffqid = 81;
	else if cnccfdid = '9163' then ffqid = 81;
	else if cnccfdid = '9166' then ffqid = 81;
	else if cnccfdid = '9168' then ffqid = 81;
	else if cnccfdid = '9169' then ffqid = 81;
	else if cnccfdid = '9170' then ffqid = 81;
	else if cnccfdid = '9178' then ffqid = 81;
	else if cnccfdid = '9182' then ffqid = 81;
	else if cnccfdid = '9183' then ffqid = 81;
	else if cnccfdid = '9185' then ffqid = 79;
	else if cnccfdid = '9191' then ffqid = 80;
	else if cnccfdid = '9197' then ffqid = 80;
	else if cnccfdid = '9199' then ffqid = 80;
	else if cnccfdid = '9200' then ffqid = 80;
	else if cnccfdid = '9203' then ffqid = 80;
	else if cnccfdid = '9205' then ffqid = 80;
	else if cnccfdid = '9207' then ffqid = 81;
	else if cnccfdid = '9208' then ffqid = 81;
	else if cnccfdid = '9209' then ffqid = 81;
	else if cnccfdid = '9214' then ffqid = 81;
	else if cnccfdid = '9219' then ffqid = 79;
	else if cnccfdid = '9220' then ffqid = 79;
	else if cnccfdid = '9226' then ffqid = 81.1;
	else if cnccfdid = '9227' then ffqid = 81.1;
	else if cnccfdid = '9232' then ffqid = 81;
	else if cnccfdid = '9233' then ffqid = 79;
	else if cnccfdid = '9235' then ffqid = 79;
	else if cnccfdid = '9236' then ffqid = 79;
	else if cnccfdid = '9237' then ffqid = 79;
	else if cnccfdid = '9238' then ffqid = 79;
	else if cnccfdid = '9239' then ffqid = 79;
	else if cnccfdid = '9243' then ffqid = 82;
	else if cnccfdid = '9244' then ffqid = 82;
	else if cnccfdid = '9246' then ffqid = 88;
	else if cnccfdid = '9263' then ffqid = 98;
	else if cnccfdid = '9266' then ffqid = 98;
	else if cnccfdid = '9267' then ffqid = 98;
	else if cnccfdid = '9269' then ffqid = 98;
	else if cnccfdid = '9272' then ffqid = 98;
	else if cnccfdid = '9275' then ffqid = 98;
	else if cnccfdid = '9276' then ffqid = 98;
	else if cnccfdid = '9278' then ffqid = 98;
	else if cnccfdid = '9290' then ffqid = 133;
	else if cnccfdid = '9291' then ffqid = 133;
	else if cnccfdid = '9311' then ffqid = 128;
	else if cnccfdid = '9316' then ffqid = 75;
	else if cnccfdid = '9317' then ffqid = 98;
	else if cnccfdid = '9318' then ffqid = 136;
	else if cnccfdid = '9319' then ffqid = 136;
	else if cnccfdid = '9320' then ffqid = 136;
	else if cnccfdid = '9321' then ffqid = 136;
	else if cnccfdid = '9322' then ffqid = 136;
	else if cnccfdid = '9324' then ffqid = 136;
	else if cnccfdid = '9325' then ffqid = 136;
	else if cnccfdid = '9326' then ffqid = 136;
	else if cnccfdid = '9327' then ffqid = 136;
	else if cnccfdid = '9328' then ffqid = 136;
	else if cnccfdid = '9329' then ffqid = 136;
	else if cnccfdid = '9354' then ffqid = 160;
	else if cnccfdid = '9365' then ffqid = 104;
	else if cnccfdid = '9367' then ffqid = 104;
	else if cnccfdid = '9369' then ffqid = 160;
	else if cnccfdid = '9371' then ffqid = 160;
	else if cnccfdid = '9372' then ffqid = 89;
	else if cnccfdid = '9373' then ffqid = 89;
	else if cnccfdid = '9374' then ffqid = 89;
	else if cnccfdid = '9377' then ffqid = 89;
	else if cnccfdid = '9378' then ffqid = 89;
	else if cnccfdid = '9379' then ffqid = 89;
	else if cnccfdid = '9380' then ffqid = 73;
	else if cnccfdid = '9381' then ffqid = 89;
	else if cnccfdid = '9382' then ffqid = 85;
	else if cnccfdid = '9383' then ffqid = 89;
	else if cnccfdid = '9384' then ffqid = 89;
	else if cnccfdid = '9385' then ffqid = 89;
	else if cnccfdid = '9386' then ffqid = 89;
	else if cnccfdid = '9387' then ffqid = 89;
	else if cnccfdid = '9388' then ffqid = 89;
	else if cnccfdid = '9389' then ffqid = 89;
	else if cnccfdid = '9390' then ffqid = 89;
	else if cnccfdid = '9391' then ffqid = 89;
	else if cnccfdid = '9392' then ffqid = 131;
	else if cnccfdid = '9415' then ffqid = 81;
	else if cnccfdid = '9416' then ffqid = 81;
	else if cnccfdid = '9417' then ffqid = 81;
	else if cnccfdid = '9418' then ffqid = 81;
	else if cnccfdid = '9420' then ffqid = 81;
	else if cnccfdid = '9424' then ffqid = 81;
	else if cnccfdid = '9427' then ffqid = 81;
	else if cnccfdid = '9430' then ffqid = 79;
	else if cnccfdid = '9432' then ffqid = 80;
	else if cnccfdid = '9436' then ffqid = 81;
	else if cnccfdid = '9438' then ffqid = 81;
	else if cnccfdid = '9444' then ffqid = 80;
	else if cnccfdid = '9445' then ffqid = 80;
	else if cnccfdid = '9446' then ffqid = 80;
	else if cnccfdid = '9447' then ffqid = 80;
	else if cnccfdid = '9448' then ffqid = 80;
	else if cnccfdid = '9449' then ffqid = 80;
	else if cnccfdid = '9450' then ffqid = 80;
	else if cnccfdid = '9451' then ffqid = 80;
	else if cnccfdid = '9452' then ffqid = 80;
	else if cnccfdid = '9453' then ffqid = 80;
	else if cnccfdid = '9455' then ffqid = 80;
	else if cnccfdid = '9459' then ffqid = 80;
	else if cnccfdid = '9460' then ffqid = 80;
	else if cnccfdid = '9461' then ffqid = 80;
	else if cnccfdid = '9462' then ffqid = 80;
	else if cnccfdid = '9467' then ffqid = 79;
	else if cnccfdid = '9468' then ffqid = 89;
	else if cnccfdid = '9469' then ffqid = 89;
	else if cnccfdid = '9470' then ffqid = 132;
	else if cnccfdid = '9471' then ffqid = 89;
	else if cnccfdid = '9473' then ffqid = 89;
	else if cnccfdid = '9475' then ffqid = 90;
	else if cnccfdid = '9477' then ffqid = 126.1;
	else if cnccfdid = '9479' then ffqid = 160;
	else if cnccfdid = '9481' then ffqid = 85;
	else if cnccfdid = '9482' then ffqid = 95;
	else if cnccfdid = '9483' then ffqid = 131;
	else if cnccfdid = '9485' then ffqid = 85;
	else if cnccfdid = '9487' then ffqid = 95;
	else if cnccfdid = '9488' then ffqid = 95;
	else if cnccfdid = '9489' then ffqid = 95;
	else if cnccfdid = '9490' then ffqid = 95;
	else if cnccfdid = '9492' then ffqid = 91;
	else if cnccfdid = '9494' then ffqid = 91;
	else if cnccfdid = '9495' then ffqid = 91;
	else if cnccfdid = '9514' then ffqid = 132;
	else if cnccfdid = '9515' then ffqid = 85;
	else if cnccfdid = '9516' then ffqid = 85;
	else if cnccfdid = '9517' then ffqid = 85;
	else if cnccfdid = '9518' then ffqid = 85;
	else if cnccfdid = '9541' then ffqid = 70;
	else if cnccfdid = '9543' then ffqid = 70;
	else if cnccfdid = '9548' then ffqid = 70;
	else if cnccfdid = '9551' then ffqid = 71;
	else if cnccfdid = '9552' then ffqid = 71;
	else if cnccfdid = '9556' then ffqid = 75;
	else if cnccfdid = '9557' then ffqid = 71;
	else if cnccfdid = '9579' then ffqid = 70;
	else if cnccfdid = '9582' then ffqid = 81;
	else if cnccfdid = '9585' then ffqid = 81;
	else if cnccfdid = '9586' then ffqid = 81;
	else if cnccfdid = '9587' then ffqid = 81;
	else if cnccfdid = '9595' then ffqid = 79;
	else if cnccfdid = '9596' then ffqid = 79;
	else if cnccfdid = '9601' then ffqid = 79;
	else if cnccfdid = '9602' then ffqid = 81;
	else if cnccfdid = '9603' then ffqid = 80;
	else if cnccfdid = '9604' then ffqid = 81;
	else if cnccfdid = '9605' then ffqid = 81.1;
	else if cnccfdid = '9607' then ffqid = 74;
	else if cnccfdid = '9613' then ffqid = 81;
	else if cnccfdid = '9619' then ffqid = 80;
	else if cnccfdid = '9621' then ffqid = 81;
	else if cnccfdid = '9623' then ffqid = 80;
	else if cnccfdid = '9624' then ffqid = 81;
	else if cnccfdid = '9626' then ffqid = 81;
	else if cnccfdid = '9632' then ffqid = 80;
	else if cnccfdid = '9633' then ffqid = 80;
	else if cnccfdid = '9636' then ffqid = 80;
	else if cnccfdid = '9638' then ffqid = 80;
	else if cnccfdid = '9639' then ffqid = 80;
	else if cnccfdid = '9640' then ffqid = 80;
	else if cnccfdid = '9641' then ffqid = 80;
	else if cnccfdid = '9642' then ffqid = 80;
	else if cnccfdid = '9644' then ffqid = 80;
	else if cnccfdid = '9645' then ffqid = 80;
	else if cnccfdid = '9646' then ffqid = 77;
	else if cnccfdid = '9647' then ffqid = 77;
	else if cnccfdid = '9654' then ffqid = 77;
	else if cnccfdid = '9655' then ffqid = 77;
	else if cnccfdid = '9656' then ffqid = 77;
	else if cnccfdid = '9658' then ffqid = 77;
	else if cnccfdid = '9660' then ffqid = 77;
	else if cnccfdid = '9663' then ffqid = 77;
	else if cnccfdid = '9668' then ffqid = 80;
	else if cnccfdid = '9674' then ffqid = 81;
	else if cnccfdid = '9678' then ffqid = 81;
	else if cnccfdid = '9681' then ffqid = 81;
	else if cnccfdid = '9682' then ffqid = 81;
	else if cnccfdid = '9683' then ffqid = 81;
	else if cnccfdid = '9686' then ffqid = 81;
	else if cnccfdid = '9687' then ffqid = 81;
	else if cnccfdid = '9689' then ffqid = 80;
	else if cnccfdid = '9704' then ffqid = 75;
	else if cnccfdid = '9714' then ffqid = 74;
	else if cnccfdid = '9722' then ffqid = 75;
	else if cnccfdid = '9723' then ffqid = 76.2;
	else if cnccfdid = '9725' then ffqid = 64;
	else if cnccfdid = '9730' then ffqid = 64;
	else if cnccfdid = '9734' then ffqid = 65;
	else if cnccfdid = '9737' then ffqid = 40;
	else if cnccfdid = '9741' then ffqid = 64;
	else if cnccfdid = '9744' then ffqid = 64;
	else if cnccfdid = '9745' then ffqid = 71;
	else if cnccfdid = '9746' then ffqid = 64;
	else if cnccfdid = '9748' then ffqid = 71;
	else if cnccfdid = '9762' then ffqid = 71;
	else if cnccfdid = '9764' then ffqid = 71;
	else if cnccfdid = '9780' then ffqid = 155;
	else if cnccfdid = '9800' then ffqid = 71;
	else if cnccfdid = '9810' then ffqid = 71;
	else if cnccfdid = '9811' then ffqid = 71;
	else if cnccfdid = '9812' then ffqid = 71;
	else if cnccfdid = '9813' then ffqid = 71;
	else if cnccfdid = '9814' then ffqid = 71;
	else if cnccfdid = '9815' then ffqid = 40;
	else if cnccfdid = '9816' then ffqid = 65;
	else if cnccfdid = '9818' then ffqid = 71;
	else if cnccfdid = '9819' then ffqid = 71;
	else if cnccfdid = '9822' then ffqid = 71;
	else if cnccfdid = '9823' then ffqid = 71;
	else if cnccfdid = '9824' then ffqid = 71;
	else if cnccfdid = '9825' then ffqid = 71;
	else if cnccfdid = '9830' then ffqid = 71;
	else if cnccfdid = '9834' then ffqid = 70;
	else if cnccfdid = '9835' then ffqid = 71;
	else if cnccfdid = '9837' then ffqid = 71;
	else if cnccfdid = '9839' then ffqid = 71;
	else if cnccfdid = '9840' then ffqid = 71;
	else if cnccfdid = '9841' then ffqid = 71;
	else if cnccfdid = '9850' then ffqid = 71;
	else if cnccfdid = '9855' then ffqid = 71;
	else if cnccfdid = '9856' then ffqid = 71;
	else if cnccfdid = '9858' then ffqid = 71;
	else if cnccfdid = '9859' then ffqid = 71;
	else if cnccfdid = '9928' then ffqid = 142;
	else if cnccfdid = '9929' then ffqid = 142;
	else if cnccfdid = '9931' then ffqid = 39;
	else if cnccfdid = '9932' then ffqid = 39;
	else if cnccfdid = '9933' then ffqid = 39;
	else if cnccfdid = '9934' then ffqid = 39;
	else if cnccfdid = '9936' then ffqid = 40;
	else if cnccfdid = '9939' then ffqid = 39;
	else if cnccfdid = '9942' then ffqid = 74;
	else if cnccfdid = '9947' then ffqid = 74;
	else if cnccfdid = '9952' then ffqid = 74;
	else if cnccfdid = '9959' then ffqid = 142;
	else if cnccfdid = '9961' then ffqid = 49;
	else if cnccfdid = '9967' then ffqid = 142;
	else if cnccfdid = '9968' then ffqid = 49;
	else if cnccfdid = '9969' then ffqid = 61.2;
	else if cnccfdid = '9970' then ffqid = 142;
	else if cnccfdid = '9978' then ffqid = 71;
	else if cnccfdid = '10016' then ffqid = 142;
	else if cnccfdid = '10020' then ffqid = 142;
	else if cnccfdid = '10021' then ffqid = 142;
	else if cnccfdid = '10023' then ffqid = 16;
	else if cnccfdid = '10031' then ffqid = 142;
	else if cnccfdid = '10035' then ffqid = 142;
	else if cnccfdid = '10036' then ffqid = 142;
	else if cnccfdid = '10070' then ffqid = 142;
	else if cnccfdid = '10071' then ffqid = 142;
	else if cnccfdid = '10074' then ffqid = 142;
	else if cnccfdid = '10077' then ffqid = 142;
	else if cnccfdid = '10079' then ffqid = 142;
	else if cnccfdid = '10080' then ffqid = 142;
	else if cnccfdid = '10085' then ffqid = 142;
	else if cnccfdid = '10105' then ffqid = 142;
	else if cnccfdid = '10107' then ffqid = 49;
	else if cnccfdid = '10109' then ffqid = 142;
	else if cnccfdid = '10113' then ffqid = 49;
	else if cnccfdid = '10122' then ffqid = 121;
	else if cnccfdid = '10123' then ffqid = 121;
	else if cnccfdid = '10125' then ffqid = 121;
	else if cnccfdid = '10126' then ffqid = 121;
	else if cnccfdid = '10127' then ffqid = 121;
	else if cnccfdid = '10128' then ffqid = 121;
	else if cnccfdid = '10129' then ffqid = 121;
	else if cnccfdid = '10130' then ffqid = 121;
	else if cnccfdid = '10132' then ffqid = 121;
	else if cnccfdid = '10133' then ffqid = 121;
	else if cnccfdid = '10135' then ffqid = 121;
	else if cnccfdid = '10136' then ffqid = 121;
	else if cnccfdid = '10137' then ffqid = 121;
	else if cnccfdid = '10138' then ffqid = 122;
	else if cnccfdid = '10139' then ffqid = 121;
	else if cnccfdid = '10140' then ffqid = 121;
	else if cnccfdid = '10143' then ffqid = 121;
	else if cnccfdid = '10157' then ffqid = 74;
	else if cnccfdid = '10158' then ffqid = 74;
	else if cnccfdid = '10169' then ffqid = 142;
	else if cnccfdid = '10170' then ffqid = 39;
	else if cnccfdid = '10171' then ffqid = 39;
	else if cnccfdid = '10172' then ffqid = 39;
	else if cnccfdid = '10173' then ffqid = 39;
	else if cnccfdid = '10178' then ffqid = 49;
	else if cnccfdid = '10180' then ffqid = 49;
	else if cnccfdid = '10182' then ffqid = 49;
	else if cnccfdid = '10183' then ffqid = 49;
	else if cnccfdid = '10184' then ffqid = 49;
	else if cnccfdid = '10189' then ffqid = 49;
	else if cnccfdid = '10190' then ffqid = 142;
	else if cnccfdid = '10193' then ffqid = 142;
	else if cnccfdid = '10196' then ffqid = 142;
	else if cnccfdid = '10197' then ffqid = 142;
	else if cnccfdid = '10203' then ffqid = 49;
	else if cnccfdid = '10211' then ffqid = 76.1;
	else if cnccfdid = '10215' then ffqid = 76.1;
	else if cnccfdid = '10216' then ffqid = 76.1;
	else if cnccfdid = '10218' then ffqid = 41;
	else if cnccfdid = '10227' then ffqid = 41;
	else if cnccfdid = '10228' then ffqid = 49;
	else if cnccfdid = '10235' then ffqid = 142;
	else if cnccfdid = '10236' then ffqid = 142;
	else if cnccfdid = '10239' then ffqid = 94;
	else if cnccfdid = '10245' then ffqid = 142;
	else if cnccfdid = '10251' then ffqid = 79;
	else if cnccfdid = '10252' then ffqid = 49;
	else if cnccfdid = '10253' then ffqid = 41;
	else if cnccfdid = '10257' then ffqid = 41;
	else if cnccfdid = '10259' then ffqid = 41;
	else if cnccfdid = '10260' then ffqid = 41;
	else if cnccfdid = '10261' then ffqid = 41;
	else if cnccfdid = '10263' then ffqid = 142;
	else if cnccfdid = '10269' then ffqid = 142;
	else if cnccfdid = '10272' then ffqid = 142;
	else if cnccfdid = '10273' then ffqid = 142;
	else if cnccfdid = '10276' then ffqid = 142;
	else if cnccfdid = '10282' then ffqid = 142;
	else if cnccfdid = '10283' then ffqid = 142;
	else if cnccfdid = '10294' then ffqid = 49;
	else if cnccfdid = '10308' then ffqid = 49;
	else if cnccfdid = '10309' then ffqid = 74;
	else if cnccfdid = '10310' then ffqid = 74;
	else if cnccfdid = '10314' then ffqid = 74;
	else if cnccfdid = '10315' then ffqid = 74;
	else if cnccfdid = '10322' then ffqid = 49;
	else if cnccfdid = '10323' then ffqid = 49;
	else if cnccfdid = '10327' then ffqid = 49;
	else if cnccfdid = '10328' then ffqid = 49;
	else if cnccfdid = '10334' then ffqid = 142;
	else if cnccfdid = '10336' then ffqid = 162;
	else if cnccfdid = '10337' then ffqid = 74;
	else if cnccfdid = '10338' then ffqid = 142;
	else if cnccfdid = '10339' then ffqid = 76.1;
	else if cnccfdid = '10340' then ffqid = 142;
	else if cnccfdid = '10363' then ffqid = 88;
	else if cnccfdid = '10364' then ffqid = 133;
	else if cnccfdid = '10365' then ffqid = 121;
	else if cnccfdid = '10367' then ffqid = 121;
	else if cnccfdid = '10371' then ffqid = 121;
	else if cnccfdid = '10372' then ffqid = 122;
	else if cnccfdid = '10375' then ffqid = 121;
	else if cnccfdid = '10376' then ffqid = 121;
	else if cnccfdid = '10399' then ffqid = 82;
	else if cnccfdid = '10409' then ffqid = 121;
	else if cnccfdid = '10411' then ffqid = 121;
	else if cnccfdid = '10414' then ffqid = 121;
	else if cnccfdid = '10419' then ffqid = 121;
	else if cnccfdid = '10420' then ffqid = 122;
	else if cnccfdid = '10421' then ffqid = 121;
	else if cnccfdid = '10422' then ffqid = 121;
	else if cnccfdid = '10425' then ffqid = 121;
	else if cnccfdid = '10428' then ffqid = 121;
	else if cnccfdid = '10429' then ffqid = 73;
	else if cnccfdid = '10434' then ffqid = 84;
	else if cnccfdid = '10444' then ffqid = 84;
	else if cnccfdid = '10447' then ffqid = 84;
	else if cnccfdid = '10458' then ffqid = 84;
	else if cnccfdid = '10466' then ffqid = 84;
	else if cnccfdid = '10473' then ffqid = 84;
	else if cnccfdid = '10481' then ffqid = 163;
	else if cnccfdid = '10489' then ffqid = 163;
	else if cnccfdid = '10496' then ffqid = 163;
	else if cnccfdid = '10503' then ffqid = 163;
	else if cnccfdid = '10504' then ffqid = 163;
	else if cnccfdid = '10507' then ffqid = 163;
	else if cnccfdid = '10510' then ffqid = 163;
	else if cnccfdid = '10513' then ffqid = 163;
	else if cnccfdid = '10515' then ffqid = 84;
	else if cnccfdid = '10547' then ffqid = 140;
	else if cnccfdid = '10556' then ffqid = 83;
	else if cnccfdid = '10563' then ffqid = 83;
	else if cnccfdid = '10570' then ffqid = 83;
	else if cnccfdid = '10579' then ffqid = 84;
	else if cnccfdid = '10594' then ffqid = 84;
	else if cnccfdid = '10617' then ffqid = 88;
	else if cnccfdid = '10619' then ffqid = 88;
	else if cnccfdid = '10620' then ffqid = 88;
	else if cnccfdid = '10621' then ffqid = 88;
	else if cnccfdid = '10622' then ffqid = 88;
	else if cnccfdid = '10630' then ffqid = 88;
	else if cnccfdid = '10631' then ffqid = 88;
	else if cnccfdid = '10632' then ffqid = 88;
	else if cnccfdid = '10633' then ffqid = 88;
	else if cnccfdid = '10634' then ffqid = 88;
	else if cnccfdid = '10635' then ffqid = 88;
	else if cnccfdid = '10639' then ffqid = 88;
	else if cnccfdid = '10647' then ffqid = 74;
	else if cnccfdid = '10650' then ffqid = 175;
	else if cnccfdid = '10651' then ffqid = 33.1;
	else if cnccfdid = '10652' then ffqid = 33.1;
	else if cnccfdid = '10655' then ffqid = 119;
	else if cnccfdid = '10658' then ffqid = 16.2;
	else if cnccfdid = '10659' then ffqid = 84;
	else if cnccfdid = '10660' then ffqid = 84;
	else if cnccfdid = '10661' then ffqid = 140;
	else if cnccfdid = '10662' then ffqid = 84;
	else if cnccfdid = '10663' then ffqid = 84;
	else if cnccfdid = '10664' then ffqid = 163;
	else if cnccfdid = '10691' then ffqid = 74;
	else if cnccfdid = '10692' then ffqid = 74;
	else if cnccfdid = '10696' then ffqid = 74;
	else if cnccfdid = '10697' then ffqid = 74;
	else if cnccfdid = '10699' then ffqid = 74;
	else if cnccfdid = '10700' then ffqid = 82;
	else if cnccfdid = '10701' then ffqid = 52;
	else if cnccfdid = '10707' then ffqid = 39;
	else if cnccfdid = '10710' then ffqid = 39;
	else if cnccfdid = '10711' then ffqid = 39;
	else if cnccfdid = '10712' then ffqid = 11;
	else if cnccfdid = '10715' then ffqid = 13;
	else if cnccfdid = '10718' then ffqid = 12;
	else if cnccfdid = '10719' then ffqid = 12;
	else if cnccfdid = '10721' then ffqid = 12;
	else if cnccfdid = '10723' then ffqid = 13;
	else if cnccfdid = '10724' then ffqid = 12;
	else if cnccfdid = '10765' then ffqid = 12;
	else if cnccfdid = '10775' then ffqid = 12;
	else if cnccfdid = '10784' then ffqid = 163;
	else if cnccfdid = '10786' then ffqid = 162;
	else if cnccfdid = '10787' then ffqid = 163;
	else if cnccfdid = '10788' then ffqid = 162;
	else if cnccfdid = '10792' then ffqid = 148;
	else if cnccfdid = '10800' then ffqid = 12;
	else if cnccfdid = '10802' then ffqid = 17;
	else if cnccfdid = '10803' then ffqid = 33.1;
	else if cnccfdid = '10805' then ffqid = 12;
	else if cnccfdid = '10817' then ffqid = 70;
	else if cnccfdid = '10818' then ffqid = 74;
	else if cnccfdid = '10819' then ffqid = 66;
	else if cnccfdid = '10820' then ffqid = 74;
	else if cnccfdid = '10821' then ffqid = 74;
	else if cnccfdid = '10826' then ffqid = 73;
	else if cnccfdid = '10827' then ffqid = 73;
	else if cnccfdid = '10829' then ffqid = 73;
	else if cnccfdid = '10832' then ffqid = 73;
	else if cnccfdid = '10838' then ffqid = 73;
	else if cnccfdid = '10841' then ffqid = 73;
	else if cnccfdid = '10842' then ffqid = 73;
	else if cnccfdid = '10843' then ffqid = 73;
	else if cnccfdid = '10845' then ffqid = 73;
	else if cnccfdid = '10846' then ffqid = 73;
	else if cnccfdid = '10848' then ffqid = 73;
	else if cnccfdid = '10849' then ffqid = 73;
	else if cnccfdid = '10850' then ffqid = 73;
	else if cnccfdid = '10853' then ffqid = 73;
	else if cnccfdid = '10854' then ffqid = 73;
	else if cnccfdid = '10855' then ffqid = 73;
	else if cnccfdid = '10857' then ffqid = 73;
	else if cnccfdid = '10863' then ffqid = 73;
	else if cnccfdid = '10865' then ffqid = 73;
	else if cnccfdid = '10866' then ffqid = 73;
	else if cnccfdid = '10872' then ffqid = 66;
	else if cnccfdid = '10873' then ffqid = 66;
	else if cnccfdid = '10874' then ffqid = 66;
	else if cnccfdid = '10875' then ffqid = 66;
	else if cnccfdid = '10877' then ffqid = 66;
	else if cnccfdid = '10878' then ffqid = 70;
	else if cnccfdid = '10881' then ffqid = 74;
	else if cnccfdid = '10886' then ffqid = 70;
	else if cnccfdid = '10892' then ffqid = 74;
	else if cnccfdid = '10893' then ffqid = 70;
	else if cnccfdid = '10894' then ffqid = 70;
	else if cnccfdid = '10895' then ffqid = 70;
	else if cnccfdid = '10896' then ffqid = 70;
	else if cnccfdid = '10898' then ffqid = 70;
	else if cnccfdid = '10899' then ffqid = 73;
	else if cnccfdid = '10900' then ffqid = 73;
	else if cnccfdid = '10901' then ffqid = 73;
	else if cnccfdid = '10904' then ffqid = 73;
	else if cnccfdid = '10905' then ffqid = 73;
	else if cnccfdid = '10907' then ffqid = 73;
	else if cnccfdid = '10908' then ffqid = 73;
	else if cnccfdid = '10909' then ffqid = 73;
	else if cnccfdid = '10910' then ffqid = 73;
	else if cnccfdid = '10911' then ffqid = 73;
	else if cnccfdid = '10912' then ffqid = 73;
	else if cnccfdid = '10913' then ffqid = 73;
	else if cnccfdid = '10916' then ffqid = 73;
	else if cnccfdid = '10917' then ffqid = 73;
	else if cnccfdid = '10920' then ffqid = 73;
	else if cnccfdid = '10921' then ffqid = 73;
	else if cnccfdid = '10922' then ffqid = 73;
	else if cnccfdid = '10924' then ffqid = 73;
	else if cnccfdid = '10925' then ffqid = 73;
	else if cnccfdid = '10928' then ffqid = 73;
	else if cnccfdid = '10932' then ffqid = 73;
	else if cnccfdid = '10934' then ffqid = 73;
	else if cnccfdid = '10938' then ffqid = 71;
	else if cnccfdid = '10939' then ffqid = 71;
	else if cnccfdid = '10941' then ffqid = 64;
	else if cnccfdid = '10942' then ffqid = 64;
	else if cnccfdid = '10943' then ffqid = 74;
	else if cnccfdid = '10944' then ffqid = 70;
	else if cnccfdid = '10952' then ffqid = 74;
	else if cnccfdid = '10955' then ffqid = 74;
	else if cnccfdid = '10956' then ffqid = 74;
	else if cnccfdid = '10957' then ffqid = 74;
	else if cnccfdid = '10958' then ffqid = 74;
	else if cnccfdid = '10962' then ffqid = 70;
	else if cnccfdid = '10964' then ffqid = 74;
	else if cnccfdid = '10965' then ffqid = 74;
	else if cnccfdid = '10966' then ffqid = 74;
	else if cnccfdid = '10967' then ffqid = 74;
	else if cnccfdid = '10968' then ffqid = 70;
	else if cnccfdid = '10974' then ffqid = 66;
	else if cnccfdid = '10982' then ffqid = 148;
	else if cnccfdid = '10983' then ffqid = 153;
	else if cnccfdid = '10984' then ffqid = 160;
	else if cnccfdid = '10991' then ffqid = 83;
	else if cnccfdid = '10994' then ffqid = 89;
	else if cnccfdid = '11001' then ffqid = 39;
	else if cnccfdid = '11002' then ffqid = 39;
	else if cnccfdid = '11003' then ffqid = 39;
	else if cnccfdid = '11006' then ffqid = 40;
	else if cnccfdid = '11008' then ffqid = 40;
	else if cnccfdid = '11011' then ffqid = 39;
	else if cnccfdid = '11012' then ffqid = 39;
	else if cnccfdid = '11013' then ffqid = 39;
	else if cnccfdid = '11014' then ffqid = 39;
	else if cnccfdid = '11017' then ffqid = 34;
	else if cnccfdid = '11018' then ffqid = 50;
	else if cnccfdid = '11019' then ffqid = 50;
	else if cnccfdid = '11023' then ffqid = 121;
	else if cnccfdid = '11025' then ffqid = 122;
	else if cnccfdid = '11030' then ffqid = 121;
	else if cnccfdid = '11036' then ffqid = 122;
	else if cnccfdid = '11037' then ffqid = 121;
	else if cnccfdid = '11038' then ffqid = 122;
	else if cnccfdid = '11039' then ffqid = 121;
	else if cnccfdid = '11048' then ffqid = 122;
	else if cnccfdid = '11049' then ffqid = 121;
	else if cnccfdid = '11050' then ffqid = 122;
	else if cnccfdid = '11051' then ffqid = 121;
	else if cnccfdid = '11052' then ffqid = 121;
	else if cnccfdid = '11055' then ffqid = 121;
	else if cnccfdid = '11058' then ffqid = 122;
	else if cnccfdid = '11059' then ffqid = 121;
	else if cnccfdid = '11068' then ffqid = 122;
	else if cnccfdid = '11069' then ffqid = 121;
	else if cnccfdid = '11070' then ffqid = 122;
	else if cnccfdid = '11071' then ffqid = 121;
	else if cnccfdid = '11081' then ffqid = 121;
	else if cnccfdid = '11091' then ffqid = 104;
	else if cnccfdid = '11094' then ffqid = 112;
	else if cnccfdid = '11095' then ffqid = 111;
	else if cnccfdid = '11096' then ffqid = 111;
	else if cnccfdid = '11097' then ffqid = 112;
	else if cnccfdid = '11099' then ffqid = 111;
	else if cnccfdid = '11104' then ffqid = 112;
	else if cnccfdid = '11105' then ffqid = 160;
	else if cnccfdid = '11113' then ffqid = 44;
	else if cnccfdid = '11116' then ffqid = 39;
	else if cnccfdid = '11117' then ffqid = 52;
	else if cnccfdid = '11119' then ffqid = 52;
	else if cnccfdid = '11124' then ffqid = 39;
	else if cnccfdid = '11132' then ffqid = 160;
	else if cnccfdid = '11137' then ffqid = 33.1;
	else if cnccfdid = '11142' then ffqid = 160;
	else if cnccfdid = '11143' then ffqid = 160;
	else if cnccfdid = '11144' then ffqid = 37;
	else if cnccfdid = '11148' then ffqid = 160;
	else if cnccfdid = '11150' then ffqid = 61.1;
	else if cnccfdid = '11151' then ffqid = 61.1;
	else if cnccfdid = '11154' then ffqid = 161;
	else if cnccfdid = '11155' then ffqid = 161;
	else if cnccfdid = '11156' then ffqid = 139;
	else if cnccfdid = '11157' then ffqid = 39;
	else if cnccfdid = '11158' then ffqid = 112;
	else if cnccfdid = '11159' then ffqid = 112;
	else if cnccfdid = '11160' then ffqid = 112;
	else if cnccfdid = '11162' then ffqid = 104;
	else if cnccfdid = '11164' then ffqid = 29;
	else if cnccfdid = '11166' then ffqid = 29;
	else if cnccfdid = '11167' then ffqid = 19;
	else if cnccfdid = '11168' then ffqid = 104;
	else if cnccfdid = '11170' then ffqid = 100;
	else if cnccfdid = '11171' then ffqid = 59;
	else if cnccfdid = '11172' then ffqid = 59;
	else if cnccfdid = '11173' then ffqid = 59;
	else if cnccfdid = '11177' then ffqid = 49;
	else if cnccfdid = '11180' then ffqid = 126;
	else if cnccfdid = '11183' then ffqid = 160;
	else if cnccfdid = '11184' then ffqid = 160;
	else if cnccfdid = '11185' then ffqid = 93;
	else if cnccfdid = '11209' then ffqid = 135;
	else if cnccfdid = '11215' then ffqid = 76;
	else if cnccfdid = '11217' then ffqid = 74;
	else if cnccfdid = '11221' then ffqid = 76;
	else if cnccfdid = '11226' then ffqid = 76;
	else if cnccfdid = '11235' then ffqid = 76;
	else if cnccfdid = '11236' then ffqid = 76;
	else if cnccfdid = '11239' then ffqid = 76;
	else if cnccfdid = '11245' then ffqid = 76;
	else if cnccfdid = '11248' then ffqid = 76;
	else if cnccfdid = '11256' then ffqid = 76;
	else if cnccfdid = '11259' then ffqid = 76;
	else if cnccfdid = '11260' then ffqid = 76;
	else if cnccfdid = '11261' then ffqid = 76;
	else if cnccfdid = '11263' then ffqid = 76;
	else if cnccfdid = '11264' then ffqid = 76;
	else if cnccfdid = '11265' then ffqid = 76;
	else if cnccfdid = '11266' then ffqid = 76;
	else if cnccfdid = '11269' then ffqid = 76;
	else if cnccfdid = '11271' then ffqid = 82;
	else if cnccfdid = '11272' then ffqid = 93;
	else if cnccfdid = '11274' then ffqid = 94;
	else if cnccfdid = '11276' then ffqid = 93;
	else if cnccfdid = '11282' then ffqid = 119;
	else if cnccfdid = '11283' then ffqid = 119;
	else if cnccfdid = '11285' then ffqid = 153;
	else if cnccfdid = '11293' then ffqid = 124;
	else if cnccfdid = '11295' then ffqid = 124;
	else if cnccfdid = '11297' then ffqid = 124;
	else if cnccfdid = '11298' then ffqid = 124;
	else if cnccfdid = '11299' then ffqid = 124;
	else if cnccfdid = '11300' then ffqid = 124;
	else if cnccfdid = '11304' then ffqid = 124;
	else if cnccfdid = '11305' then ffqid = 124;
	else if cnccfdid = '11309' then ffqid = 124;
	else if cnccfdid = '11310' then ffqid = 124;
	else if cnccfdid = '11312' then ffqid = 124;
	else if cnccfdid = '11313' then ffqid = 124;
	else if cnccfdid = '11314' then ffqid = 124;
	else if cnccfdid = '11315' then ffqid = 124;
	else if cnccfdid = '11320' then ffqid = 23;
	else if cnccfdid = '11321' then ffqid = 33.1;
	else if cnccfdid = '11322' then ffqid = 33.1;
	else if cnccfdid = '11323' then ffqid = 139.1;
	else if cnccfdid = '11324' then ffqid = 139;
	else if cnccfdid = '11329' then ffqid = 16.2;
	else if cnccfdid = '11331' then ffqid = 16;
	else if cnccfdid = '11332' then ffqid = 16.1;
	else if cnccfdid = '11333' then ffqid = 8;
	else if cnccfdid = '11337' then ffqid = 8;
	else if cnccfdid = '11338' then ffqid = 8;
	else if cnccfdid = '11339' then ffqid = 8;
	else if cnccfdid = '11340' then ffqid = 8;
	else if cnccfdid = '11354' then ffqid = 5;
	else if cnccfdid = '11355' then ffqid = 5;
	else if cnccfdid = '11356' then ffqid = 81;
	else if cnccfdid = '11360' then ffqid = 80;
	else if cnccfdid = '11375' then ffqid = 70;
	else if cnccfdid = '11376' then ffqid = 68;
	else if cnccfdid = '11377' then ffqid = 44;
	else if cnccfdid = '11378' then ffqid = 61.3;
	else if cnccfdid = '11379' then ffqid = 49;
	else if cnccfdid = '11380' then ffqid = 49;
	else if cnccfdid = '11390' then ffqid = 125;
	else if cnccfdid = '11397' then ffqid = 126;
	else if cnccfdid = '11398' then ffqid = 126;
	else if cnccfdid = '11399' then ffqid = 126;
	else if cnccfdid = '11408' then ffqid = 125;
	else if cnccfdid = '11409' then ffqid = 160;
	else if cnccfdid = '11411' then ffqid = 69;
	else if cnccfdid = '11412' then ffqid = 69;
	else if cnccfdid = '11425' then ffqid = 75;
	else if cnccfdid = '11426' then ffqid = 75;
	else if cnccfdid = '11429' then ffqid = 75;
	else if cnccfdid = '11430' then ffqid = 75;
	else if cnccfdid = '11432' then ffqid = 75;
	else if cnccfdid = '11433' then ffqid = 75;
	else if cnccfdid = '11441' then ffqid = 75;
	else if cnccfdid = '11452' then ffqid = 124;
	else if cnccfdid = '11453' then ffqid = 124;
	else if cnccfdid = '11454' then ffqid = 124;
	else if cnccfdid = '11455' then ffqid = 124;
	else if cnccfdid = '11464' then ffqid = 124;
	else if cnccfdid = '11471' then ffqid = 124;
	else if cnccfdid = '11474' then ffqid = 124;
	else if cnccfdid = '11475' then ffqid = 124;
	else if cnccfdid = '11479' then ffqid = 124;
	else if cnccfdid = '11486' then ffqid = 124;
	else if cnccfdid = '11489' then ffqid = 124;
	else if cnccfdid = '11490' then ffqid = 124;
	else if cnccfdid = '11492' then ffqid = 124;
	else if cnccfdid = '11494' then ffqid = 124;
	else if cnccfdid = '11501' then ffqid = 124;
	else if cnccfdid = '11509' then ffqid = 89;
	else if cnccfdid = '11510' then ffqid = 85;
	else if cnccfdid = '11516' then ffqid = 95;
	else if cnccfdid = '11517' then ffqid = 95;
	else if cnccfdid = '11524' then ffqid = 89;
	else if cnccfdid = '11525' then ffqid = 71;
	else if cnccfdid = '11530' then ffqid = 88;
	else if cnccfdid = '11537' then ffqid = 126;
	else if cnccfdid = '11538' then ffqid = 39;
	else if cnccfdid = '11539' then ffqid = 63;
	else if cnccfdid = '11540' then ffqid = 63;
	else if cnccfdid = '11542' then ffqid = 63;
	else if cnccfdid = '11543' then ffqid = 160;
	else if cnccfdid = '11547' then ffqid = 107;
	else if cnccfdid = '11548' then ffqid = 66;
	else if cnccfdid = '11549' then ffqid = 5;
	else if cnccfdid = '11550' then ffqid = 70;
	else if cnccfdid = '11558' then ffqid = 125;
	else if cnccfdid = '11562' then ffqid = 125;
	else if cnccfdid = '11588' then ffqid = 125;
	else if cnccfdid = '11596' then ffqid = 124;
	else if cnccfdid = '11598' then ffqid = 125;
	else if cnccfdid = '11615' then ffqid = 125;
	else if cnccfdid = '11616' then ffqid = 125;
	else if cnccfdid = '11620' then ffqid = 125;
	else if cnccfdid = '11625' then ffqid = 125;
	else if cnccfdid = '11627' then ffqid = 125;
	else if cnccfdid = '11628' then ffqid = 125;
	else if cnccfdid = '11631' then ffqid = 125;
	else if cnccfdid = '11632' then ffqid = 125;
	else if cnccfdid = '11633' then ffqid = 125;
	else if cnccfdid = '11634' then ffqid = 125;
	else if cnccfdid = '11635' then ffqid = 125;
	else if cnccfdid = '11637' then ffqid = 125;
	else if cnccfdid = '11638' then ffqid = 125;
	else if cnccfdid = '11639' then ffqid = 125;
	else if cnccfdid = '11641' then ffqid = 125;
	else if cnccfdid = '11642' then ffqid = 125;
	else if cnccfdid = '11643' then ffqid = 125;
	else if cnccfdid = '11644' then ffqid = 125;
	else if cnccfdid = '11648' then ffqid = 125;
	else if cnccfdid = '11650' then ffqid = 125;
	else if cnccfdid = '11651' then ffqid = 125;
	else if cnccfdid = '11653' then ffqid = 125;
	else if cnccfdid = '11654' then ffqid = 125;
	else if cnccfdid = '11655' then ffqid = 125;
	else if cnccfdid = '11656' then ffqid = 125;
	else if cnccfdid = '11658' then ffqid = 125;
	else if cnccfdid = '11659' then ffqid = 125;
	else if cnccfdid = '11660' then ffqid = 125;
	else if cnccfdid = '11662' then ffqid = 125;
	else if cnccfdid = '11663' then ffqid = 125;
	else if cnccfdid = '11667' then ffqid = 125;
	else if cnccfdid = '11668' then ffqid = 125;
	else if cnccfdid = '11669' then ffqid = 125;
	else if cnccfdid = '11670' then ffqid = 125;
	else if cnccfdid = '11671' then ffqid = 125;
	else if cnccfdid = '11673' then ffqid = 125;
	else if cnccfdid = '11674' then ffqid = 125;
	else if cnccfdid = '11677' then ffqid = 125;
	else if cnccfdid = '11678' then ffqid = 125;
	else if cnccfdid = '11679' then ffqid = 125;
	else if cnccfdid = '11680' then ffqid = 125;
	else if cnccfdid = '11681' then ffqid = 125;
	else if cnccfdid = '11682' then ffqid = 125;
	else if cnccfdid = '11683' then ffqid = 125;
	else if cnccfdid = '11684' then ffqid = 125;
	else if cnccfdid = '11687' then ffqid = 82;
	else if cnccfdid = '11688' then ffqid = 82;
	else if cnccfdid = '11691' then ffqid = 59;
	else if cnccfdid = '11692' then ffqid = 59;
	else if cnccfdid = '11693' then ffqid = 59;
	else if cnccfdid = '11702' then ffqid = 131;
	else if cnccfdid = '11703' then ffqid = 131;
	else if cnccfdid = '11710' then ffqid = 63;
	else if cnccfdid = '11711' then ffqid = 63.1;
	else if cnccfdid = '11712' then ffqid = 160;
	else if cnccfdid = '11713' then ffqid = 125;
	else if cnccfdid = '11714' then ffqid = 125;
	else if cnccfdid = '11717' then ffqid = 89;
	else if cnccfdid = '11721' then ffqid = 89;
	else if cnccfdid = '11722' then ffqid = 89;
	else if cnccfdid = '11727' then ffqid = 40;
	else if cnccfdid = '11730' then ffqid = 125;
	else if cnccfdid = '11735' then ffqid = 175;
	else if cnccfdid = '11738' then ffqid = 96;
	else if cnccfdid = '11754' then ffqid = 96;
	else if cnccfdid = '11755' then ffqid = 148;
	else if cnccfdid = '11771' then ffqid = 126.1;
	else if cnccfdid = '11774' then ffqid = 124;
	else if cnccfdid = '11778' then ffqid = 131;
	else if cnccfdid = '11779' then ffqid = 124;
	else if cnccfdid = '11780' then ffqid = 121;
	else if cnccfdid = '11781' then ffqid = 131;
	else if cnccfdid = '11783' then ffqid = 110;
	else if cnccfdid = '11787' then ffqid = 74;
	else if cnccfdid = '11788' then ffqid = 74;
	else if cnccfdid = '11789' then ffqid = 36;
	else if cnccfdid = '11792' then ffqid = 121;
	else if cnccfdid = '11793' then ffqid = 121;
	else if cnccfdid = '11794' then ffqid = 133;
	else if cnccfdid = '11795' then ffqid = 121;
	else if cnccfdid = '11796' then ffqid = 121;
	else if cnccfdid = '11800' then ffqid = 5;
	else if cnccfdid = '11801' then ffqid = 160;
	else if cnccfdid = '11802' then ffqid = 126;
	else if cnccfdid = '11803' then ffqid = 97;
	else if cnccfdid = '11806' then ffqid = 52;
	else if cnccfdid = '11808' then ffqid = 52;
	else if cnccfdid = '11809' then ffqid = 52;
	else if cnccfdid = '11819' then ffqid = 37;
	else if cnccfdid = '11822' then ffqid = 5;
	else if cnccfdid = '11832' then ffqid = 160;
	else if cnccfdid = '11833' then ffqid = 142;
	else if cnccfdid = '11835' then ffqid = 70;
	else if cnccfdid = '11846' then ffqid = 48;
	else if cnccfdid = '11848' then ffqid = 94;
	else if cnccfdid = '11863' then ffqid = 129;
	else if cnccfdid = '11870' then ffqid = 129;
	else if cnccfdid = '11873' then ffqid = 121;
	else if cnccfdid = '11926' then ffqid = 80;
	else if cnccfdid = '11927' then ffqid = 81;
	else if cnccfdid = '11944' then ffqid = 61.3;
	else if cnccfdid = '11945' then ffqid = 38;
	else if cnccfdid = '11947' then ffqid = 61.3;
	else if cnccfdid = '11949' then ffqid = 61.3;
	else if cnccfdid = '11950' then ffqid = 42;
	else if cnccfdid = '11951' then ffqid = 44;
	else if cnccfdid = '11954' then ffqid = 46;
	else if cnccfdid = '11955' then ffqid = 43;
	else if cnccfdid = '11956' then ffqid = 58;
	else if cnccfdid = '11960' then ffqid = 61.3;
	else if cnccfdid = '11961' then ffqid = 61.3;
	else if cnccfdid = '11966' then ffqid = 61.3;
	else if cnccfdid = '11967' then ffqid = 53;
	else if cnccfdid = '11970' then ffqid = 61.4;
	else if cnccfdid = '11973' then ffqid = 61;
	else if cnccfdid = '11975' then ffqid = 61.3;
	else if cnccfdid = '11978' then ffqid = 59;
	else if cnccfdid = '11979' then ffqid = 59;
	else if cnccfdid = '11986' then ffqid = 61.3;
	else if cnccfdid = '11988' then ffqid = 128;
	else if cnccfdid = '12039' then ffqid = 126;
	else if cnccfdid = '12040' then ffqid = 34;
	else if cnccfdid = '12041' then ffqid = 61.3;
	else if cnccfdid = '12050' then ffqid = 68;
	else if cnccfdid = '12051' then ffqid = 68;
	else if cnccfdid = '12055' then ffqid = 126.1;
	else if cnccfdid = '12058' then ffqid = 126.1;
	else if cnccfdid = '12061' then ffqid = 61.3;
	else if cnccfdid = '12068' then ffqid = 16.1;
	else if cnccfdid = '12076' then ffqid = 153;
	else if cnccfdid = '12077' then ffqid = 153;
	else if cnccfdid = '12078' then ffqid = 99;
	else if cnccfdid = '12079' then ffqid = 99;
	else if cnccfdid = '12080' then ffqid = 99;
	else if cnccfdid = '12081' then ffqid = 99;
	else if cnccfdid = '12087' then ffqid = 99;
	else if cnccfdid = '12088' then ffqid = 99;
	else if cnccfdid = '12090' then ffqid = 99;
	else if cnccfdid = '12091' then ffqid = 99;
	else if cnccfdid = '12092' then ffqid = 99;
	else if cnccfdid = '12093' then ffqid = 99;
	else if cnccfdid = '12094' then ffqid = 99;
	else if cnccfdid = '12097' then ffqid = 99;
	else if cnccfdid = '12098' then ffqid = 99;
	else if cnccfdid = '12099' then ffqid = 99;
	else if cnccfdid = '12100' then ffqid = 99;
	else if cnccfdid = '12101' then ffqid = 81.1;
	else if cnccfdid = '12105' then ffqid = 99;
	else if cnccfdid = '12106' then ffqid = 99;
	else if cnccfdid = '12107' then ffqid = 99;
	else if cnccfdid = '12109' then ffqid = 99;
	else if cnccfdid = '12115' then ffqid = 127;
	else if cnccfdid = '12116' then ffqid = 160;
	else if cnccfdid = '12117' then ffqid = 16.1;
	else if cnccfdid = '12120' then ffqid = 10;
	else if cnccfdid = '12125' then ffqid = 99;
	else if cnccfdid = '12127' then ffqid = 99;
	else if cnccfdid = '12128' then ffqid = 124;
	else if cnccfdid = '12129' then ffqid = 124;
	else if cnccfdid = '12131' then ffqid = 124;
	else if cnccfdid = '12168' then ffqid = 160;
	else if cnccfdid = '12197' then ffqid = 88;
	else if cnccfdid = '12200' then ffqid = 13;
	else if cnccfdid = '12203' then ffqid = 121;
	else if cnccfdid = '12204' then ffqid = 121;
	else if cnccfdid = '12205' then ffqid = 121;
	else if cnccfdid = '12207' then ffqid = 121;
	else if cnccfdid = '12208' then ffqid = 121;
	else if cnccfdid = '12209' then ffqid = 121;
	else if cnccfdid = '12210' then ffqid = 121;
	else if cnccfdid = '12212' then ffqid = 121;
	else if cnccfdid = '12214' then ffqid = 121;
	else if cnccfdid = '12215' then ffqid = 121;
	else if cnccfdid = '12220' then ffqid = 131;
	else if cnccfdid = '12226' then ffqid = 89;
	else if cnccfdid = '12227' then ffqid = 1;
	else if cnccfdid = '12228' then ffqid = 1;
	else if cnccfdid = '12229' then ffqid = 39;
	else if cnccfdid = '12230' then ffqid = 121;
	else if cnccfdid = '12232' then ffqid = 121;
	else if cnccfdid = '12233' then ffqid = 121;
	else if cnccfdid = '12237' then ffqid = 121;
	else if cnccfdid = '12240' then ffqid = 121;
	else if cnccfdid = '12249' then ffqid = 13;
	else if cnccfdid = '12258' then ffqid = 142;
	else if cnccfdid = '12264' then ffqid = 74;
	else if cnccfdid = '12273' then ffqid = 154;
	else if cnccfdid = '12341' then ffqid = 76;
	else if cnccfdid = '12342' then ffqid = 76;
	else if cnccfdid = '12346' then ffqid = 125;
	else if cnccfdid = '12349' then ffqid = 68;
	else if cnccfdid = '12351' then ffqid = 74;
	else if cnccfdid = '12352' then ffqid = 76;
	else if cnccfdid = '12353' then ffqid = 74;
	else if cnccfdid = '12355' then ffqid = 74;
	else if cnccfdid = '12356' then ffqid = 73;
	else if cnccfdid = '12360' then ffqid = 50;
	else if cnccfdid = '12362' then ffqid = 77;
	else if cnccfdid = '12363' then ffqid = 14;
	else if cnccfdid = '12364' then ffqid = 11;
	else if cnccfdid = '12365' then ffqid = 16.1;
	else if cnccfdid = '12369' then ffqid = 121;
	else if cnccfdid = '12370' then ffqid = 89;
	else if cnccfdid = '12371' then ffqid = 142;
	else if cnccfdid = '12374' then ffqid = 74;
	else if cnccfdid = '12378' then ffqid = 160;
	else if cnccfdid = '12388' then ffqid = 7;
	else if cnccfdid = '12389' then ffqid = 7;
	else if cnccfdid = '12390' then ffqid = 7;
	else if cnccfdid = '12391' then ffqid = 7;
	else if cnccfdid = '12392' then ffqid = 7;
	else if cnccfdid = '12393' then ffqid = 7;
	else if cnccfdid = '12395' then ffqid = 67;
	else if cnccfdid = '12396' then ffqid = 68;
	else if cnccfdid = '12397' then ffqid = 68;
	else if cnccfdid = '12398' then ffqid = 68;
	else if cnccfdid = '12399' then ffqid = 68;
	else if cnccfdid = '12400' then ffqid = 68;
	else if cnccfdid = '12401' then ffqid = 68;
	else if cnccfdid = '12402' then ffqid = 68;
	else if cnccfdid = '12404' then ffqid = 16.1;
	else if cnccfdid = '12405' then ffqid = 16.1;
	else if cnccfdid = '12408' then ffqid = 16.1;
	else if cnccfdid = '12409' then ffqid = 16.1;
	else if cnccfdid = '12413' then ffqid = 16.1;
	else if cnccfdid = '12415' then ffqid = 10;
	else if cnccfdid = '12425' then ffqid = 105;
	else if cnccfdid = '12426' then ffqid = 112;
	else if cnccfdid = '12472' then ffqid = 82;
	else if cnccfdid = '12473' then ffqid = 82;
	else if cnccfdid = '12474' then ffqid = 82;
	else if cnccfdid = '12475' then ffqid = 82;
	else if cnccfdid = '12476' then ffqid = 82;
	else if cnccfdid = '12477' then ffqid = 82;
	else if cnccfdid = '12479' then ffqid = 104;
	else if cnccfdid = '12480' then ffqid = 83;
	else if cnccfdid = '12498' then ffqid = 82;
	else if cnccfdid = '12499' then ffqid = 82;
	else if cnccfdid = '12500' then ffqid = 82;
	else if cnccfdid = '12501' then ffqid = 82;
	else if cnccfdid = '12502' then ffqid = 82;
	else if cnccfdid = '12503' then ffqid = 82;
	else if cnccfdid = '12508' then ffqid = 160;
	else if cnccfdid = '12510' then ffqid = 76;
	else if cnccfdid = '12515' then ffqid = 75;
	else if cnccfdid = '12516' then ffqid = 75;
	else if cnccfdid = '12518' then ffqid = 68;
	else if cnccfdid = '12556' then ffqid = 74;
	else if cnccfdid = '12580' then ffqid = 93;
	else if cnccfdid = '12581' then ffqid = 93;
	else if cnccfdid = '12582' then ffqid = 93;
	else if cnccfdid = '12584' then ffqid = 93;
	else if cnccfdid = '12589' then ffqid = 92;
	else if cnccfdid = '12590' then ffqid = 92;
	else if cnccfdid = '12593' then ffqid = 92;
	else if cnccfdid = '12596' then ffqid = 68;
	else if cnccfdid = '12608' then ffqid = 124;
	else if cnccfdid = '12609' then ffqid = 124;
	else if cnccfdid = '12610' then ffqid = 124;
	else if cnccfdid = '12611' then ffqid = 124;
	else if cnccfdid = '12612' then ffqid = 124;
	else if cnccfdid = '12662' then ffqid = 50;
	else if cnccfdid = '12699' then ffqid = 82;
	else if cnccfdid = '12702' then ffqid = 33.1;
	else if cnccfdid = '12717' then ffqid = 76.2;
	else if cnccfdid = '12722' then ffqid = 81;
	else if cnccfdid = '12723' then ffqid = 81;
	else if cnccfdid = '12732' then ffqid = 94;
	else if cnccfdid = '12740' then ffqid = 8;
	else if cnccfdid = '12747' then ffqid = 121;
	else if cnccfdid = '12748' then ffqid = 121;
	else if cnccfdid = '12749' then ffqid = 121;
	else if cnccfdid = '12751' then ffqid = 121;
	else if cnccfdid = '12757' then ffqid = 81;
	else if cnccfdid = '12780' then ffqid = 67;
	else if cnccfdid = '12782' then ffqid = 67;
	else if cnccfdid = '12785' then ffqid = 67;
	else if cnccfdid = '12786' then ffqid = 67;
	else if cnccfdid = '12787' then ffqid = 67;
	else if cnccfdid = '12789' then ffqid = 67;
	else if cnccfdid = '12822' then ffqid = 67;
	else if cnccfdid = '12823' then ffqid = 68.1;
	else if cnccfdid = '12831' then ffqid = 67;
	else if cnccfdid = '12842' then ffqid = 67;
	else if cnccfdid = '12843' then ffqid = 67;
	else if cnccfdid = '12844' then ffqid = 67;
	else if cnccfdid = '12845' then ffqid = 68;
	else if cnccfdid = '12858' then ffqid = 70;
	else if cnccfdid = '12860' then ffqid = 70;
	else if cnccfdid = '12861' then ffqid = 70;
	else if cnccfdid = '12862' then ffqid = 70;
	else if cnccfdid = '12863' then ffqid = 71;
	else if cnccfdid = '12868' then ffqid = 75;
	else if cnccfdid = '12869' then ffqid = 75;
	else if cnccfdid = '12871' then ffqid = 71;
	else if cnccfdid = '12872' then ffqid = 71;
	else if cnccfdid = '12873' then ffqid = 65;
	else if cnccfdid = '12874' then ffqid = 71;
	else if cnccfdid = '12879' then ffqid = 70;
	else if cnccfdid = '12880' then ffqid = 71;
	else if cnccfdid = '12882' then ffqid = 125;
	else if cnccfdid = '12883' then ffqid = 125;
	else if cnccfdid = '12884' then ffqid = 125;
	else if cnccfdid = '12885' then ffqid = 125;
	else if cnccfdid = '12887' then ffqid = 125;
	else if cnccfdid = '12890' then ffqid = 125;
	else if cnccfdid = '12892' then ffqid = 125;
	else if cnccfdid = '12893' then ffqid = 125;
	else if cnccfdid = '12894' then ffqid = 125;
	else if cnccfdid = '12895' then ffqid = 125;
	else if cnccfdid = '12896' then ffqid = 125;
	else if cnccfdid = '12899' then ffqid = 125;
	else if cnccfdid = '12900' then ffqid = 125;
	else if cnccfdid = '12906' then ffqid = 131;
	else if cnccfdid = '12908' then ffqid = 131;
	else if cnccfdid = '12909' then ffqid = 131;
	else if cnccfdid = '12911' then ffqid = 131;
	else if cnccfdid = '12913' then ffqid = 131;
	else if cnccfdid = '12919' then ffqid = 131;
	else if cnccfdid = '12922' then ffqid = 131;
	else if cnccfdid = '12925' then ffqid = 131;
	else if cnccfdid = '12934' then ffqid = 71;
	else if cnccfdid = '12936' then ffqid = 65;
	else if cnccfdid = '12937' then ffqid = 71;
	else if cnccfdid = '12938' then ffqid = 15;
	else if cnccfdid = '12940' then ffqid = 153;
	else if cnccfdid = '12941' then ffqid = 67;
	else if cnccfdid = '12942' then ffqid = 68;
	else if cnccfdid = '12943' then ffqid = 68;
	else if cnccfdid = '12944' then ffqid = 68;
	else if cnccfdid = '12945' then ffqid = 68;
	else if cnccfdid = '12951' then ffqid = 15;
	else if cnccfdid = '12953' then ffqid = 139;
	else if cnccfdid = '12954' then ffqid = 139;
	else if cnccfdid = '12955' then ffqid = 139;
	else if cnccfdid = '12956' then ffqid = 139;
	else if cnccfdid = '12958' then ffqid = 139;
	else if cnccfdid = '12960' then ffqid = 139;
	else if cnccfdid = '12962' then ffqid = 139;
	else if cnccfdid = '12966' then ffqid = 137.1;
	else if cnccfdid = '12968' then ffqid = 139;
	else if cnccfdid = '12969' then ffqid = 139.1;
	else if cnccfdid = '12970' then ffqid = 137;
	else if cnccfdid = '12971' then ffqid = 137;
	else if cnccfdid = '12973' then ffqid = 139;
	else if cnccfdid = '12974' then ffqid = 139;
	else if cnccfdid = '12975' then ffqid = 139;
	else if cnccfdid = '12976' then ffqid = 139;
	else if cnccfdid = '12977' then ffqid = 139;
	else if cnccfdid = '12979' then ffqid = 139;
	else if cnccfdid = '12981' then ffqid = 139.1;
	else if cnccfdid = '12984' then ffqid = 175;
	else if cnccfdid = '12989' then ffqid = 70;
	else if cnccfdid = '13007' then ffqid = 74;
	else if cnccfdid = '13014' then ffqid = 68;
	else if cnccfdid = '13017' then ffqid = 1;
	else if cnccfdid = '13018' then ffqid = 27;
	else if cnccfdid = '13028' then ffqid = 8;
	else if cnccfdid = '13030' then ffqid = 125;
	else if cnccfdid = '13032' then ffqid = 8;
	else if cnccfdid = '13036' then ffqid = 118;
	else if cnccfdid = '13038' then ffqid = 119;
	else if cnccfdid = '13039' then ffqid = 119;
	else if cnccfdid = '13041' then ffqid = 116;
	else if cnccfdid = '13042' then ffqid = 118;
	else if cnccfdid = '13048' then ffqid = 116;
	else if cnccfdid = '13049' then ffqid = 118;
	else if cnccfdid = '13069' then ffqid = 116;
	else if cnccfdid = '13070' then ffqid = 118;
	else if cnccfdid = '13078' then ffqid = 118;
	else if cnccfdid = '13080' then ffqid = 119;
	else if cnccfdid = '13094' then ffqid = 119;
	else if cnccfdid = '13095' then ffqid = 119;
	else if cnccfdid = '13097' then ffqid = 119;
	else if cnccfdid = '13098' then ffqid = 119;
	else if cnccfdid = '13099' then ffqid = 119;
	else if cnccfdid = '13123' then ffqid = 74;
	else if cnccfdid = '13125' then ffqid = 73;
	else if cnccfdid = '13133' then ffqid = 65;
	else if cnccfdid = '13138' then ffqid = 142;
	else if cnccfdid = '13141' then ffqid = 160;
	else if cnccfdid = '13143' then ffqid = 126;
	else if cnccfdid = '13149' then ffqid = 119;
	else if cnccfdid = '13160' then ffqid = 39;
	else if cnccfdid = '13165' then ffqid = 74;
	else if cnccfdid = '13180' then ffqid = 94;
	else if cnccfdid = '13188' then ffqid = 89;
	else if cnccfdid = '13197' then ffqid = 112;
	else if cnccfdid = '13206' then ffqid = 160;
	else if cnccfdid = '13214' then ffqid = 74;
	else if cnccfdid = '13215' then ffqid = 74;
	else if cnccfdid = '13216' then ffqid = 79;
	else if cnccfdid = '13217' then ffqid = 49;
	else if cnccfdid = '13223' then ffqid = 73;
	else if cnccfdid = '13225' then ffqid = 76;
	else if cnccfdid = '13228' then ffqid = 74;
	else if cnccfdid = '13229' then ffqid = 74;
	else if cnccfdid = '13231' then ffqid = 131;
	else if cnccfdid = '13232' then ffqid = 131;
	else if cnccfdid = '13234' then ffqid = 131;
	else if cnccfdid = '13235' then ffqid = 131;
	else if cnccfdid = '13236' then ffqid = 131;
	else if cnccfdid = '13237' then ffqid = 131;
	else if cnccfdid = '13238' then ffqid = 131;
	else if cnccfdid = '13239' then ffqid = 131;
	else if cnccfdid = '13240' then ffqid = 132;
	else if cnccfdid = '13241' then ffqid = 131;
	else if cnccfdid = '13242' then ffqid = 131;
	else if cnccfdid = '13244' then ffqid = 131;
	else if cnccfdid = '13251' then ffqid = 160;
	else if cnccfdid = '13253' then ffqid = 33.1;
	else if cnccfdid = '13255' then ffqid = 160;
	else if cnccfdid = '13256' then ffqid = 37;
	else if cnccfdid = '13257' then ffqid = 160;
	else if cnccfdid = '13260' then ffqid = 160;
	else if cnccfdid = '13261' then ffqid = 160;
	else if cnccfdid = '13266' then ffqid = 129;
	else if cnccfdid = '13268' then ffqid = 136;
	else if cnccfdid = '13269' then ffqid = 74;
	else if cnccfdid = '13270' then ffqid = 74;
	else if cnccfdid = '13271' then ffqid = 74;
	else if cnccfdid = '13272' then ffqid = 74;
	else if cnccfdid = '13275' then ffqid = 74;
	else if cnccfdid = '13280' then ffqid = 74;
	else if cnccfdid = '13283' then ffqid = 74;
	else if cnccfdid = '13284' then ffqid = 74;
	else if cnccfdid = '13288' then ffqid = 74;
	else if cnccfdid = '13295' then ffqid = 74;
	else if cnccfdid = '13326' then ffqid = 74;
	else if cnccfdid = '13328' then ffqid = 74;
	else if cnccfdid = '13329' then ffqid = 74;
	else if cnccfdid = '13340' then ffqid = 74;
	else if cnccfdid = '13384' then ffqid = 74;
	else if cnccfdid = '13388' then ffqid = 74;
	else if cnccfdid = '13389' then ffqid = 74;
	else if cnccfdid = '13390' then ffqid = 74;
	else if cnccfdid = '13391' then ffqid = 74;
	else if cnccfdid = '13393' then ffqid = 74;
	else if cnccfdid = '13394' then ffqid = 74;
	else if cnccfdid = '13395' then ffqid = 74;
	else if cnccfdid = '13397' then ffqid = 74;
	else if cnccfdid = '13401' then ffqid = 74;
	else if cnccfdid = '13402' then ffqid = 68;
	else if cnccfdid = '13406' then ffqid = 68;
	else if cnccfdid = '13407' then ffqid = 68;
	else if cnccfdid = '13408' then ffqid = 68;
	else if cnccfdid = '13415' then ffqid = 81;
	else if cnccfdid = '13427' then ffqid = 131;
	else if cnccfdid = '13429' then ffqid = 131;
	else if cnccfdid = '13431' then ffqid = 89;
	else if cnccfdid = '13432' then ffqid = 89;
	else if cnccfdid = '13433' then ffqid = 89;
	else if cnccfdid = '13434' then ffqid = 89;
	else if cnccfdid = '13436' then ffqid = 131;
	else if cnccfdid = '13437' then ffqid = 89;
	else if cnccfdid = '13438' then ffqid = 131;
	else if cnccfdid = '13439' then ffqid = 89;
	else if cnccfdid = '13443' then ffqid = 85;
	else if cnccfdid = '13444' then ffqid = 85;
	else if cnccfdid = '13447' then ffqid = 131;
	else if cnccfdid = '13451' then ffqid = 89;
	else if cnccfdid = '13454' then ffqid = 74;
	else if cnccfdid = '13461' then ffqid = 85;
	else if cnccfdid = '13464' then ffqid = 98;
	else if cnccfdid = '13467' then ffqid = 160;
	else if cnccfdid = '13468' then ffqid = 85;
	else if cnccfdid = '13469' then ffqid = 87;
	else if cnccfdid = '13475' then ffqid = 125;
	else if cnccfdid = '13488' then ffqid = 61;
	else if cnccfdid = '13510' then ffqid = 74;
	else if cnccfdid = '13511' then ffqid = 68;
	else if cnccfdid = '13512' then ffqid = 76;
	else if cnccfdid = '13513' then ffqid = 74;
	else if cnccfdid = '13518' then ffqid = 49;
	else if cnccfdid = '13522' then ffqid = 74;
	else if cnccfdid = '13523' then ffqid = 67;
	else if cnccfdid = '13526' then ffqid = 76;
	else if cnccfdid = '13528' then ffqid = 76.1;
	else if cnccfdid = '13536' then ffqid = 39;
	else if cnccfdid = '13556' then ffqid = 89;
	else if cnccfdid = '13562' then ffqid = 90;
	else if cnccfdid = '13590' then ffqid = 8;
	else if cnccfdid = '13591' then ffqid = 8;
	else if cnccfdid = '13595' then ffqid = 67;
	else if cnccfdid = '13596' then ffqid = 94;
	else if cnccfdid = '13597' then ffqid = 68;
	else if cnccfdid = '13598' then ffqid = 75;
	else if cnccfdid = '13599' then ffqid = 79;
	else if cnccfdid = '13604' then ffqid = 74;
	else if cnccfdid = '13609' then ffqid = 67;
	else if cnccfdid = '13610' then ffqid = 79;
	else if cnccfdid = '13619' then ffqid = 40;
	else if cnccfdid = '13627' then ffqid = 79;
	else if cnccfdid = '13629' then ffqid = 79;
	else if cnccfdid = '13906' then ffqid = 61.3;
	else if cnccfdid = '13908' then ffqid = 39;
	else if cnccfdid = '13911' then ffqid = 39;
	else if cnccfdid = '13912' then ffqid = 38;
	else if cnccfdid = '13921' then ffqid = 61.3;
	else if cnccfdid = '13926' then ffqid = 48;
	else if cnccfdid = '13930' then ffqid = 57;
	else if cnccfdid = '13931' then ffqid = 56;
	else if cnccfdid = '13936' then ffqid = 61.4;
	else if cnccfdid = '13937' then ffqid = 61;
	else if cnccfdid = '13943' then ffqid = 97;
	else if cnccfdid = '13947' then ffqid = 36;
	else if cnccfdid = '13973' then ffqid = 87;
	else if cnccfdid = '13975' then ffqid = 87;
	else if cnccfdid = '13976' then ffqid = 87;
	else if cnccfdid = '13978' then ffqid = 86;
	else if cnccfdid = '13996' then ffqid = 29;
	else if cnccfdid = '13998' then ffqid = 104;
	else if cnccfdid = '14000' then ffqid = 85;
	else if cnccfdid = '14002' then ffqid = 89;
	else if cnccfdid = '14003' then ffqid = 163;
	else if cnccfdid = '14004' then ffqid = 163;
	else if cnccfdid = '14005' then ffqid = 95;
	else if cnccfdid = '14006' then ffqid = 29;
	else if cnccfdid = '14009' then ffqid = 116;
	else if cnccfdid = '14010' then ffqid = 16;
	else if cnccfdid = '14026' then ffqid = 8;
	else if cnccfdid = '14027' then ffqid = 160;
	else if cnccfdid = '14028' then ffqid = 8;
	else if cnccfdid = '14048' then ffqid = 67;
	else if cnccfdid = '14055' then ffqid = 125;
	else if cnccfdid = '14056' then ffqid = 125;
	else if cnccfdid = '14059' then ffqid = 116;
	else if cnccfdid = '14098' then ffqid = 88;
	else if cnccfdid = '14099' then ffqid = 88;
	else if cnccfdid = '14100' then ffqid = 88;
	else if cnccfdid = '14129' then ffqid = 66;
	else if cnccfdid = '14130' then ffqid = 67;
	else if cnccfdid = '14131' then ffqid = 97;
	else if cnccfdid = '14144' then ffqid = 103;
	else if cnccfdid = '14145' then ffqid = 100;
	else if cnccfdid = '14146' then ffqid = 103;
	else if cnccfdid = '14154' then ffqid = 153;
	else if cnccfdid = '14161' then ffqid = 8;
	else if cnccfdid = '14163' then ffqid = 125;
	else if cnccfdid = '14164' then ffqid = 125;
	else if cnccfdid = '14166' then ffqid = 126;
	else if cnccfdid = '14167' then ffqid = 131;
	else if cnccfdid = '14173' then ffqid = 21;
	else if cnccfdid = '14174' then ffqid = 33.1;
	else if cnccfdid = '14176' then ffqid = 33.1;
	else if cnccfdid = '14180' then ffqid = 25;
	else if cnccfdid = '14181' then ffqid = 33.1;
	else if cnccfdid = '14182' then ffqid = 33.1;
	else if cnccfdid = '14186' then ffqid = 158;
	else if cnccfdid = '14193' then ffqid = 59;
	else if cnccfdid = '14194' then ffqid = 59;
	else if cnccfdid = '14195' then ffqid = 39;
	else if cnccfdid = '14196' then ffqid = 49;
	else if cnccfdid = '14197' then ffqid = 47;
	else if cnccfdid = '14214' then ffqid = 82;
	else if cnccfdid = '14218' then ffqid = 82;
	else if cnccfdid = '14223' then ffqid = 82;
	else if cnccfdid = '14226' then ffqid = 160;
	else if cnccfdid = '14227' then ffqid = 160;
	else if cnccfdid = '14228' then ffqid = 11;
	else if cnccfdid = '14231' then ffqid = 8;
	else if cnccfdid = '14233' then ffqid = 68;
	else if cnccfdid = '14239' then ffqid = 94;
	else if cnccfdid = '14240' then ffqid = 94;
	else if cnccfdid = '14247' then ffqid = 33.1;
	else if cnccfdid = '14254' then ffqid = 126.1;
	else if cnccfdid = '14261' then ffqid = 125;
	else if cnccfdid = '14265' then ffqid = 160;
	else if cnccfdid = '14271' then ffqid = 121;
	else if cnccfdid = '14596' then ffqid = 112;
	else if cnccfdid = '14600' then ffqid = 10;
	else if cnccfdid = '14601' then ffqid = 76.2;
	else if cnccfdid = '14602' then ffqid = 13;
	else if cnccfdid = '14694' then ffqid = 92;
	else if cnccfdid = '14695' then ffqid = 92;
	else if cnccfdid = '14728' then ffqid = 66;
	else if cnccfdid = '14733' then ffqid = 99;
	else if cnccfdid = '14739' then ffqid = 74;
	else if cnccfdid = '14740' then ffqid = 74;
	else if cnccfdid = '14745' then ffqid = 125;
	else if cnccfdid = '14746' then ffqid = 125;
	else if cnccfdid = '14747' then ffqid = 125;
	else if cnccfdid = '14759' then ffqid = 118;
	else if cnccfdid = '14786' then ffqid = 66;
	else if cnccfdid = '14787' then ffqid = 66;
	else if cnccfdid = '14832' then ffqid = 160;
	else if cnccfdid = '14835' then ffqid = 160;
	else if cnccfdid = '14836' then ffqid = 160;
	else if cnccfdid = '14837' then ffqid = 29;
	else if cnccfdid = '14838' then ffqid = 104;
	else if cnccfdid = '14841' then ffqid = 78;
	else if cnccfdid = '14846' then ffqid = 79;
	else if cnccfdid = '14851' then ffqid = 96;
	else if cnccfdid = '14852' then ffqid = 163;
	else if cnccfdid = '14855' then ffqid = 44;
	else if cnccfdid = '14892' then ffqid = 103;
	else if cnccfdid = '14893' then ffqid = 100;
	else if cnccfdid = '14898' then ffqid = 160;
	else if cnccfdid = '14909' then ffqid = 103;
	else if cnccfdid = '14910' then ffqid = 103;
	else if cnccfdid = '14911' then ffqid = 100;
	else if cnccfdid = '14914' then ffqid = 103;
	else if cnccfdid = '14915' then ffqid = 100;
	else if cnccfdid = '14917' then ffqid = 101;
	else if cnccfdid = '14918' then ffqid = 100;
	else if cnccfdid = '14919' then ffqid = 103;
	else if cnccfdid = '14926' then ffqid = 74;
	else if cnccfdid = '14927' then ffqid = 16;
	else if cnccfdid = '14928' then ffqid = 67;
	else if cnccfdid = '14930' then ffqid = 96;
	else if cnccfdid = '14932' then ffqid = 61;
	else if cnccfdid = '14934' then ffqid = 8;
	else if cnccfdid = '14948' then ffqid = 175;
	else if cnccfdid = '14951' then ffqid = 36;
	else if cnccfdid = '14953' then ffqid = 63;
	else if cnccfdid = '14954' then ffqid = 116;
	else if cnccfdid = '14955' then ffqid = 104;
	else if cnccfdid = '14959' then ffqid = 175;
	else if cnccfdid = '14964' then ffqid = 82;
	else if cnccfdid = '14968' then ffqid = 82;
	else if cnccfdid = '14986' then ffqid = 66;
	else if cnccfdid = '14996' then ffqid = 74;
	else if cnccfdid = '15010' then ffqid = 66;
	else if cnccfdid = '15012' then ffqid = 66;
	else if cnccfdid = '15020' then ffqid = 66;
	else if cnccfdid = '15026' then ffqid = 93;
	else if cnccfdid = '15027' then ffqid = 89;
	else if cnccfdid = '15035' then ffqid = 123;
	else if cnccfdid = '15038' then ffqid = 123;
	else if cnccfdid = '15040' then ffqid = 123;
	else if cnccfdid = '15042' then ffqid = 66;
	else if cnccfdid = '15044' then ffqid = 90;
	else if cnccfdid = '15051' then ffqid = 95;
	else if cnccfdid = '15053' then ffqid = 82;
	else if cnccfdid = '15073' then ffqid = 133;
	else if cnccfdid = '15074' then ffqid = 133;
	else if cnccfdid = '15075' then ffqid = 133;
	else if cnccfdid = '15077' then ffqid = 84;
	else if cnccfdid = '15089' then ffqid = 80;
	else if cnccfdid = '15091' then ffqid = 79;
	else if cnccfdid = '15092' then ffqid = 80;
	else if cnccfdid = '15107' then ffqid = 87;
	else if cnccfdid = '15109' then ffqid = 131;
	else if cnccfdid = '15111' then ffqid = 131;
	else if cnccfdid = '15112' then ffqid = 14;
	else if cnccfdid = '15113' then ffqid = 94;
	else if cnccfdid = '15114' then ffqid = 94;
	else if cnccfdid = '15115' then ffqid = 94;
	else if cnccfdid = '15119' then ffqid = 69;
	else if cnccfdid = '15120' then ffqid = 69;
	else if cnccfdid = '15121' then ffqid = 81;
	else if cnccfdid = '15122' then ffqid = 81;
	else if cnccfdid = '15125' then ffqid = 74;
	else if cnccfdid = '15129' then ffqid = 49;
	else if cnccfdid = '15136' then ffqid = 61.3;
	else if cnccfdid = '15137' then ffqid = 38;
	else if cnccfdid = '15138' then ffqid = 41;
	else if cnccfdid = '15140' then ffqid = 42;
	else if cnccfdid = '15141' then ffqid = 45;
	else if cnccfdid = '15142' then ffqid = 47;
	else if cnccfdid = '15146' then ffqid = 61;
	else if cnccfdid = '15148' then ffqid = 61;
	else if cnccfdid = '15152' then ffqid = 61;
	else if cnccfdid = '15153' then ffqid = 41;
	else if cnccfdid = '15155' then ffqid = 97;
	else if cnccfdid = '15159' then ffqid = 96;
	else if cnccfdid = '15160' then ffqid = 96;
	else if cnccfdid = '15161' then ffqid = 54;
	else if cnccfdid = '15166' then ffqid = 116;
	else if cnccfdid = '15170' then ffqid = 49;
	else if cnccfdid = '15171' then ffqid = 33.1;
	else if cnccfdid = '15175' then ffqid = 61.1;
	else if cnccfdid = '15191' then ffqid = 76.2;
	else if cnccfdid = '15197' then ffqid = 137.1;
	else if cnccfdid = '15198' then ffqid = 139;
	else if cnccfdid = '15199' then ffqid = 137;
	else if cnccfdid = '15201' then ffqid = 74;
	else if cnccfdid = '15202' then ffqid = 74;
	else if cnccfdid = '15204' then ffqid = 20;
	else if cnccfdid = '15206' then ffqid = 124;
	else if cnccfdid = '15207' then ffqid = 160;
	else if cnccfdid = '15208' then ffqid = 160;
	else if cnccfdid = '15209' then ffqid = 123;
	else if cnccfdid = '15210' then ffqid = 123;
	else if cnccfdid = '15212' then ffqid = 123;
	else if cnccfdid = '15215' then ffqid = 90;
	else if cnccfdid = '15217' then ffqid = 90;
	else if cnccfdid = '15229' then ffqid = 137;
	else if cnccfdid = '15236' then ffqid = 66;
	else if cnccfdid = '15237' then ffqid = 2;
	else if cnccfdid = '15239' then ffqid = 119;
	else if cnccfdid = '15242' then ffqid = 124;
	else if cnccfdid = '15243' then ffqid = 125;
	else if cnccfdid = '15277' then ffqid = 74;
	else if cnccfdid = '15280' then ffqid = 74;
	else if cnccfdid = '15281' then ffqid = 74;
	else if cnccfdid = '15282' then ffqid = 74;
	else if cnccfdid = '15283' then ffqid = 74;
	else if cnccfdid = '15284' then ffqid = 80;
	else if cnccfdid = '15285' then ffqid = 80;
	else if cnccfdid = '15287' then ffqid = 74;
	else if cnccfdid = '15289' then ffqid = 74;
	else if cnccfdid = '15290' then ffqid = 74;
	else if cnccfdid = '15291' then ffqid = 66;
	else if cnccfdid = '15292' then ffqid = 67;
	else if cnccfdid = '15293' then ffqid = 67;
	else if cnccfdid = '15294' then ffqid = 67;
	else if cnccfdid = '15311' then ffqid = 74;
	else if cnccfdid = '15312' then ffqid = 8;
	else if cnccfdid = '15313' then ffqid = 8;
	else if cnccfdid = '15315' then ffqid = 78;
	else if cnccfdid = '15316' then ffqid = 76;
	else if cnccfdid = '15324' then ffqid = 33.1;
	else if cnccfdid = '15334' then ffqid = 131;
	else if cnccfdid = '15434' then ffqid = 111;
	else if cnccfdid = '15435' then ffqid = 111;
	else if cnccfdid = '15436' then ffqid = 111;
	else if cnccfdid = '15437' then ffqid = 87;
	else if cnccfdid = '15441' then ffqid = 160;
	else if cnccfdid = '15467' then ffqid = 158;
	else if cnccfdid = '15470' then ffqid = 74;
	else if cnccfdid = '15471' then ffqid = 74;
	else if cnccfdid = '15481' then ffqid = 124;
	else if cnccfdid = '15483' then ffqid = 124;
	else if cnccfdid = '15484' then ffqid = 124;
	else if cnccfdid = '15487' then ffqid = 85;
	else if cnccfdid = '15495' then ffqid = 124;
	else if cnccfdid = '15496' then ffqid = 74;
	else if cnccfdid = '15497' then ffqid = 66;
	else if cnccfdid = '15498' then ffqid = 66;
	else if cnccfdid = '15532' then ffqid = 160;
	else if cnccfdid = '15533' then ffqid = 93;
	else if cnccfdid = '15534' then ffqid = 89;
	else if cnccfdid = '15543' then ffqid = 131;
	else if cnccfdid = '15546' then ffqid = 82;
	else if cnccfdid = '15556' then ffqid = 34;
	else if cnccfdid = '15558' then ffqid = 99;
	else if cnccfdid = '15560' then ffqid = 99;
	else if cnccfdid = '15582' then ffqid = 50;
	else if cnccfdid = '15589' then ffqid = 104;
	else if cnccfdid = '15591' then ffqid = 26;
	else if cnccfdid = '15592' then ffqid = 83;
	else if cnccfdid = '15593' then ffqid = 126;
	else if cnccfdid = '15594' then ffqid = 126;
	else if cnccfdid = '15595' then ffqid = 99;
	else if cnccfdid = '15596' then ffqid = 99;
	else if cnccfdid = '15597' then ffqid = 99;
	else if cnccfdid = '15601' then ffqid = 104;
	else if cnccfdid = '15602' then ffqid = 99;
	else if cnccfdid = '15606' then ffqid = 99;
	else if cnccfdid = '15607' then ffqid = 99;
	else if cnccfdid = '15608' then ffqid = 99;
	else if cnccfdid = '15610' then ffqid = 99;
	else if cnccfdid = '15611' then ffqid = 99;
	else if cnccfdid = '15614' then ffqid = 99;
	else if cnccfdid = '15615' then ffqid = 99;
	else if cnccfdid = '15616' then ffqid = 99;
	else if cnccfdid = '15618' then ffqid = 91;
	else if cnccfdid = '15619' then ffqid = 91;
	else if cnccfdid = '15620' then ffqid = 91;
	else if cnccfdid = '15634' then ffqid = 91;
	else if cnccfdid = '15635' then ffqid = 91;
	else if cnccfdid = '15651' then ffqid = 91;
	else if cnccfdid = '15652' then ffqid = 91;
	else if cnccfdid = '15653' then ffqid = 91;
	else if cnccfdid = '15691' then ffqid = 88;
	else if cnccfdid = '15695' then ffqid = 88;
	else if cnccfdid = '15709' then ffqid = 88;
	else if cnccfdid = '15735' then ffqid = 88;
	else if cnccfdid = '15736' then ffqid = 88;
	else if cnccfdid = '15741' then ffqid = 88;
	else if cnccfdid = '15793' then ffqid = 121;
	else if cnccfdid = '15808' then ffqid = 121;
	else if cnccfdid = '15824' then ffqid = 129;
	else if cnccfdid = '15825' then ffqid = 129;
	else if cnccfdid = '15831' then ffqid = 129;
	else if cnccfdid = '15833' then ffqid = 129;
	else if cnccfdid = '15844' then ffqid = 98;
	else if cnccfdid = '15848' then ffqid = 98;
	else if cnccfdid = '15855' then ffqid = 98;
	else if cnccfdid = '15869' then ffqid = 98;
	else if cnccfdid = '15872' then ffqid = 98;
	else if cnccfdid = '15873' then ffqid = 98;
	else if cnccfdid = '15877' then ffqid = 121;
	else if cnccfdid = '15889' then ffqid = 121;
	else if cnccfdid = '15893' then ffqid = 121;
	else if cnccfdid = '15936' then ffqid = 88;
	else if cnccfdid = '15945' then ffqid = 88;
	else if cnccfdid = '15950' then ffqid = 88;
	else if cnccfdid = '15965' then ffqid = 121;
	else if cnccfdid = '15988' then ffqid = 131;
	else if cnccfdid = '16025' then ffqid = 121;
	else if cnccfdid = '16034' then ffqid = 151;
	else if cnccfdid = '16040' then ffqid = 98;
	else if cnccfdid = '16042' then ffqid = 98;
	else if cnccfdid = '16043' then ffqid = 98;
	else if cnccfdid = '16046' then ffqid = 98;
	else if cnccfdid = '16050' then ffqid = 98;
	else if cnccfdid = '16052' then ffqid = 98;
	else if cnccfdid = '16060' then ffqid = 98;
	else if cnccfdid = '16075' then ffqid = 98;
	else if cnccfdid = '16077' then ffqid = 98;
	else if cnccfdid = '16078' then ffqid = 98;
	else if cnccfdid = '16079' then ffqid = 124;
	else if cnccfdid = '16095' then ffqid = 131;
	else if cnccfdid = '16098' then ffqid = 88;
	else if cnccfdid = '16105' then ffqid = 131;
	else if cnccfdid = '16132' then ffqid = 88;
	else if cnccfdid = '16136' then ffqid = 88;
	else if cnccfdid = '16202' then ffqid = 88;
	else if cnccfdid = '16218' then ffqid = 163;
	else if cnccfdid = '16245' then ffqid = 82;
	else if cnccfdid = '16248' then ffqid = 88;
	else if cnccfdid = '16253' then ffqid = 136;
	else if cnccfdid = '16267' then ffqid = 9;
	else if cnccfdid = '16270' then ffqid = 95;
	else if cnccfdid = '16271' then ffqid = 95;
	else if cnccfdid = '16277' then ffqid = 82;
	else if cnccfdid = '16278' then ffqid = 1;
	else if cnccfdid = '16283' then ffqid = 153;
	else if cnccfdid = '16286' then ffqid = 99;
	else if cnccfdid = '16287' then ffqid = 99;
	else if cnccfdid = '16288' then ffqid = 99;
	else if cnccfdid = '16289' then ffqid = 99;
	else if cnccfdid = '16291' then ffqid = 99;
	else if cnccfdid = '16292' then ffqid = 99;
	else if cnccfdid = '16296' then ffqid = 99;
	else if cnccfdid = '16297' then ffqid = 99;
	else if cnccfdid = '16298' then ffqid = 99;
	else if cnccfdid = '16311' then ffqid = 82;
	else if cnccfdid = '16331' then ffqid = 129;
	else if cnccfdid = '16341' then ffqid = 124;
	else if cnccfdid = '16345' then ffqid = 97;
	else if cnccfdid = '16346' then ffqid = 27;
	else if cnccfdid = '16350' then ffqid = 66;
	else if cnccfdid = '16369' then ffqid = 13;
	else if cnccfdid = '16383' then ffqid = 12;
	else if cnccfdid = '16389' then ffqid = 12;
	else if cnccfdid = '16392' then ffqid = 13;
	else if cnccfdid = '16399' then ffqid = 12;
	else if cnccfdid = '16401' then ffqid = 12;
	else if cnccfdid = '16416' then ffqid = 40;
	else if cnccfdid = '16420' then ffqid = 15;
	else if cnccfdid = '16424' then ffqid = 90;
	else if cnccfdid = '16428' then ffqid = 89;
	else if cnccfdid = '16429' then ffqid = 89;
	else if cnccfdid = '16436' then ffqid = 75;
	else if cnccfdid = '16449' then ffqid = 121;
	else if cnccfdid = '16450' then ffqid = 133;
	else if cnccfdid = '16454' then ffqid = 162;
	else if cnccfdid = '16458' then ffqid = 119;
	else if cnccfdid = '16465' then ffqid = 45;
	else if cnccfdid = '16466' then ffqid = 49;
	else if cnccfdid = '16470' then ffqid = 151;
	else if cnccfdid = '16472' then ffqid = 151;
	else if cnccfdid = '16476' then ffqid = 71;
	else if cnccfdid = '16479' then ffqid = 94;
	else if cnccfdid = '16480' then ffqid = 175;
	else if cnccfdid = '16483' then ffqid = 33.1;
	else if cnccfdid = '16487' then ffqid = 80;
	else if cnccfdid = '16493' then ffqid = 7;
	else if cnccfdid = '16494' then ffqid = 126.1;
	else if cnccfdid = '16495' then ffqid = 126.1;
	else if cnccfdid = '16496' then ffqid = 160;
	else if cnccfdid = '16498' then ffqid = 90;
	else if cnccfdid = '16499' then ffqid = 74;
	else if cnccfdid = '16501' then ffqid = 74;
	else if cnccfdid = '16502' then ffqid = 74;
	else if cnccfdid = '17025' then ffqid = 85;
	else if cnccfdid = '17033' then ffqid = 121;
	else if cnccfdid = '17034' then ffqid = 121;
	else if cnccfdid = '17036' then ffqid = 124;
	else if cnccfdid = '17068' then ffqid = 6;
	else if cnccfdid = '17070' then ffqid = 6;
	else if cnccfdid = '17072' then ffqid = 6;
	else if cnccfdid = '17086' then ffqid = 74;
	else if cnccfdid = '17093' then ffqid = 125;
	else if cnccfdid = '17095' then ffqid = 131;
	else if cnccfdid = '17096' then ffqid = 132;
	else if cnccfdid = '17106' then ffqid = 131;
	else if cnccfdid = '17108' then ffqid = 52;
	else if cnccfdid = '17112' then ffqid = 76;
	else if cnccfdid = '17113' then ffqid = 76;
	else if cnccfdid = '17138' then ffqid = 133;
	else if cnccfdid = '17143' then ffqid = 133;
	else if cnccfdid = '17144' then ffqid = 133;
	else if cnccfdid = '17272' then ffqid = 90;
	else if cnccfdid = '17278' then ffqid = 90;
	else if cnccfdid = '17284' then ffqid = 90;
	else if cnccfdid = '17289' then ffqid = 90;
	else if cnccfdid = '17296' then ffqid = 41;
	else if cnccfdid = '17301' then ffqid = 139.1;
	else if cnccfdid = '17303' then ffqid = 81;
	else if cnccfdid = '17304' then ffqid = 81;
	else if cnccfdid = '17305' then ffqid = 81;
	else if cnccfdid = '17306' then ffqid = 81;
	else if cnccfdid = '17312' then ffqid = 90;
	else if cnccfdid = '17316' then ffqid = 6;
	else if cnccfdid = '17318' then ffqid = 61.3;
	else if cnccfdid = '17319' then ffqid = 74;
	else if cnccfdid = '17320' then ffqid = 68;
	else if cnccfdid = '17321' then ffqid = 131;
	else if cnccfdid = '17322' then ffqid = 85;
	else if cnccfdid = '17324' then ffqid = 160;
	else if cnccfdid = '17336' then ffqid = 73;
	else if cnccfdid = '17347' then ffqid = 67;
	else if cnccfdid = '17350' then ffqid = 48;
	else if cnccfdid = '17356' then ffqid = 158;
	else if cnccfdid = '17364' then ffqid = 107;
	else if cnccfdid = '17365' then ffqid = 76.1;
	else if cnccfdid = '17368' then ffqid = 2;
	else if cnccfdid = '17371' then ffqid = 109;
	else if cnccfdid = '17372' then ffqid = 112;
	else if cnccfdid = '17373' then ffqid = 111;
	else if cnccfdid = '17381' then ffqid = 158;
	else if cnccfdid = '17382' then ffqid = 39;
	else if cnccfdid = '17388' then ffqid = 90;
	else if cnccfdid = '17394' then ffqid = 95;
	else if cnccfdid = '17395' then ffqid = 95;
	else if cnccfdid = '17400' then ffqid = 73;
	else if cnccfdid = '17401' then ffqid = 73;
	else if cnccfdid = '17402' then ffqid = 85;
	else if cnccfdid = '17403' then ffqid = 85;
	else if cnccfdid = '17404' then ffqid = 82;
	else if cnccfdid = '17407' then ffqid = 111;
	else if cnccfdid = '17408' then ffqid = 111;
	else if cnccfdid = '17414' then ffqid = 7;
	else if cnccfdid = '17415' then ffqid = 119;
	else if cnccfdid = '17418' then ffqid = 91;
	else if cnccfdid = '17424' then ffqid = 89;
	else if cnccfdid = '17425' then ffqid = 122;
	else if cnccfdid = '17426' then ffqid = 121;
	else if cnccfdid = '17427' then ffqid = 121;
	else if cnccfdid = '17429' then ffqid = 113;
	else if cnccfdid = '17431' then ffqid = 114;
	else if cnccfdid = '17441' then ffqid = 103;
	else if cnccfdid = '17442' then ffqid = 101;
	else if cnccfdid = '17452' then ffqid = 175;
	else if cnccfdid = '17455' then ffqid = 104;
	else if cnccfdid = '17463' then ffqid = 160;
	else if cnccfdid = '17470' then ffqid = 3;
	else if cnccfdid = '17473' then ffqid = 33.1;
	else if cnccfdid = '17479' then ffqid = 82;
	else if cnccfdid = '17483' then ffqid = 82;
	else if cnccfdid = '17489' then ffqid = 82;
	else if cnccfdid = '17493' then ffqid = 82;
	else if cnccfdid = '17496' then ffqid = 82;
	else if cnccfdid = '17499' then ffqid = 82;
	else if cnccfdid = '17506' then ffqid = 82;
	else if cnccfdid = '17509' then ffqid = 82;
	else if cnccfdid = '17513' then ffqid = 82;
	else if cnccfdid = '17524' then ffqid = 82;
	else if cnccfdid = '17529' then ffqid = 82;
	else if cnccfdid = '17542' then ffqid = 111;
	else if cnccfdid = '17543' then ffqid = 112;
	else if cnccfdid = '17544' then ffqid = 112;
	else if cnccfdid = '17546' then ffqid = 158;
	else if cnccfdid = '17588' then ffqid = 16.2;
	else if cnccfdid = '17590' then ffqid = 16.1;
	else if cnccfdid = '17591' then ffqid = 16;
	else if cnccfdid = '17592' then ffqid = 16.2;
	else if cnccfdid = '17594' then ffqid = 16.1;
	else if cnccfdid = '17598' then ffqid = 16.1;
	else if cnccfdid = '17600' then ffqid = 16;
	else if cnccfdid = '17603' then ffqid = 16.2;
	else if cnccfdid = '17604' then ffqid = 16;
	else if cnccfdid = '17605' then ffqid = 16;
	else if cnccfdid = '17606' then ffqid = 14;
	else if cnccfdid = '17649' then ffqid = 124;
	else if cnccfdid = '17650' then ffqid = 131;
	else if cnccfdid = '17660' then ffqid = 131;
	else if cnccfdid = '17664' then ffqid = 118;
	else if cnccfdid = '17665' then ffqid = 139.1;
	else if cnccfdid = '17666' then ffqid = 139.1;
	else if cnccfdid = '17674' then ffqid = 162;
	else if cnccfdid = '17676' then ffqid = 55;
	else if cnccfdid = '17677' then ffqid = 69;
	else if cnccfdid = '17681' then ffqid = 8;
	else if cnccfdid = '17682' then ffqid = 7;
	else if cnccfdid = '17692' then ffqid = 16;
	else if cnccfdid = '17693' then ffqid = 16.2;
	else if cnccfdid = '17694' then ffqid = 16.2;
	else if cnccfdid = '17696' then ffqid = 16;
	else if cnccfdid = '17728' then ffqid = 131;
	else if cnccfdid = '17739' then ffqid = 104;
	else if cnccfdid = '17765' then ffqid = 131;
	else if cnccfdid = '17785' then ffqid = 74;
	else if cnccfdid = '17786' then ffqid = 73;
	else if cnccfdid = '17787' then ffqid = 73;
	else if cnccfdid = '17790' then ffqid = 66;
	else if cnccfdid = '17797' then ffqid = 160;
	else if cnccfdid = '17799' then ffqid = 8;
	else if cnccfdid = '17840' then ffqid = 61.3;
	else if cnccfdid = '17842' then ffqid = 126.1;
	else if cnccfdid = '17843' then ffqid = 126.1;
	else if cnccfdid = '17844' then ffqid = 126.1;
	else if cnccfdid = '17846' then ffqid = 126.1;
	else if cnccfdid = '17860' then ffqid = 68;
	else if cnccfdid = '17861' then ffqid = 129;
	else if cnccfdid = '17868' then ffqid = 65;
	else if cnccfdid = '17875' then ffqid = 68;
	else if cnccfdid = '17887' then ffqid = 78;
	else if cnccfdid = '17888' then ffqid = 78;
	else if cnccfdid = '17896' then ffqid = 70;
	else if cnccfdid = '17897' then ffqid = 70;
	else if cnccfdid = '17898' then ffqid = 70;
	else if cnccfdid = '17910' then ffqid = 64;
	else if cnccfdid = '17916' then ffqid = 64;
	else if cnccfdid = '17917' then ffqid = 64;
	else if cnccfdid = '17919' then ffqid = 64;
	else if cnccfdid = '17922' then ffqid = 16;
	else if cnccfdid = '17976' then ffqid = 65;
	else if cnccfdid = '17981' then ffqid = 71;
	else if cnccfdid = '17987' then ffqid = 65;
	else if cnccfdid = '18015' then ffqid = 139;
	else if cnccfdid = '18016' then ffqid = 71;
	else if cnccfdid = '18018' then ffqid = 98;
	else if cnccfdid = '18024' then ffqid = 98;
	else if cnccfdid = '18028' then ffqid = 98;
	else if cnccfdid = '18038' then ffqid = 98;
	else if cnccfdid = '18046' then ffqid = 163;
	else if cnccfdid = '18061' then ffqid = 75;
	else if cnccfdid = '18150' then ffqid = 98;
	else if cnccfdid = '18152' then ffqid = 98;
	else if cnccfdid = '18167' then ffqid = 98;
	else if cnccfdid = '18172' then ffqid = 98;
	else if cnccfdid = '18173' then ffqid = 98;
	else if cnccfdid = '18174' then ffqid = 98;
	else if cnccfdid = '18202' then ffqid = 128;
	else if cnccfdid = '18232' then ffqid = 8;
	else if cnccfdid = '18234' then ffqid = 114;
	else if cnccfdid = '18235' then ffqid = 126;
	else if cnccfdid = '18241' then ffqid = 160;
	else if cnccfdid = '18247' then ffqid = 78;
	else if cnccfdid = '18249' then ffqid = 78;
	else if cnccfdid = '18250' then ffqid = 78;
	else if cnccfdid = '18252' then ffqid = 78;
	else if cnccfdid = '18282' then ffqid = 81;
	else if cnccfdid = '18291' then ffqid = 136;
	else if cnccfdid = '18295' then ffqid = 118;
	else if cnccfdid = '18297' then ffqid = 118;
	else if cnccfdid = '18309' then ffqid = 116;
	else if cnccfdid = '18310' then ffqid = 118;
	else if cnccfdid = '18313' then ffqid = 118;
	else if cnccfdid = '18317' then ffqid = 119;
	else if cnccfdid = '18322' then ffqid = 78;
	else if cnccfdid = '18326' then ffqid = 98;
	else if cnccfdid = '18333' then ffqid = 118;
	else if cnccfdid = '18334' then ffqid = 117;
	else if cnccfdid = '18335' then ffqid = 116;
	else if cnccfdid = '18341' then ffqid = 119;
	else if cnccfdid = '18346' then ffqid = 119;
	else if cnccfdid = '18358' then ffqid = 119;
	else if cnccfdid = '18359' then ffqid = 119;
	else if cnccfdid = '18361' then ffqid = 160;
	else if cnccfdid = '18374' then ffqid = 39;
	else if cnccfdid = '18378' then ffqid = 39;
	else if cnccfdid = '18383' then ffqid = 175;
	else if cnccfdid = '18384' then ffqid = 163;
	else if cnccfdid = '18387' then ffqid = 94;
	else if cnccfdid = '18389' then ffqid = 72;
	else if cnccfdid = '18392' then ffqid = 40;
	else if cnccfdid = '18398' then ffqid = 75;
	else if cnccfdid = '18403' then ffqid = 74;
	else if cnccfdid = '18404' then ffqid = 75;
	else if cnccfdid = '18406' then ffqid = 75;
	else if cnccfdid = '18407' then ffqid = 75;
	else if cnccfdid = '18408' then ffqid = 160;
	else if cnccfdid = '18410' then ffqid = 104;
	else if cnccfdid = '18414' then ffqid = 84;
	else if cnccfdid = '18415' then ffqid = 40;
	else if cnccfdid = '18416' then ffqid = 40;
	else if cnccfdid = '18417' then ffqid = 162;
	else if cnccfdid = '18419' then ffqid = 92;
	else if cnccfdid = '18420' then ffqid = 175;
	else if cnccfdid = '18421' then ffqid = 16.1;
	else if cnccfdid = '18422' then ffqid = 16.1;
	else if cnccfdid = '18425' then ffqid = 160;
	else if cnccfdid = '18428' then ffqid = 74;
	else if cnccfdid = '18429' then ffqid = 49;
	else if cnccfdid = '18434' then ffqid = 125;
	else if cnccfdid = '18440' then ffqid = 61.3;
	else if cnccfdid = '18442' then ffqid = 34;
	else if cnccfdid = '18443' then ffqid = 34;
	else if cnccfdid = '18444' then ffqid = 61.3;
	else if cnccfdid = '18446' then ffqid = 34;
	else if cnccfdid = '18447' then ffqid = 160;
	else if cnccfdid = '18449' then ffqid = 61.3;
	else if cnccfdid = '18450' then ffqid = 57;
	else if cnccfdid = '18451' then ffqid = 61.3;
	else if cnccfdid = '18452' then ffqid = 61.3;
	else if cnccfdid = '18454' then ffqid = 75;
	else if cnccfdid = '18455' then ffqid = 75;
	else if cnccfdid = '18456' then ffqid = 75;
	else if cnccfdid = '18457' then ffqid = 75;
	else if cnccfdid = '18458' then ffqid = 75;
	else if cnccfdid = '18461' then ffqid = 76;
	else if cnccfdid = '18462' then ffqid = 75;
	else if cnccfdid = '18537' then ffqid = 142;
	else if cnccfdid = '18538' then ffqid = 142;
	else if cnccfdid = '18539' then ffqid = 142;
	else if cnccfdid = '18552' then ffqid = 142;
	else if cnccfdid = '18558' then ffqid = 142;
	else if cnccfdid = '18565' then ffqid = 49;
	else if cnccfdid = '18599' then ffqid = 74;
	else if cnccfdid = '18601' then ffqid = 66;
	else if cnccfdid = '18677' then ffqid = 74;
	else if cnccfdid = '18700' then ffqid = 33.1;
	else if cnccfdid = '18899' then ffqid = 20;
	else if cnccfdid = '18934' then ffqid = 81;
	else if cnccfdid = '18964' then ffqid = 74;
	else if cnccfdid = '18978' then ffqid = 74;
	else if cnccfdid = '18986' then ffqid = 74;
	else if cnccfdid = '18992' then ffqid = 75;
	else if cnccfdid = '18996' then ffqid = 160;
	else if cnccfdid = '19026' then ffqid = 41;
	else if cnccfdid = '19068' then ffqid = 85;
	else if cnccfdid = '19078' then ffqid = 16.1;
	else if cnccfdid = '19079' then ffqid = 16.1;
	else if cnccfdid = '19082' then ffqid = 16.1;
	else if cnccfdid = '19083' then ffqid = 131;
	else if cnccfdid = '19091' then ffqid = 61.3;
	else if cnccfdid = '19116' then ffqid = 119;
	else if cnccfdid = '19125' then ffqid = 39;
	else if cnccfdid = '19166' then ffqid = 74;
	else if cnccfdid = '19167' then ffqid = 74;
	else if cnccfdid = '19198' then ffqid = 82;
	else if cnccfdid = '19208' then ffqid = 66;
	else if cnccfdid = '19216' then ffqid = 74;
	else if cnccfdid = '19217' then ffqid = 129;
	else if cnccfdid = '19219' then ffqid = 129;
	else if cnccfdid = '19221' then ffqid = 128;
	else if cnccfdid = '19227' then ffqid = 66;
	else if cnccfdid = '19241' then ffqid = 104;
	else if cnccfdid = '19242' then ffqid = 37;
	else if cnccfdid = '19246' then ffqid = 37;
	else if cnccfdid = '19247' then ffqid = 37;
	else if cnccfdid = '19248' then ffqid = 37;
	else if cnccfdid = '19249' then ffqid = 37;
	else if cnccfdid = '19252' then ffqid = 37;
	else if cnccfdid = '19253' then ffqid = 37;
	else if cnccfdid = '19260' then ffqid = 61.3;
	else if cnccfdid = '19262' then ffqid = 20;
	else if cnccfdid = '19265' then ffqid = 175;
	else if cnccfdid = '19267' then ffqid = 160;
	else if cnccfdid = '19268' then ffqid = 95;
	else if cnccfdid = '19272' then ffqid = 39;
	else if cnccfdid = '19273' then ffqid = 50;
	else if cnccfdid = '19280' then ffqid = 154;
	else if cnccfdid = '19283' then ffqid = 97;
	else if cnccfdid = '19284' then ffqid = 97;
	else if cnccfdid = '19287' then ffqid = 160;
	else if cnccfdid = '19289' then ffqid = 160;
	else if cnccfdid = '19290' then ffqid = 160;
	else if cnccfdid = '19291' then ffqid = 61.3;
	else if cnccfdid = '19352' then ffqid = 66;
	else if cnccfdid = '19353' then ffqid = 74;
	else if cnccfdid = '19361' then ffqid = 66;
	else if cnccfdid = '19363' then ffqid = 74;
	else if cnccfdid = '19364' then ffqid = 74;
	else if cnccfdid = '19398' then ffqid = 160;
	else if cnccfdid = '19425' then ffqid = 74;
	else if cnccfdid = '19427' then ffqid = 74;
	else if cnccfdid = '19432' then ffqid = 153;
	else if cnccfdid = '19589' then ffqid = 121;
	else if cnccfdid = '19649' then ffqid = 96;
	else if cnccfdid = '19660' then ffqid = 114;
	else if cnccfdid = '19662' then ffqid = 112;
	else if cnccfdid = '19665' then ffqid = 160;
	else if cnccfdid = '19676' then ffqid = 121;
	else if cnccfdid = '19683' then ffqid = 121;
	else if cnccfdid = '19687' then ffqid = 121;
	else if cnccfdid = '19688' then ffqid = 121;
	else if cnccfdid = '19689' then ffqid = 121;
	else if cnccfdid = '19690' then ffqid = 121;
	else if cnccfdid = '19691' then ffqid = 121;
	else if cnccfdid = '19692' then ffqid = 121;
	else if cnccfdid = '19699' then ffqid = 121;
	else if cnccfdid = '19710' then ffqid = 121;
	else if cnccfdid = '19714' then ffqid = 121;
	else if cnccfdid = '19751' then ffqid = 121;
	else if cnccfdid = '19779' then ffqid = 121;
	else if cnccfdid = '19782' then ffqid = 121;
	else if cnccfdid = '19787' then ffqid = 121;
	else if cnccfdid = '19797' then ffqid = 121;
	else if cnccfdid = '19810' then ffqid = 121;
	else if cnccfdid = '19839' then ffqid = 121;
	else if cnccfdid = '19867' then ffqid = 121;
	else if cnccfdid = '19871' then ffqid = 121;
	else if cnccfdid = '19880' then ffqid = 121;
	else if cnccfdid = '19883' then ffqid = 121;
	else if cnccfdid = '19884' then ffqid = 121;
	else if cnccfdid = '19894' then ffqid = 121;
	else if cnccfdid = '19912' then ffqid = 121;
	else if cnccfdid = '19954' then ffqid = 121;
	else if cnccfdid = '19985' then ffqid = 121;
	else if cnccfdid = '20005' then ffqid = 121;
	else if cnccfdid = '20007' then ffqid = 121;
	else if cnccfdid = '20035' then ffqid = 121;
	else if cnccfdid = '20043' then ffqid = 121;
	else if cnccfdid = '20049' then ffqid = 121;
	else if cnccfdid = '20062' then ffqid = 121;
	else if cnccfdid = '20093' then ffqid = 121;
	else if cnccfdid = '20155' then ffqid = 121;
	else if cnccfdid = '20167' then ffqid = 121;
	else if cnccfdid = '20215' then ffqid = 121;
	else if cnccfdid = '20226' then ffqid = 94;
	else if cnccfdid = '20237' then ffqid = 94;
	else if cnccfdid = '20248' then ffqid = 121;
	else if cnccfdid = '20261' then ffqid = 74;
	else if cnccfdid = '20262' then ffqid = 66;
	else if cnccfdid = '20270' then ffqid = 121;
	else if cnccfdid = '20293' then ffqid = 70;
	else if cnccfdid = '20316' then ffqid = 121;
	else if cnccfdid = '20334' then ffqid = 74;
	else if cnccfdid = '20362' then ffqid = 120;
	else if cnccfdid = '20420' then ffqid = 121;
	else if cnccfdid = '20421' then ffqid = 121;
	else if cnccfdid = '20422' then ffqid = 121;
	else if cnccfdid = '20438' then ffqid = 67;
	else if cnccfdid = '20458' then ffqid = 121;
	else if cnccfdid = '20485' then ffqid = 63;
	else if cnccfdid = '20486' then ffqid = 75;
	else if cnccfdid = '20496' then ffqid = 29;
	else if cnccfdid = '20508' then ffqid = 115.1;
	else if cnccfdid = '20510' then ffqid = 61.3;
	else if cnccfdid = '20511' then ffqid = 160;
	else if cnccfdid = '20512' then ffqid = 160;
	else if cnccfdid = '20513' then ffqid = 134;
	else if cnccfdid = '20520' then ffqid = 88;
	else if cnccfdid = '20522' then ffqid = 88;
	else if cnccfdid = '20523' then ffqid = 90;
	else if cnccfdid = '20528' then ffqid = 88;
	else if cnccfdid = '20529' then ffqid = 88;
	else if cnccfdid = '20531' then ffqid = 88;
	else if cnccfdid = '20536' then ffqid = 88;
	else if cnccfdid = '20537' then ffqid = 88;
	else if cnccfdid = '20538' then ffqid = 88;
	else if cnccfdid = '20539' then ffqid = 88;
	else if cnccfdid = '20540' then ffqid = 88;
	else if cnccfdid = '20556' then ffqid = 89;
	else if cnccfdid = '20589' then ffqid = 88;
	else if cnccfdid = '20596' then ffqid = 88;
	else if cnccfdid = '20604' then ffqid = 88;
	else if cnccfdid = '20614' then ffqid = 88;
	else if cnccfdid = '20619' then ffqid = 88;
	else if cnccfdid = '20620' then ffqid = 88;
	else if cnccfdid = '20634' then ffqid = 88;
	else if cnccfdid = '20635' then ffqid = 88;
	else if cnccfdid = '20637' then ffqid = 88;
	else if cnccfdid = '20638' then ffqid = 88;
	else if cnccfdid = '20642' then ffqid = 88;
	else if cnccfdid = '20658' then ffqid = 88;
	else if cnccfdid = '20660' then ffqid = 88;
	else if cnccfdid = '20662' then ffqid = 88;
	else if cnccfdid = '20663' then ffqid = 88;
	else if cnccfdid = '20676' then ffqid = 88;
	else if cnccfdid = '20680' then ffqid = 88;
	else if cnccfdid = '20684' then ffqid = 88;
	else if cnccfdid = '20685' then ffqid = 88;
	else if cnccfdid = '20686' then ffqid = 88;
	else if cnccfdid = '20687' then ffqid = 88;
	else if cnccfdid = '20697' then ffqid = 88;
	else if cnccfdid = '20698' then ffqid = 88;
	else if cnccfdid = '20705' then ffqid = 88;
	else if cnccfdid = '20721' then ffqid = 88;
	else if cnccfdid = '20726' then ffqid = 88;
	else if cnccfdid = '20727' then ffqid = 88;
	else if cnccfdid = '20728' then ffqid = 88;
	else if cnccfdid = '20746' then ffqid = 88;
	else if cnccfdid = '20750' then ffqid = 88;
	else if cnccfdid = '20764' then ffqid = 88;
	else if cnccfdid = '20779' then ffqid = 88;
	else if cnccfdid = '20780' then ffqid = 88;
	else if cnccfdid = '20781' then ffqid = 88;
	else if cnccfdid = '20794' then ffqid = 88;
	else if cnccfdid = '20813' then ffqid = 88;
	else if cnccfdid = '20828' then ffqid = 88;
	else if cnccfdid = '20829' then ffqid = 88;
	else if cnccfdid = '20881' then ffqid = 88;
	else if cnccfdid = '20885' then ffqid = 88;
	else if cnccfdid = '20911' then ffqid = 88;
	else if cnccfdid = '20960' then ffqid = 88;
	else if cnccfdid = '21000' then ffqid = 88;
	else if cnccfdid = '21004' then ffqid = 160;
	else if cnccfdid = '21007' then ffqid = 160;
	else if cnccfdid = '21012' then ffqid = 160;
	else if cnccfdid = '21016' then ffqid = 160;
	else if cnccfdid = '21017' then ffqid = 160;
	else if cnccfdid = '21018' then ffqid = 160;
	else if cnccfdid = '21019' then ffqid = 160;
	else if cnccfdid = '21028' then ffqid = 160;
	else if cnccfdid = '21029' then ffqid = 160;
	else if cnccfdid = '21071' then ffqid = 29;
	else if cnccfdid = '21079' then ffqid = 29;
	else if cnccfdid = '21082' then ffqid = 29;
	else if cnccfdid = '21083' then ffqid = 29;
	else if cnccfdid = '21101' then ffqid = 29;
	else if cnccfdid = '21104' then ffqid = 29;
	else if cnccfdid = '21106' then ffqid = 29;
	else if cnccfdid = '21112' then ffqid = 104;
	else if cnccfdid = '21125' then ffqid = 29;
	else if cnccfdid = '21128' then ffqid = 29;
	else if cnccfdid = '21129' then ffqid = 29;
	else if cnccfdid = '21131' then ffqid = 29;
	else if cnccfdid = '21135' then ffqid = 79;
	else if cnccfdid = '21141' then ffqid = 94;
	else if cnccfdid = '21142' then ffqid = 66;
	else if cnccfdid = '21144' then ffqid = 94;
	else if cnccfdid = '21157' then ffqid = 104;
	else if cnccfdid = '21172' then ffqid = 29;
	else if cnccfdid = '21173' then ffqid = 29;
	else if cnccfdid = '21175' then ffqid = 29;
	else if cnccfdid = '21177' then ffqid = 29;
	else if cnccfdid = '21189' then ffqid = 104;
	else if cnccfdid = '21192' then ffqid = 104;
	else if cnccfdid = '21195' then ffqid = 160;
	else if cnccfdid = '21200' then ffqid = 104;
	else if cnccfdid = '21205' then ffqid = 29;
	else if cnccfdid = '21210' then ffqid = 104;
	else if cnccfdid = '21252' then ffqid = 104;
	else if cnccfdid = '21253' then ffqid = 104;
	else if cnccfdid = '21259' then ffqid = 104;
	else if cnccfdid = '21269' then ffqid = 91;
	else if cnccfdid = '21279' then ffqid = 66;
	else if cnccfdid = '21287' then ffqid = 74;
	else if cnccfdid = '21292' then ffqid = 74;
	else if cnccfdid = '21413' then ffqid = 121;
	else if cnccfdid = '21414' then ffqid = 121;
	else if cnccfdid = '21418' then ffqid = 121;
	else if cnccfdid = '21423' then ffqid = 104;
	else if cnccfdid = '21434' then ffqid = 104;
	else if cnccfdid = '21437' then ffqid = 99;
	else if cnccfdid = '21438' then ffqid = 16.1;
	else if cnccfdid = '21439' then ffqid = 82;
	else if cnccfdid = '21440' then ffqid = 160;
	else if cnccfdid = '21441' then ffqid = 91;
	else if cnccfdid = '21457' then ffqid = 104;
	else if cnccfdid = '21470' then ffqid = 74;
	else if cnccfdid = '21471' then ffqid = 163;
	else if cnccfdid = '21473' then ffqid = 160;
	else if cnccfdid = '21476' then ffqid = 84;
	else if cnccfdid = '21493' then ffqid = 133;
	else if cnccfdid = '21499' then ffqid = 133;
	else if cnccfdid = '21512' then ffqid = 111;
	else if cnccfdid = '21529' then ffqid = 104;
	else if cnccfdid = '21533' then ffqid = 16.1;
	else if cnccfdid = '21602' then ffqid = 133;
	else if cnccfdid = '21621' then ffqid = 61.3;
	else if cnccfdid = '21622' then ffqid = 59;
	else if cnccfdid = '21628' then ffqid = 158;
	else if cnccfdid = '21630' then ffqid = 158;
	else if cnccfdid = '21632' then ffqid = 146;
	else if cnccfdid = '21633' then ffqid = 158;
	else if cnccfdid = '21642' then ffqid = 160;
	else if cnccfdid = '21645' then ffqid = 160;
	else if cnccfdid = '21646' then ffqid = 160;
	else if cnccfdid = '21647' then ffqid = 160;
	else if cnccfdid = '21648' then ffqid = 160;
	else if cnccfdid = '21649' then ffqid = 160;
	else if cnccfdid = '21650' then ffqid = 160;
	else if cnccfdid = '21651' then ffqid = 74;
	else if cnccfdid = '21652' then ffqid = 49;
	else if cnccfdid = '21653' then ffqid = 126.1;
	else if cnccfdid = '21658' then ffqid = 88;
	else if cnccfdid = '21659' then ffqid = 74;
	else if cnccfdid = '21662' then ffqid = 149;
	else if cnccfdid = '21664' then ffqid = 57;
	else if cnccfdid = '21674' then ffqid = 160;
	else if cnccfdid = '21689' then ffqid = 14;
	else if cnccfdid = '21690' then ffqid = 5;
	else if cnccfdid = '21709' then ffqid = 12;
	else if cnccfdid = '21714' then ffqid = 12;
	else if cnccfdid = '21741' then ffqid = 12;
	else if cnccfdid = '21744' then ffqid = 49;
	else if cnccfdid = '21750' then ffqid = 13;
	else if cnccfdid = '21768' then ffqid = 13;
	else if cnccfdid = '21775' then ffqid = 99;
	else if cnccfdid = '21777' then ffqid = 85;
	else if cnccfdid = '21793' then ffqid = 6;
	else if cnccfdid = '21798' then ffqid = 124;
	else if cnccfdid = '21799' then ffqid = 89;
	else if cnccfdid = '21803' then ffqid = 74;
	else if cnccfdid = '21805' then ffqid = 74;
	else if cnccfdid = '21807' then ffqid = 74;
	else if cnccfdid = '21809' then ffqid = 74;
	else if cnccfdid = '21811' then ffqid = 74;
	else if cnccfdid = '21813' then ffqid = 74;
	else if cnccfdid = '21815' then ffqid = 66;
	else if cnccfdid = '21823' then ffqid = 74;
	else if cnccfdid = '21827' then ffqid = 66;
	else if cnccfdid = '21829' then ffqid = 66;
	else if cnccfdid = '21836' then ffqid = 66;
	else if cnccfdid = '21840' then ffqid = 103;
	else if cnccfdid = '21841' then ffqid = 100;
	else if cnccfdid = '21846' then ffqid = 148;
	else if cnccfdid = '21847' then ffqid = 160;
	else if cnccfdid = '21848' then ffqid = 146;
	else if cnccfdid = '21849' then ffqid = 149;
	else if cnccfdid = '21868' then ffqid = 29;
	else if cnccfdid = '21869' then ffqid = 29;
	else if cnccfdid = '21870' then ffqid = 58;
	else if cnccfdid = '21873' then ffqid = 29;
	else if cnccfdid = '21875' then ffqid = 29;
	else if cnccfdid = '21876' then ffqid = 29;
	else if cnccfdid = '21880' then ffqid = 29;
	else if cnccfdid = '21881' then ffqid = 29;
	else if cnccfdid = '21884' then ffqid = 5;
	else if cnccfdid = '21885' then ffqid = 15;
	else if cnccfdid = '21889' then ffqid = 29;
	else if cnccfdid = '21900' then ffqid = 66;
	else if cnccfdid = '21911' then ffqid = 73;
	else if cnccfdid = '21914' then ffqid = 96;
	else if cnccfdid = '21918' then ffqid = 98;
	else if cnccfdid = '21922' then ffqid = 74;
	else if cnccfdid = '21999' then ffqid = 99;
	else if cnccfdid = '22000' then ffqid = 99;
	else if cnccfdid = '22004' then ffqid = 99;
	else if cnccfdid = '22009' then ffqid = 99;
	else if cnccfdid = '22010' then ffqid = 99;
	else if cnccfdid = '22018' then ffqid = 99;
	else if cnccfdid = '22019' then ffqid = 99;
	else if cnccfdid = '22022' then ffqid = 99;
	else if cnccfdid = '22034' then ffqid = 12;
	else if cnccfdid = '22040' then ffqid = 124;
	else if cnccfdid = '22042' then ffqid = 160;
	else if cnccfdid = '22043' then ffqid = 71;
	else if cnccfdid = '22044' then ffqid = 160;
	else if cnccfdid = '22047' then ffqid = 42;
	else if cnccfdid = '22056' then ffqid = 82;
	else if cnccfdid = '22068' then ffqid = 82;
	else if cnccfdid = '22097' then ffqid = 61.3;
	else if cnccfdid = '22098' then ffqid = 59;
	else if cnccfdid = '22104' then ffqid = 124;
	else if cnccfdid = '22123' then ffqid = 82;
	else if cnccfdid = '22143' then ffqid = 82;
	else if cnccfdid = '22144' then ffqid = 82;
	else if cnccfdid = '22150' then ffqid = 82;
	else if cnccfdid = '22156' then ffqid = 82;
	else if cnccfdid = '22160' then ffqid = 82;
	else if cnccfdid = '22161' then ffqid = 82;
	else if cnccfdid = '22168' then ffqid = 82;
	else if cnccfdid = '22183' then ffqid = 82;
	else if cnccfdid = '22202' then ffqid = 82;
	else if cnccfdid = '22207' then ffqid = 82;
	else if cnccfdid = '22213' then ffqid = 82;
	else if cnccfdid = '22234' then ffqid = 133;
	else if cnccfdid = '22531' then ffqid = 8;
	else if cnccfdid = '22532' then ffqid = 8;
	else if cnccfdid = '22533' then ffqid = 158;
	else if cnccfdid = '22546' then ffqid = 8;
	else if cnccfdid = '22564' then ffqid = 87;
	else if cnccfdid = '22565' then ffqid = 87;
	else if cnccfdid = '22569' then ffqid = 120;
	else if cnccfdid = '22570' then ffqid = 121;
	else if cnccfdid = '22571' then ffqid = 124;
	else if cnccfdid = '22572' then ffqid = 124;
	else if cnccfdid = '22573' then ffqid = 163;
	else if cnccfdid = '22574' then ffqid = 19;
	else if cnccfdid = '22575' then ffqid = 19;
	else if cnccfdid = '22577' then ffqid = 81;
	else if cnccfdid = '22578' then ffqid = 68;
	else if cnccfdid = '22579' then ffqid = 98;
	else if cnccfdid = '22581' then ffqid = 98;
	else if cnccfdid = '22583' then ffqid = 87;
	else if cnccfdid = '22585' then ffqid = 124;
	else if cnccfdid = '22586' then ffqid = 124;
	else if cnccfdid = '22587' then ffqid = 153;
	else if cnccfdid = '22588' then ffqid = 124;
	else if cnccfdid = '22589' then ffqid = 124;
	else if cnccfdid = '22594' then ffqid = 124;
	else if cnccfdid = '22595' then ffqid = 124;
	else if cnccfdid = '22597' then ffqid = 124;
	else if cnccfdid = '22598' then ffqid = 124;
	else if cnccfdid = '22599' then ffqid = 124;
	else if cnccfdid = '22600' then ffqid = 124;
	else if cnccfdid = '22601' then ffqid = 124;
	else if cnccfdid = '22603' then ffqid = 131;
	else if cnccfdid = '22606' then ffqid = 125;
	else if cnccfdid = '22607' then ffqid = 125;
	else if cnccfdid = '22608' then ffqid = 125;
	else if cnccfdid = '22610' then ffqid = 81;
	else if cnccfdid = '22611' then ffqid = 68;
	else if cnccfdid = '22612' then ffqid = 82;
	else if cnccfdid = '22617' then ffqid = 82;
	else if cnccfdid = '22618' then ffqid = 82;
	else if cnccfdid = '22636' then ffqid = 7;
	else if cnccfdid = '22651' then ffqid = 7;
	else if cnccfdid = '22654' then ffqid = 7;
	else if cnccfdid = '22655' then ffqid = 7;
	else if cnccfdid = '22657' then ffqid = 7;
	else if cnccfdid = '22673' then ffqid = 7;
	else if cnccfdid = '22674' then ffqid = 7;
	else if cnccfdid = '22675' then ffqid = 7;
	else if cnccfdid = '22676' then ffqid = 8;
	else if cnccfdid = '22681' then ffqid = 7;
	else if cnccfdid = '22685' then ffqid = 9;
	else if cnccfdid = '22686' then ffqid = 7;
	else if cnccfdid = '22687' then ffqid = 9;
	else if cnccfdid = '22689' then ffqid = 7;
	else if cnccfdid = '22696' then ffqid = 81;
	else if cnccfdid = '22697' then ffqid = 104;
	else if cnccfdid = '22698' then ffqid = 59;
	else if cnccfdid = '22701' then ffqid = 160;
	else if cnccfdid = '22727' then ffqid = 8;
	else if cnccfdid = '22728' then ffqid = 8;
	else if cnccfdid = '22742' then ffqid = 8;
	else if cnccfdid = '22790' then ffqid = 8;
	else if cnccfdid = '22809' then ffqid = 7;
	else if cnccfdid = '22820' then ffqid = 8;
	else if cnccfdid = '22821' then ffqid = 8;
	else if cnccfdid = '22880' then ffqid = 8;
	else if cnccfdid = '22895' then ffqid = 8;
	else if cnccfdid = '22897' then ffqid = 8;
	else if cnccfdid = '22907' then ffqid = 7;
	else if cnccfdid = '22935' then ffqid = 128;
	else if cnccfdid = '22936' then ffqid = 128;
	else if cnccfdid = '22937' then ffqid = 128;
	else if cnccfdid = '22939' then ffqid = 129;
	else if cnccfdid = '23049' then ffqid = 44;
	else if cnccfdid = '23090' then ffqid = 131;
	else if cnccfdid = '23144' then ffqid = 124;
	else if cnccfdid = '23145' then ffqid = 131;
	else if cnccfdid = '23146' then ffqid = 131;
	else if cnccfdid = '23157' then ffqid = 131;
	else if cnccfdid = '23194' then ffqid = 121;
	else if cnccfdid = '23196' then ffqid = 7;
	else if cnccfdid = '23211' then ffqid = 68;
	else if cnccfdid = '23217' then ffqid = 72;
	else if cnccfdid = '23223' then ffqid = 39;
	else if cnccfdid = '23224' then ffqid = 39;
	else if cnccfdid = '23225' then ffqid = 127;
	else if cnccfdid = '23227' then ffqid = 139;
	else if cnccfdid = '23230' then ffqid = 33.1;
	else if cnccfdid = '23248' then ffqid = 67;
	else if cnccfdid = '23286' then ffqid = 16.1;
	else if cnccfdid = '23287' then ffqid = 16.2;
	else if cnccfdid = '23295' then ffqid = 16;
	else if cnccfdid = '23298' then ffqid = 16.2;
	else if cnccfdid = '23300' then ffqid = 16.2;
	else if cnccfdid = '23302' then ffqid = 16.2;
	else if cnccfdid = '23315' then ffqid = 16.2;
	else if cnccfdid = '23316' then ffqid = 16.2;
	else if cnccfdid = '23318' then ffqid = 16.1;
	else if cnccfdid = '23444' then ffqid = 16.1;
	else if cnccfdid = '23445' then ffqid = 16.1;
	else if cnccfdid = '23453' then ffqid = 16.2;
	else if cnccfdid = '23458' then ffqid = 16.1;
	else if cnccfdid = '23459' then ffqid = 16.3;
	else if cnccfdid = '23476' then ffqid = 16.2;
	else if cnccfdid = '23478' then ffqid = 16.2;
	else if cnccfdid = '23482' then ffqid = 16.2;
	else if cnccfdid = '23484' then ffqid = 16.2;
	else if cnccfdid = '23490' then ffqid = 16.1;
	else if cnccfdid = '23517' then ffqid = 16.1;
	else if cnccfdid = '23519' then ffqid = 16.1;
	else if cnccfdid = '23539' then ffqid = 16.1;
	else if cnccfdid = '23541' then ffqid = 16.2;
	else if cnccfdid = '23547' then ffqid = 16.1;
	else if cnccfdid = '23605' then ffqid = 16.1;
	else if cnccfdid = '23606' then ffqid = 16.1;
	else if cnccfdid = '23617' then ffqid = 16.1;
	else if cnccfdid = '23618' then ffqid = 16.1;
	else if cnccfdid = '23623' then ffqid = 16.2;
	else if cnccfdid = '23624' then ffqid = 16.1;
	else if cnccfdid = '23625' then ffqid = 16.1;
	else if cnccfdid = '23626' then ffqid = 16.1;
	else if cnccfdid = '23627' then ffqid = 16.2;
	else if cnccfdid = '23628' then ffqid = 16.1;
	else if cnccfdid = '23648' then ffqid = 16.1;
	else if cnccfdid = '23651' then ffqid = 16.1;
	else if cnccfdid = '23666' then ffqid = 16.1;
	else if cnccfdid = '23668' then ffqid = 16.1;
	else if cnccfdid = '23671' then ffqid = 16.2;
	else if cnccfdid = '23681' then ffqid = 16.2;
	else if cnccfdid = '23684' then ffqid = 16.2;
	else if cnccfdid = '23721' then ffqid = 16.1;
	else if cnccfdid = '23722' then ffqid = 16.1;
	else if cnccfdid = '23746' then ffqid = 10;
	else if cnccfdid = '23748' then ffqid = 9;
	else if cnccfdid = '23749' then ffqid = 9;
	else if cnccfdid = '23750' then ffqid = 10;
	else if cnccfdid = '23753' then ffqid = 9;
	else if cnccfdid = '23775' then ffqid = 9;
	else if cnccfdid = '23776' then ffqid = 9;
	else if cnccfdid = '23778' then ffqid = 10;
	else if cnccfdid = '23779' then ffqid = 10;
	else if cnccfdid = '23788' then ffqid = 9;
	else if cnccfdid = '23789' then ffqid = 9;
	else if cnccfdid = '23821' then ffqid = 160;
	else if cnccfdid = '23830' then ffqid = 134;
	else if cnccfdid = '23841' then ffqid = 135;
	else if cnccfdid = '23847' then ffqid = 160;
	else if cnccfdid = '23862' then ffqid = 160;
	else if cnccfdid = '23873' then ffqid = 160;
	else if cnccfdid = '23888' then ffqid = 160;
	else if cnccfdid = '23889' then ffqid = 104;
	else if cnccfdid = '23899' then ffqid = 175;
	else if cnccfdid = '23901' then ffqid = 115;
	else if cnccfdid = '23914' then ffqid = 160;
	else if cnccfdid = '23936' then ffqid = 126;
	else if cnccfdid = '23937' then ffqid = 126;
	else if cnccfdid = '23938' then ffqid = 126;
	else if cnccfdid = '23939' then ffqid = 9;
	else if cnccfdid = '23940' then ffqid = 14;
	else if cnccfdid = '23945' then ffqid = 2;
	else if cnccfdid = '23947' then ffqid = 2;
	else if cnccfdid = '23949' then ffqid = 1;
	else if cnccfdid = '23983' then ffqid = 160;
	else if cnccfdid = '23984' then ffqid = 160;
	else if cnccfdid = '23991' then ffqid = 11;
	else if cnccfdid = '23994' then ffqid = 16.2;
	else if cnccfdid = '23996' then ffqid = 160;
	else if cnccfdid = '24000' then ffqid = 97;
	else if cnccfdid = '24001' then ffqid = 97;
	else if cnccfdid = '24004' then ffqid = 160;
	else if cnccfdid = '24157' then ffqid = 83;
	else if cnccfdid = '24164' then ffqid = 84;
	else if cnccfdid = '24169' then ffqid = 84;
	else if cnccfdid = '24187' then ffqid = 83;
	else if cnccfdid = '24191' then ffqid = 84;
	else if cnccfdid = '24215' then ffqid = 162;
	else if cnccfdid = '24216' then ffqid = 162;
	else if cnccfdid = '24217' then ffqid = 162;
	else if cnccfdid = '24218' then ffqid = 110;
	else if cnccfdid = '24225' then ffqid = 84;
	else if cnccfdid = '24281' then ffqid = 83;
	else if cnccfdid = '24358' then ffqid = 67;
	else if cnccfdid = '24375' then ffqid = 68;
	else if cnccfdid = '24377' then ffqid = 84;
	else if cnccfdid = '24381' then ffqid = 83;
	else if cnccfdid = '24382' then ffqid = 83;
	else if cnccfdid = '24385' then ffqid = 82;
	else if cnccfdid = '24403' then ffqid = 94;
	else if cnccfdid = '24471' then ffqid = 12;
	else if cnccfdid = '24496' then ffqid = 12;
	else if cnccfdid = '24538' then ffqid = 12;
	else if cnccfdid = '24539' then ffqid = 13;
	else if cnccfdid = '24542' then ffqid = 12;
	else if cnccfdid = '24584' then ffqid = 12;
	else if cnccfdid = '24585' then ffqid = 12;
	else if cnccfdid = '24589' then ffqid = 12;
	else if cnccfdid = '24590' then ffqid = 12;
	else if cnccfdid = '24616' then ffqid = 12;
	else if cnccfdid = '24619' then ffqid = 12;
	else if cnccfdid = '24649' then ffqid = 12;
	else if cnccfdid = '24668' then ffqid = 12;
	else if cnccfdid = '24670' then ffqid = 12;
	else if cnccfdid = '24672' then ffqid = 12;
	else if cnccfdid = '24673' then ffqid = 12;
	else if cnccfdid = '24682' then ffqid = 12;
	else if cnccfdid = '24722' then ffqid = 146;
	else if cnccfdid = '24723' then ffqid = 146;
	else if cnccfdid = '24724' then ffqid = 146;
	else if cnccfdid = '24735' then ffqid = 158;
	else if cnccfdid = '24736' then ffqid = 158;
	else if cnccfdid = '24808' then ffqid = 158;
	else if cnccfdid = '24855' then ffqid = 158;
	else if cnccfdid = '24859' then ffqid = 158;
	else if cnccfdid = '24860' then ffqid = 158;
	else if cnccfdid = '24863' then ffqid = 158;
	else if cnccfdid = '24864' then ffqid = 158;
	else if cnccfdid = '24865' then ffqid = 146;
	else if cnccfdid = '24878' then ffqid = 156;
	else if cnccfdid = '24879' then ffqid = 156;
	else if cnccfdid = '24880' then ffqid = 156;
	else if cnccfdid = '24920' then ffqid = 148;
	else if cnccfdid = '24926' then ffqid = 148;
	else if cnccfdid = '24928' then ffqid = 147;
	else if cnccfdid = '24929' then ffqid = 148;
	else if cnccfdid = '24933' then ffqid = 147;
	else if cnccfdid = '24935' then ffqid = 147;
	else if cnccfdid = '24937' then ffqid = 150;
	else if cnccfdid = '24938' then ffqid = 151;
	else if cnccfdid = '24939' then ffqid = 153;
	else if cnccfdid = '24940' then ffqid = 148;
	else if cnccfdid = '24941' then ffqid = 148;
	else if cnccfdid = '24978' then ffqid = 153;
	else if cnccfdid = '24982' then ffqid = 153;
	else if cnccfdid = '24991' then ffqid = 153;
	else if cnccfdid = '25055' then ffqid = 153;
	else if cnccfdid = '25056' then ffqid = 153;
	else if cnccfdid = '25057' then ffqid = 153;
	else if cnccfdid = '25059' then ffqid = 151;
	else if cnccfdid = '25068' then ffqid = 153;
	else if cnccfdid = '25070' then ffqid = 153;
	else if cnccfdid = '25074' then ffqid = 153;
	else if cnccfdid = '25076' then ffqid = 153;
	else if cnccfdid = '25079' then ffqid = 153;
	else if cnccfdid = '25082' then ffqid = 150;
	else if cnccfdid = '25084' then ffqid = 150;
	else if cnccfdid = '25085' then ffqid = 150;
	else if cnccfdid = '25086' then ffqid = 150;
	else if cnccfdid = '25090' then ffqid = 152.1;
	else if cnccfdid = '25100' then ffqid = 153;
	else if cnccfdid = '25104' then ffqid = 153;
	else if cnccfdid = '25105' then ffqid = 153;
	else if cnccfdid = '25107' then ffqid = 153;
	else if cnccfdid = '25109' then ffqid = 153;
	else if cnccfdid = '25111' then ffqid = 153;
	else if cnccfdid = '25113' then ffqid = 151;
	else if cnccfdid = '25121' then ffqid = 153;
	else if cnccfdid = '25144' then ffqid = 152;
	else if cnccfdid = '25145' then ffqid = 153;
	else if cnccfdid = '25146' then ffqid = 151;
	else if cnccfdid = '25227' then ffqid = 150;
	else if cnccfdid = '25231' then ffqid = 151;
	else if cnccfdid = '25235' then ffqid = 153;
	else if cnccfdid = '25241' then ffqid = 153;
	else if cnccfdid = '25244' then ffqid = 153;
	else if cnccfdid = '25246' then ffqid = 153;
	else if cnccfdid = '25263' then ffqid = 152;
	else if cnccfdid = '25264' then ffqid = 153;
	else if cnccfdid = '25267' then ffqid = 153;
	else if cnccfdid = '25268' then ffqid = 153;
	else if cnccfdid = '25270' then ffqid = 153;
	else if cnccfdid = '25272' then ffqid = 156;
	else if cnccfdid = '25273' then ffqid = 66;
	else if cnccfdid = '25275' then ffqid = 76;
	else if cnccfdid = '25277' then ffqid = 68;
	else if cnccfdid = '25279' then ffqid = 74;
	else if cnccfdid = '25281' then ffqid = 74;
	else if cnccfdid = '25284' then ffqid = 74;
	else if cnccfdid = '25285' then ffqid = 94;
	else if cnccfdid = '25286' then ffqid = 68;
	else if cnccfdid = '25289' then ffqid = 74;
	else if cnccfdid = '25290' then ffqid = 74;
	else if cnccfdid = '25293' then ffqid = 94;
	else if cnccfdid = '25294' then ffqid = 94;
	else if cnccfdid = '25295' then ffqid = 74;
	else if cnccfdid = '25296' then ffqid = 74;
	else if cnccfdid = '25297' then ffqid = 74;
	else if cnccfdid = '25298' then ffqid = 74;
	else if cnccfdid = '25304' then ffqid = 160;
	else if cnccfdid = '25315' then ffqid = 74;
	else if cnccfdid = '25321' then ffqid = 3;
	else if cnccfdid = '25366' then ffqid = 115;
	else if cnccfdid = '25367' then ffqid = 113;
	else if cnccfdid = '25368' then ffqid = 114;
	else if cnccfdid = '25369' then ffqid = 113;
	else if cnccfdid = '25371' then ffqid = 114;
	else if cnccfdid = '25375' then ffqid = 113;
	else if cnccfdid = '25376' then ffqid = 115;
	else if cnccfdid = '25377' then ffqid = 114;
	else if cnccfdid = '25378' then ffqid = 113;
	else if cnccfdid = '25386' then ffqid = 104;
	else if cnccfdid = '25387' then ffqid = 104;
	else if cnccfdid = '25388' then ffqid = 104;
	else if cnccfdid = '25389' then ffqid = 104;
	else if cnccfdid = '25390' then ffqid = 112;
	else if cnccfdid = '25391' then ffqid = 112;
	else if cnccfdid = '25392' then ffqid = 111;
	else if cnccfdid = '25396' then ffqid = 104;
	else if cnccfdid = '25397' then ffqid = 104;
	else if cnccfdid = '25402' then ffqid = 111;
	else if cnccfdid = '25403' then ffqid = 111;
	else if cnccfdid = '25404' then ffqid = 112;
	else if cnccfdid = '25405' then ffqid = 112;
	else if cnccfdid = '25406' then ffqid = 112;
	else if cnccfdid = '25407' then ffqid = 112;
	else if cnccfdid = '25408' then ffqid = 111;
	else if cnccfdid = '25409' then ffqid = 111;
	else if cnccfdid = '25421' then ffqid = 112;
	else if cnccfdid = '25434' then ffqid = 112;
	else if cnccfdid = '25435' then ffqid = 112;
	else if cnccfdid = '25436' then ffqid = 112;
	else if cnccfdid = '25437' then ffqid = 112;
	else if cnccfdid = '25438' then ffqid = 112;
	else if cnccfdid = '25439' then ffqid = 111;
	else if cnccfdid = '25440' then ffqid = 111;
	else if cnccfdid = '25441' then ffqid = 111;
	else if cnccfdid = '25442' then ffqid = 111;
	else if cnccfdid = '25443' then ffqid = 111;
	else if cnccfdid = '25458' then ffqid = 126;
	else if cnccfdid = '25459' then ffqid = 114;
	else if cnccfdid = '25467' then ffqid = 175;
	else if cnccfdid = '25476' then ffqid = 104;
	else if cnccfdid = '25477' then ffqid = 3;
	else if cnccfdid = '25485' then ffqid = 175;
	else if cnccfdid = '25486' then ffqid = 104;
	else if cnccfdid = '25488' then ffqid = 161;
	else if cnccfdid = '25493' then ffqid = 161;
	else if cnccfdid = '25494' then ffqid = 175;
	else if cnccfdid = '25500' then ffqid = 161;
	else if cnccfdid = '25502' then ffqid = 161;
	else if cnccfdid = '25506' then ffqid = 161;
	else if cnccfdid = '25519' then ffqid = 104;
	else if cnccfdid = '25520' then ffqid = 115.1;
	else if cnccfdid = '25524' then ffqid = 104;
	else if cnccfdid = '25525' then ffqid = 104;
	else if cnccfdid = '25526' then ffqid = 104;
	else if cnccfdid = '25532' then ffqid = 161;
	else if cnccfdid = '25534' then ffqid = 161;
	else if cnccfdid = '25537' then ffqid = 175;
	else if cnccfdid = '25546' then ffqid = 175;
	else if cnccfdid = '25556' then ffqid = 3;
	else if cnccfdid = '25571' then ffqid = 160;
	else if cnccfdid = '25587' then ffqid = 100;
	else if cnccfdid = '25594' then ffqid = 101;
	else if cnccfdid = '25596' then ffqid = 101;
	else if cnccfdid = '25597' then ffqid = 101;
	else if cnccfdid = '25599' then ffqid = 101;
	else if cnccfdid = '25601' then ffqid = 101;
	else if cnccfdid = '25602' then ffqid = 102;
	else if cnccfdid = '25610' then ffqid = 61.3;
	else if cnccfdid = '25611' then ffqid = 61.1;
	else if cnccfdid = '25614' then ffqid = 16;
	else if cnccfdid = '25615' then ffqid = 5;
	else if cnccfdid = '25618' then ffqid = 94;
	else if cnccfdid = '25619' then ffqid = 74;
	else if cnccfdid = '25623' then ffqid = 74;
	else if cnccfdid = '25625' then ffqid = 94;
	else if cnccfdid = '25626' then ffqid = 94;
	else if cnccfdid = '25630' then ffqid = 36;
	else if cnccfdid = '25632' then ffqid = 175;
	else if cnccfdid = '25638' then ffqid = 104;
	else if cnccfdid = '25652' then ffqid = 98;
	else if cnccfdid = '25655' then ffqid = 98;
	else if cnccfdid = '25660' then ffqid = 98;
	else if cnccfdid = '25668' then ffqid = 98;
	else if cnccfdid = '25669' then ffqid = 98;
	else if cnccfdid = '25670' then ffqid = 98;
	else if cnccfdid = '25683' then ffqid = 98;
	else if cnccfdid = '25703' then ffqid = 98;
	else if cnccfdid = '25709' then ffqid = 98;
	else if cnccfdid = '25711' then ffqid = 98;
	else if cnccfdid = '25712' then ffqid = 98;
	else if cnccfdid = '25714' then ffqid = 98;
	else if cnccfdid = '25743' then ffqid = 98;
	else if cnccfdid = '25769' then ffqid = 98;
	else if cnccfdid = '25778' then ffqid = 88;
	else if cnccfdid = '25794' then ffqid = 145;
	else if cnccfdid = '25796' then ffqid = 145;
	else if cnccfdid = '25800' then ffqid = 145;
	else if cnccfdid = '25813' then ffqid = 98;
	else if cnccfdid = '25815' then ffqid = 98;
	else if cnccfdid = '25817' then ffqid = 98;
	else if cnccfdid = '25846' then ffqid = 82;
	else if cnccfdid = '25871' then ffqid = 98;
	else if cnccfdid = '25872' then ffqid = 98;
	else if cnccfdid = '25902' then ffqid = 98;
	else if cnccfdid = '25903' then ffqid = 98;
	else if cnccfdid = '25904' then ffqid = 98;
	else if cnccfdid = '25905' then ffqid = 98;
	else if cnccfdid = '25906' then ffqid = 98;
	else if cnccfdid = '25908' then ffqid = 98;
	else if cnccfdid = '25919' then ffqid = 98;
	else if cnccfdid = '25923' then ffqid = 98;
	else if cnccfdid = '25928' then ffqid = 98;
	else if cnccfdid = '25940' then ffqid = 136;
	else if cnccfdid = '25984' then ffqid = 136;
	else if cnccfdid = '25986' then ffqid = 136;
	else if cnccfdid = '25987' then ffqid = 136;
	else if cnccfdid = '25988' then ffqid = 136;
	else if cnccfdid = '25990' then ffqid = 136;
	else if cnccfdid = '25991' then ffqid = 136;
	else if cnccfdid = '25993' then ffqid = 136;
	else if cnccfdid = '25995' then ffqid = 136;
	else if cnccfdid = '26011' then ffqid = 160;
	else if cnccfdid = '26039' then ffqid = 39;
	else if cnccfdid = '26042' then ffqid = 94;
	else if cnccfdid = '26043' then ffqid = 96;
	else if cnccfdid = '26044' then ffqid = 97;
	else if cnccfdid = '26047' then ffqid = 118;
	else if cnccfdid = '26050' then ffqid = 118;
	else if cnccfdid = '26051' then ffqid = 118;
	else if cnccfdid = '26053' then ffqid = 119;
	else if cnccfdid = '26056' then ffqid = 116;
	else if cnccfdid = '26058' then ffqid = 116;
	else if cnccfdid = '26068' then ffqid = 116;
	else if cnccfdid = '26071' then ffqid = 119;
	else if cnccfdid = '26084' then ffqid = 119;
	else if cnccfdid = '26091' then ffqid = 119;
	else if cnccfdid = '26092' then ffqid = 119;
	else if cnccfdid = '26104' then ffqid = 119;
	else if cnccfdid = '26119' then ffqid = 116;
	else if cnccfdid = '26128' then ffqid = 119;
	else if cnccfdid = '26134' then ffqid = 119;
	else if cnccfdid = '26140' then ffqid = 119;
	else if cnccfdid = '26143' then ffqid = 116;
	else if cnccfdid = '26155' then ffqid = 119;
	else if cnccfdid = '26156' then ffqid = 116;
	else if cnccfdid = '26162' then ffqid = 118;
	else if cnccfdid = '26167' then ffqid = 119;
	else if cnccfdid = '26181' then ffqid = 118;
	else if cnccfdid = '26184' then ffqid = 118;
	else if cnccfdid = '26188' then ffqid = 119;
	else if cnccfdid = '26190' then ffqid = 119;
	else if cnccfdid = '26195' then ffqid = 129;
	else if cnccfdid = '26209' then ffqid = 129;
	else if cnccfdid = '26235' then ffqid = 129;
	else if cnccfdid = '26241' then ffqid = 128;
	else if cnccfdid = '26242' then ffqid = 129;
	else if cnccfdid = '26243' then ffqid = 128;
	else if cnccfdid = '26244' then ffqid = 128;
	else if cnccfdid = '26256' then ffqid = 129;
	else if cnccfdid = '26264' then ffqid = 94;
	else if cnccfdid = '26278' then ffqid = 74;
	else if cnccfdid = '26289' then ffqid = 129;
	else if cnccfdid = '26291' then ffqid = 129;
	else if cnccfdid = '26292' then ffqid = 129;
	else if cnccfdid = '26293' then ffqid = 129;
	else if cnccfdid = '26294' then ffqid = 129;
	else if cnccfdid = '26295' then ffqid = 129;
	else if cnccfdid = '26296' then ffqid = 128;
	else if cnccfdid = '26298' then ffqid = 98;
	else if cnccfdid = '26299' then ffqid = 98;
	else if cnccfdid = '26306' then ffqid = 98;
	else if cnccfdid = '26313' then ffqid = 74;
	else if cnccfdid = '26340' then ffqid = 120;
	else if cnccfdid = '26354' then ffqid = 66;
	else if cnccfdid = '26356' then ffqid = 119;
	else if cnccfdid = '26358' then ffqid = 119;
	else if cnccfdid = '26362' then ffqid = 16.2;
	else if cnccfdid = '26365' then ffqid = 118;
	else if cnccfdid = '26369' then ffqid = 119;
	else if cnccfdid = '26373' then ffqid = 118;
	else if cnccfdid = '26374' then ffqid = 117;
	else if cnccfdid = '26375' then ffqid = 119;
	else if cnccfdid = '26378' then ffqid = 119;
	else if cnccfdid = '26381' then ffqid = 33.1;
	else if cnccfdid = '26383' then ffqid = 119;
	else if cnccfdid = '26384' then ffqid = 16.1;
	else if cnccfdid = '26549' then ffqid = 121;
	else if cnccfdid = '26572' then ffqid = 121;
	else if cnccfdid = '26573' then ffqid = 121;
	else if cnccfdid = '26579' then ffqid = 121;
	else if cnccfdid = '26591' then ffqid = 121;
	else if cnccfdid = '26611' then ffqid = 121;
	else if cnccfdid = '26618' then ffqid = 121;
	else if cnccfdid = '26619' then ffqid = 121;
	else if cnccfdid = '26620' then ffqid = 121;
	else if cnccfdid = '26621' then ffqid = 121;
	else if cnccfdid = '26623' then ffqid = 120;
	else if cnccfdid = '26628' then ffqid = 120;
	else if cnccfdid = '26630' then ffqid = 121;
	else if cnccfdid = '26634' then ffqid = 121;
	else if cnccfdid = '26635' then ffqid = 121;
	else if cnccfdid = '26636' then ffqid = 121;
	else if cnccfdid = '26655' then ffqid = 121;
	else if cnccfdid = '26677' then ffqid = 121;
	else if cnccfdid = '26678' then ffqid = 121;
	else if cnccfdid = '26679' then ffqid = 121;
	else if cnccfdid = '26771' then ffqid = 121;
	else if cnccfdid = '26813' then ffqid = 121;
	else if cnccfdid = '26819' then ffqid = 121;
	else if cnccfdid = '26867' then ffqid = 74;
	else if cnccfdid = '26891' then ffqid = 88;
	else if cnccfdid = '27000' then ffqid = 88;
	else if cnccfdid = '27007' then ffqid = 88;
	else if cnccfdid = '27008' then ffqid = 88;
	else if cnccfdid = '27009' then ffqid = 88;
	else if cnccfdid = '27010' then ffqid = 88;
	else if cnccfdid = '27020' then ffqid = 88;
	else if cnccfdid = '27021' then ffqid = 88;
	else if cnccfdid = '27032' then ffqid = 88;
	else if cnccfdid = '27034' then ffqid = 88;
	else if cnccfdid = '27035' then ffqid = 88;
	else if cnccfdid = '27046' then ffqid = 88;
	else if cnccfdid = '27047' then ffqid = 88;
	else if cnccfdid = '27048' then ffqid = 88;
	else if cnccfdid = '27057' then ffqid = 88;
	else if cnccfdid = '27060' then ffqid = 88;
	else if cnccfdid = '27068' then ffqid = 88;
	else if cnccfdid = '27069' then ffqid = 88;
	else if cnccfdid = '27091' then ffqid = 88;
	else if cnccfdid = '27098' then ffqid = 99;
	else if cnccfdid = '27100' then ffqid = 99;
	else if cnccfdid = '27101' then ffqid = 99;
	else if cnccfdid = '27102' then ffqid = 99;
	else if cnccfdid = '27104' then ffqid = 99;
	else if cnccfdid = '27106' then ffqid = 99;
	else if cnccfdid = '27108' then ffqid = 99;
	else if cnccfdid = '27115' then ffqid = 34;
	else if cnccfdid = '27126' then ffqid = 78;
	else if cnccfdid = '27133' then ffqid = 78;
	else if cnccfdid = '27138' then ffqid = 78;
	else if cnccfdid = '27155' then ffqid = 78;
	else if cnccfdid = '27166' then ffqid = 88;
	else if cnccfdid = '27259' then ffqid = 66;
	else if cnccfdid = '27261' then ffqid = 66;
	else if cnccfdid = '27263' then ffqid = 74;
	else if cnccfdid = '27266' then ffqid = 66;
	else if cnccfdid = '27267' then ffqid = 66;
	else if cnccfdid = '27269' then ffqid = 66;
	else if cnccfdid = '27276' then ffqid = 66;
	else if cnccfdid = '27278' then ffqid = 74;
	else if cnccfdid = '27281' then ffqid = 74;
	else if cnccfdid = '27291' then ffqid = 74;
	else if cnccfdid = '27297' then ffqid = 88;
	else if cnccfdid = '27301' then ffqid = 88;
	else if cnccfdid = '27303' then ffqid = 88;
	else if cnccfdid = '27304' then ffqid = 88;
	else if cnccfdid = '27305' then ffqid = 88;
	else if cnccfdid = '27306' then ffqid = 88;
	else if cnccfdid = '27308' then ffqid = 88;
	else if cnccfdid = '27310' then ffqid = 88;
	else if cnccfdid = '27311' then ffqid = 88;
	else if cnccfdid = '27313' then ffqid = 88;
	else if cnccfdid = '27316' then ffqid = 88;
	else if cnccfdid = '27318' then ffqid = 88;
	else if cnccfdid = '27320' then ffqid = 88;
	else if cnccfdid = '27323' then ffqid = 148;
	else if cnccfdid = '27326' then ffqid = 148;
	else if cnccfdid = '27327' then ffqid = 148;
	else if cnccfdid = '27328' then ffqid = 150;
	else if cnccfdid = '27333' then ffqid = 33.1;
	else if cnccfdid = '27334' then ffqid = 126;
	else if cnccfdid = '27335' then ffqid = 126;
	else if cnccfdid = '27336' then ffqid = 126;
	else if cnccfdid = '27338' then ffqid = 126;
	else if cnccfdid = '27346' then ffqid = 81;
	else if cnccfdid = '27349' then ffqid = 78;
	else if cnccfdid = '27352' then ffqid = 79;
	else if cnccfdid = '27354' then ffqid = 120;
	else if cnccfdid = '27356' then ffqid = 121;
	else if cnccfdid = '27357' then ffqid = 121;
	else if cnccfdid = '27360' then ffqid = 120;
	else if cnccfdid = '27362' then ffqid = 121;
	else if cnccfdid = '27363' then ffqid = 121;
	else if cnccfdid = '27364' then ffqid = 120;
	else if cnccfdid = '27365' then ffqid = 121;
	else if cnccfdid = '27367' then ffqid = 121;
	else if cnccfdid = '27369' then ffqid = 121;
	else if cnccfdid = '27373' then ffqid = 71;
	else if cnccfdid = '27377' then ffqid = 33.1;
	else if cnccfdid = '27389' then ffqid = 74;
	else if cnccfdid = '27410' then ffqid = 68;
	else if cnccfdid = '27411' then ffqid = 68;
	else if cnccfdid = '27417' then ffqid = 93;
	else if cnccfdid = '27418' then ffqid = 93;
	else if cnccfdid = '27419' then ffqid = 93;
	else if cnccfdid = '27425' then ffqid = 120;
	else if cnccfdid = '27428' then ffqid = 121;
	else if cnccfdid = '27429' then ffqid = 121;
	else if cnccfdid = '27430' then ffqid = 39;
	else if cnccfdid = '27432' then ffqid = 98;
	else if cnccfdid = '27442' then ffqid = 142;
	else if cnccfdid = '27446' then ffqid = 67;
	else if cnccfdid = '27456' then ffqid = 49;
	else if cnccfdid = '27461' then ffqid = 142;
	else if cnccfdid = '27474' then ffqid = 160;
	else if cnccfdid = '27475' then ffqid = 135;
	else if cnccfdid = '27478' then ffqid = 68;
	else if cnccfdid = '27483' then ffqid = 160;
	else if cnccfdid = '27484' then ffqid = 160;
	else if cnccfdid = '27487' then ffqid = 153;
	else if cnccfdid = '27491' then ffqid = 153;
	else if cnccfdid = '27492' then ffqid = 153;
	else if cnccfdid = '27516' then ffqid = 153;
	else if cnccfdid = '27525' then ffqid = 150;
	else if cnccfdid = '27527' then ffqid = 150;
	else if cnccfdid = '27532' then ffqid = 153;
	else if cnccfdid = '27533' then ffqid = 153;
	else if cnccfdid = '27534' then ffqid = 153;
	else if cnccfdid = '27546' then ffqid = 153;
	else if cnccfdid = '27549' then ffqid = 150;
	else if cnccfdid = '27553' then ffqid = 150;
	else if cnccfdid = '27554' then ffqid = 150;
	else if cnccfdid = '27570' then ffqid = 153;
	else if cnccfdid = '27585' then ffqid = 153;
	else if cnccfdid = '27596' then ffqid = 153;
	else if cnccfdid = '27600' then ffqid = 153;
	else if cnccfdid = '27611' then ffqid = 153;
	else if cnccfdid = '27613' then ffqid = 153;
	else if cnccfdid = '27617' then ffqid = 151;
	else if cnccfdid = '27618' then ffqid = 153;
	else if cnccfdid = '27627' then ffqid = 153;
	else if cnccfdid = '27630' then ffqid = 153;
	else if cnccfdid = '27641' then ffqid = 153;
	else if cnccfdid = '27642' then ffqid = 153;
	else if cnccfdid = '27643' then ffqid = 150;
	else if cnccfdid = '27644' then ffqid = 150;
	else if cnccfdid = '27647' then ffqid = 151;
	else if cnccfdid = '27649' then ffqid = 153;
	else if cnccfdid = '27650' then ffqid = 153;
	else if cnccfdid = '27651' then ffqid = 153;
	else if cnccfdid = '27653' then ffqid = 153;
	else if cnccfdid = '27668' then ffqid = 153;
	else if cnccfdid = '27671' then ffqid = 160;
	else if cnccfdid = '27675' then ffqid = 151;
	else if cnccfdid = '27676' then ffqid = 153;
	else if cnccfdid = '27677' then ffqid = 151;
	else if cnccfdid = '27678' then ffqid = 153;
	else if cnccfdid = '27680' then ffqid = 74;
	else if cnccfdid = '27681' then ffqid = 74;
	else if cnccfdid = '27682' then ffqid = 66;
	else if cnccfdid = '27683' then ffqid = 79;
	else if cnccfdid = '27684' then ffqid = 75;
	else if cnccfdid = '27687' then ffqid = 74;
	else if cnccfdid = '27689' then ffqid = 142;
	else if cnccfdid = '27691' then ffqid = 142;
	else if cnccfdid = '27693' then ffqid = 142;
	else if cnccfdid = '27694' then ffqid = 142;
	else if cnccfdid = '27698' then ffqid = 39;
	else if cnccfdid = '27701' then ffqid = 142;
	else if cnccfdid = '27702' then ffqid = 142;
	else if cnccfdid = '27704' then ffqid = 39;
	else if cnccfdid = '27705' then ffqid = 39;
	else if cnccfdid = '27713' then ffqid = 142;
	else if cnccfdid = '27726' then ffqid = 142;
	else if cnccfdid = '27727' then ffqid = 142;
	else if cnccfdid = '27742' then ffqid = 73;
	else if cnccfdid = '27747' then ffqid = 67;
	else if cnccfdid = '27748' then ffqid = 40;
	else if cnccfdid = '27749' then ffqid = 40;
	else if cnccfdid = '27755' then ffqid = 40;
	else if cnccfdid = '27756' then ffqid = 40;
	else if cnccfdid = '27762' then ffqid = 74;
	else if cnccfdid = '27774' then ffqid = 142;
	else if cnccfdid = '27786' then ffqid = 142;
	else if cnccfdid = '27789' then ffqid = 142;
	else if cnccfdid = '27793' then ffqid = 49;
	else if cnccfdid = '27794' then ffqid = 49;
	else if cnccfdid = '27799' then ffqid = 142;
	else if cnccfdid = '27806' then ffqid = 142;
	else if cnccfdid = '27822' then ffqid = 49;
	else if cnccfdid = '27823' then ffqid = 74;
	else if cnccfdid = '27826' then ffqid = 49;
	else if cnccfdid = '27827' then ffqid = 49;
	else if cnccfdid = '27835' then ffqid = 96;
	else if cnccfdid = '27839' then ffqid = 160;
	else if cnccfdid = '27860' then ffqid = 29;
	else if cnccfdid = '27861' then ffqid = 35;
	else if cnccfdid = '27863' then ffqid = 29;
	else if cnccfdid = '27865' then ffqid = 104;
	else if cnccfdid = '27866' then ffqid = 104;
	else if cnccfdid = '27868' then ffqid = 104;
	else if cnccfdid = '27873' then ffqid = 104;
	else if cnccfdid = '27880' then ffqid = 104;
	else if cnccfdid = '27882' then ffqid = 104;
	else if cnccfdid = '27892' then ffqid = 104;
	else if cnccfdid = '27893' then ffqid = 104;
	else if cnccfdid = '27894' then ffqid = 115.1;
	else if cnccfdid = '27895' then ffqid = 104;
	else if cnccfdid = '27897' then ffqid = 104;
	else if cnccfdid = '27898' then ffqid = 104;
	else if cnccfdid = '27900' then ffqid = 24;
	else if cnccfdid = '27902' then ffqid = 29;
	else if cnccfdid = '27909' then ffqid = 104;
	else if cnccfdid = '27912' then ffqid = 104;
	else if cnccfdid = '27913' then ffqid = 29;
	else if cnccfdid = '27914' then ffqid = 104;
	else if cnccfdid = '27915' then ffqid = 104;
	else if cnccfdid = '27916' then ffqid = 104;
	else if cnccfdid = '27917' then ffqid = 104;
	else if cnccfdid = '27918' then ffqid = 29;
	else if cnccfdid = '27924' then ffqid = 104;
	else if cnccfdid = '27929' then ffqid = 28;
	else if cnccfdid = '27930' then ffqid = 104;
	else if cnccfdid = '27934' then ffqid = 28;
	else if cnccfdid = '27936' then ffqid = 104;
	else if cnccfdid = '27937' then ffqid = 104;
	else if cnccfdid = '27941' then ffqid = 104;
	else if cnccfdid = '27943' then ffqid = 29;
	else if cnccfdid = '27948' then ffqid = 104;
	else if cnccfdid = '27951' then ffqid = 35;
	else if cnccfdid = '27952' then ffqid = 35;
	else if cnccfdid = '27953' then ffqid = 35;
	else if cnccfdid = '27954' then ffqid = 35;
	else if cnccfdid = '27973' then ffqid = 104;
	else if cnccfdid = '27974' then ffqid = 29;
	else if cnccfdid = '27976' then ffqid = 29;
	else if cnccfdid = '27977' then ffqid = 29;
	else if cnccfdid = '27979' then ffqid = 29;
	else if cnccfdid = '27983' then ffqid = 103;
	else if cnccfdid = '27985' then ffqid = 29;
	else if cnccfdid = '27994' then ffqid = 8;
	else if cnccfdid = '27995' then ffqid = 8;
	else if cnccfdid = '27997' then ffqid = 8;
	else if cnccfdid = '28001' then ffqid = 8;
	else if cnccfdid = '28005' then ffqid = 8;
	else if cnccfdid = '28013' then ffqid = 8;
	else if cnccfdid = '28022' then ffqid = 153;
	else if cnccfdid = '28037' then ffqid = 74;
	else if cnccfdid = '28040' then ffqid = 66;
	else if cnccfdid = '28100' then ffqid = 133;
	else if cnccfdid = '28103' then ffqid = 133;
	else if cnccfdid = '28113' then ffqid = 150;
	else if cnccfdid = '28114' then ffqid = 153;
	else if cnccfdid = '28116' then ffqid = 150;
	else if cnccfdid = '28120' then ffqid = 150;
	else if cnccfdid = '28122' then ffqid = 150;
	else if cnccfdid = '28123' then ffqid = 153;
	else if cnccfdid = '28124' then ffqid = 150;
	else if cnccfdid = '28125' then ffqid = 150;
	else if cnccfdid = '28126' then ffqid = 150;
	else if cnccfdid = '28132' then ffqid = 5;
	else if cnccfdid = '28133' then ffqid = 5;
	else if cnccfdid = '28165' then ffqid = 66;
	else if cnccfdid = '28167' then ffqid = 69;
	else if cnccfdid = '28168' then ffqid = 16;
	else if cnccfdid = '28169' then ffqid = 147;
	else if cnccfdid = '28174' then ffqid = 121;
	else if cnccfdid = '28179' then ffqid = 121;
	else if cnccfdid = '28185' then ffqid = 66;
	else if cnccfdid = '28187' then ffqid = 66;
	else if cnccfdid = '28209' then ffqid = 74;
	else if cnccfdid = '28211' then ffqid = 135;
	else if cnccfdid = '28213' then ffqid = 133;
	else if cnccfdid = '28214' then ffqid = 133;
	else if cnccfdid = '28218' then ffqid = 121;
	else if cnccfdid = '28225' then ffqid = 5;
	else if cnccfdid = '28226' then ffqid = 5;
	else if cnccfdid = '28230' then ffqid = 5;
	else if cnccfdid = '28231' then ffqid = 5;
	else if cnccfdid = '28232' then ffqid = 5;
	else if cnccfdid = '28280' then ffqid = 68;
	else if cnccfdid = '28288' then ffqid = 68;
	else if cnccfdid = '28289' then ffqid = 68;
	else if cnccfdid = '28292' then ffqid = 160;
	else if cnccfdid = '28293' then ffqid = 6;
	else if cnccfdid = '28298' then ffqid = 85;
	else if cnccfdid = '28299' then ffqid = 50;
	else if cnccfdid = '28300' then ffqid = 27;
	else if cnccfdid = '28301' then ffqid = 111;
	else if cnccfdid = '28302' then ffqid = 111;
	else if cnccfdid = '28304' then ffqid = 39;
	else if cnccfdid = '28306' then ffqid = 89;
	else if cnccfdid = '28317' then ffqid = 13;
	else if cnccfdid = '28318' then ffqid = 39;
	else if cnccfdid = '28320' then ffqid = 90;
	else if cnccfdid = '28422' then ffqid = 125;
	else if cnccfdid = '28423' then ffqid = 125;
	else if cnccfdid = '28429' then ffqid = 124;
	else if cnccfdid = '28500' then ffqid = 99;
	else if cnccfdid = '28501' then ffqid = 99;
	else if cnccfdid = '28502' then ffqid = 99;
	else if cnccfdid = '28504' then ffqid = 99;
	else if cnccfdid = '28505' then ffqid = 99;
	else if cnccfdid = '28508' then ffqid = 99;
	else if cnccfdid = '28509' then ffqid = 99;
	else if cnccfdid = '28516' then ffqid = 88;
	else if cnccfdid = '28530' then ffqid = 74;
	else if cnccfdid = '28571' then ffqid = 158;
	else if cnccfdid = '28614' then ffqid = 103;
	else if cnccfdid = '28615' then ffqid = 114;
	else if cnccfdid = '28618' then ffqid = 113;
	else if cnccfdid = '28631' then ffqid = 115;
	else if cnccfdid = '28635' then ffqid = 115;
	else if cnccfdid = '28636' then ffqid = 115;
	else if cnccfdid = '28637' then ffqid = 115;
	else if cnccfdid = '28638' then ffqid = 115;
	else if cnccfdid = '28639' then ffqid = 115;
	else if cnccfdid = '28642' then ffqid = 115;
	else if cnccfdid = '28643' then ffqid = 115;
	else if cnccfdid = '28644' then ffqid = 115;
	else if cnccfdid = '28645' then ffqid = 115;
	else if cnccfdid = '28646' then ffqid = 115;
	else if cnccfdid = '28654' then ffqid = 115;
	else if cnccfdid = '28655' then ffqid = 115;
	else if cnccfdid = '28656' then ffqid = 115;
	else if cnccfdid = '28657' then ffqid = 115;
	else if cnccfdid = '28658' then ffqid = 115;
	else if cnccfdid = '28668' then ffqid = 158;
	else if cnccfdid = '28674' then ffqid = 158;
	else if cnccfdid = '28704' then ffqid = 81;
	else if cnccfdid = '28720' then ffqid = 73;
	else if cnccfdid = '28721' then ffqid = 73;
	else if cnccfdid = '28726' then ffqid = 74;
	else if cnccfdid = '28727' then ffqid = 74;
	else if cnccfdid = '28728' then ffqid = 74;
	else if cnccfdid = '28730' then ffqid = 66;
	else if cnccfdid = '28750' then ffqid = 12;
	else if cnccfdid = '28751' then ffqid = 12;
	else if cnccfdid = '28755' then ffqid = 12;
	else if cnccfdid = '28756' then ffqid = 12;
	else if cnccfdid = '28769' then ffqid = 160;
	else if cnccfdid = '28772' then ffqid = 160;
	else if cnccfdid = '28774' then ffqid = 160;
	else if cnccfdid = '28781' then ffqid = 66;
	else if cnccfdid = '28789' then ffqid = 66;
	else if cnccfdid = '28791' then ffqid = 74;
	else if cnccfdid = '28792' then ffqid = 74;
	else if cnccfdid = '28798' then ffqid = 74;
	else if cnccfdid = '28799' then ffqid = 66;
	else if cnccfdid = '28806' then ffqid = 5;
	else if cnccfdid = '28807' then ffqid = 5;
	else if cnccfdid = '28812' then ffqid = 160;
	else if cnccfdid = '28827' then ffqid = 99;
	else if cnccfdid = '28828' then ffqid = 99;
	else if cnccfdid = '28833' then ffqid = 99;
	else if cnccfdid = '28846' then ffqid = 67;
	else if cnccfdid = '28847' then ffqid = 160;
	else if cnccfdid = '28852' then ffqid = 84;
	else if cnccfdid = '28859' then ffqid = 12;
	else if cnccfdid = '28861' then ffqid = 12;
	else if cnccfdid = '28865' then ffqid = 12;
	else if cnccfdid = '28867' then ffqid = 12;
	else if cnccfdid = '28869' then ffqid = 12;
	else if cnccfdid = '28871' then ffqid = 12;
	else if cnccfdid = '28873' then ffqid = 12;
	else if cnccfdid = '28899' then ffqid = 160;
	else if cnccfdid = '28900' then ffqid = 160;
	else if cnccfdid = '28913' then ffqid = 11;
	else if cnccfdid = '28914' then ffqid = 11;
	else if cnccfdid = '28916' then ffqid = 11;
	else if cnccfdid = '28920' then ffqid = 160;
	else if cnccfdid = '28928' then ffqid = 160;
	else if cnccfdid = '28938' then ffqid = 160;
	else if cnccfdid = '28940' then ffqid = 160;
	else if cnccfdid = '28947' then ffqid = 160;
	else if cnccfdid = '28949' then ffqid = 160;
	else if cnccfdid = '28950' then ffqid = 160;
	else if cnccfdid = '28951' then ffqid = 160;
	else if cnccfdid = '28955' then ffqid = 162;
	else if cnccfdid = '28956' then ffqid = 162;
	else if cnccfdid = '28957' then ffqid = 90;
	else if cnccfdid = '28958' then ffqid = 175;
	else if cnccfdid = '28959' then ffqid = 175;
	else if cnccfdid = '28965' then ffqid = 160;
	else if cnccfdid = '28966' then ffqid = 40;
	else if cnccfdid = '28968' then ffqid = 58;
	else if cnccfdid = '28969' then ffqid = 98;
	else if cnccfdid = '28971' then ffqid = 98;
	else if cnccfdid = '28978' then ffqid = 61.3;
	else if cnccfdid = '28979' then ffqid = 61.3;
	else if cnccfdid = '28980' then ffqid = 36;
	else if cnccfdid = '28982' then ffqid = 160;
	else if cnccfdid = '28984' then ffqid = 90;
	else if cnccfdid = '28986' then ffqid = 90;
	else if cnccfdid = '28988' then ffqid = 90;
	else if cnccfdid = '28989' then ffqid = 90;
	else if cnccfdid = '28990' then ffqid = 90;
	else if cnccfdid = '28992' then ffqid = 90;
	else if cnccfdid = '28998' then ffqid = 90;
	else if cnccfdid = '29004' then ffqid = 90;
	else if cnccfdid = '29010' then ffqid = 90;
	else if cnccfdid = '29016' then ffqid = 90;
	else if cnccfdid = '29024' then ffqid = 36;
	else if cnccfdid = '29025' then ffqid = 36;
	else if cnccfdid = '29043' then ffqid = 16.2;
	else if cnccfdid = '29051' then ffqid = 16.1;
	else if cnccfdid = '29052' then ffqid = 16.1;
	else if cnccfdid = '29055' then ffqid = 16.1;
	else if cnccfdid = '29067' then ffqid = 16.2;
	else if cnccfdid = '29071' then ffqid = 16.1;
	else if cnccfdid = '29072' then ffqid = 16.1;
	else if cnccfdid = '29079' then ffqid = 67;
	else if cnccfdid = '29080' then ffqid = 67;
	else if cnccfdid = '29081' then ffqid = 68.1;
	else if cnccfdid = '29082' then ffqid = 68.1;
	else if cnccfdid = '29083' then ffqid = 68.1;
	else if cnccfdid = '29084' then ffqid = 68.1;
	else if cnccfdid = '29085' then ffqid = 68.1;
	else if cnccfdid = '29087' then ffqid = 68.1;
	else if cnccfdid = '29088' then ffqid = 68.1;
	else if cnccfdid = '29089' then ffqid = 68.1;
	else if cnccfdid = '29095' then ffqid = 16.2;
	else if cnccfdid = '29110' then ffqid = 16.3;
	else if cnccfdid = '29111' then ffqid = 16.3;
	else if cnccfdid = '29115' then ffqid = 16.2;
	else if cnccfdid = '29116' then ffqid = 16.1;
	else if cnccfdid = '29117' then ffqid = 16.1;
	else if cnccfdid = '29163' then ffqid = 10;
	else if cnccfdid = '29164' then ffqid = 9;
	else if cnccfdid = '29165' then ffqid = 10;
	else if cnccfdid = '29182' then ffqid = 9;
	else if cnccfdid = '29186' then ffqid = 10;
	else if cnccfdid = '29187' then ffqid = 16.3;
	else if cnccfdid = '29208' then ffqid = 10;
	else if cnccfdid = '29209' then ffqid = 120;
	else if cnccfdid = '29222' then ffqid = 160;
	else if cnccfdid = '29229' then ffqid = 66;
	else if cnccfdid = '29231' then ffqid = 121;
	else if cnccfdid = '29232' then ffqid = 122;
	else if cnccfdid = '29234' then ffqid = 121;
	else if cnccfdid = '29235' then ffqid = 121;
	else if cnccfdid = '29236' then ffqid = 122;
	else if cnccfdid = '29238' then ffqid = 121;
	else if cnccfdid = '29240' then ffqid = 67;
	else if cnccfdid = '29248' then ffqid = 66;
	else if cnccfdid = '29249' then ffqid = 67;
	else if cnccfdid = '29268' then ffqid = 66;
	else if cnccfdid = '29269' then ffqid = 67;
	else if cnccfdid = '29272' then ffqid = 48;
	else if cnccfdid = '29274' then ffqid = 76.1;
	else if cnccfdid = '29276' then ffqid = 87;
	else if cnccfdid = '29278' then ffqid = 54;
	else if cnccfdid = '29283' then ffqid = 97;
	else if cnccfdid = '29299' then ffqid = 131;
	else if cnccfdid = '29301' then ffqid = 24;
	else if cnccfdid = '29303' then ffqid = 104;
	else if cnccfdid = '29305' then ffqid = 29;
	else if cnccfdid = '29307' then ffqid = 104;
	else if cnccfdid = '29309' then ffqid = 29;
	else if cnccfdid = '29310' then ffqid = 29;
	else if cnccfdid = '29311' then ffqid = 29;
	else if cnccfdid = '29312' then ffqid = 29;
	else if cnccfdid = '29313' then ffqid = 29;
	else if cnccfdid = '29314' then ffqid = 29;
	else if cnccfdid = '29315' then ffqid = 29;
	else if cnccfdid = '29317' then ffqid = 104;
	else if cnccfdid = '29340' then ffqid = 84;
	else if cnccfdid = '29341' then ffqid = 133;
	else if cnccfdid = '29347' then ffqid = 133;
	else if cnccfdid = '29348' then ffqid = 82;
	else if cnccfdid = '29352' then ffqid = 82;
	else if cnccfdid = '29353' then ffqid = 82;
	else if cnccfdid = '29354' then ffqid = 82;
	else if cnccfdid = '29357' then ffqid = 82;
	else if cnccfdid = '29362' then ffqid = 8;
	else if cnccfdid = '29368' then ffqid = 82;
	else if cnccfdid = '29370' then ffqid = 82;
	else if cnccfdid = '29371' then ffqid = 82;
	else if cnccfdid = '29374' then ffqid = 82;
	else if cnccfdid = '29375' then ffqid = 82;
	else if cnccfdid = '29377' then ffqid = 82;
	else if cnccfdid = '29381' then ffqid = 82;
	else if cnccfdid = '29388' then ffqid = 82;
	else if cnccfdid = '29401' then ffqid = 13;
	else if cnccfdid = '29403' then ffqid = 74;
	else if cnccfdid = '29410' then ffqid = 7;
	else if cnccfdid = '29417' then ffqid = 8;
	else if cnccfdid = '29420' then ffqid = 7;
	else if cnccfdid = '29423' then ffqid = 7;
	else if cnccfdid = '29433' then ffqid = 66;
	else if cnccfdid = '29435' then ffqid = 66;
	else if cnccfdid = '29437' then ffqid = 74;
	else if cnccfdid = '29444' then ffqid = 66;
	else if cnccfdid = '29445' then ffqid = 66;
	else if cnccfdid = '29448' then ffqid = 89;
	else if cnccfdid = '29449' then ffqid = 66;
	else if cnccfdid = '29454' then ffqid = 74;
	else if cnccfdid = '29460' then ffqid = 131;
	else if cnccfdid = '29463' then ffqid = 153;
	else if cnccfdid = '29472' then ffqid = 74;
	else if cnccfdid = '29484' then ffqid = 163;
	else if cnccfdid = '29485' then ffqid = 163;
	else if cnccfdid = '29502' then ffqid = 23;
	else if cnccfdid = '29503' then ffqid = 23;
	else if cnccfdid = '29507' then ffqid = 160;
	else if cnccfdid = '29514' then ffqid = 74;
	else if cnccfdid = '29517' then ffqid = 74;
	else if cnccfdid = '29518' then ffqid = 74;
	else if cnccfdid = '29530' then ffqid = 95;
	else if cnccfdid = '29543' then ffqid = 160;
	else if cnccfdid = '29550' then ffqid = 160;
	else if cnccfdid = '29582' then ffqid = 104;
	else if cnccfdid = '29583' then ffqid = 104;
	else if cnccfdid = '29587' then ffqid = 142;
	else if cnccfdid = '29588' then ffqid = 160;
	else if cnccfdid = '29597' then ffqid = 94;
	else if cnccfdid = '29598' then ffqid = 160;
	else if cnccfdid = '29610' then ffqid = 160;
	else if cnccfdid = '29611' then ffqid = 160;
	else if cnccfdid = '29612' then ffqid = 160;
	else if cnccfdid = '29613' then ffqid = 160;
	else if cnccfdid = '29615' then ffqid = 160;
	else if cnccfdid = '29616' then ffqid = 160;
	else if cnccfdid = '29617' then ffqid = 160;
	else if cnccfdid = '29618' then ffqid = 160;
	else if cnccfdid = '29619' then ffqid = 160;
	else if cnccfdid = '29620' then ffqid = 160;
	else if cnccfdid = '29621' then ffqid = 160;
	else if cnccfdid = '29622' then ffqid = 160;
	else if cnccfdid = '29647' then ffqid = 85;
	else if cnccfdid = '29683' then ffqid = 40;
	else if cnccfdid = '29767' then ffqid = 59;
	else if cnccfdid = '29780' then ffqid = 143;
	else if cnccfdid = '29781' then ffqid = 160;
	else if cnccfdid = '29782' then ffqid = 160;
	else if cnccfdid = '29783' then ffqid = 13;
	else if cnccfdid = '29798' then ffqid = 12;
	else if cnccfdid = '29834' then ffqid = 8;
	else if cnccfdid = '29835' then ffqid = 8;
	else if cnccfdid = '29897' then ffqid = 8;
	else if cnccfdid = '29911' then ffqid = 8;
	else if cnccfdid = '29912' then ffqid = 8;
	else if cnccfdid = '29914' then ffqid = 8;
	else if cnccfdid = '29915' then ffqid = 8;
	else if cnccfdid = '29976' then ffqid = 96;
	else if cnccfdid = '29999' then ffqid = 119;
	else if cnccfdid = '30039' then ffqid = 94;
	else if cnccfdid = '30040' then ffqid = 94;
	else if cnccfdid = '30041' then ffqid = 94;
	else if cnccfdid = '30042' then ffqid = 94;
	else if cnccfdid = '30043' then ffqid = 94;
	else if cnccfdid = '30044' then ffqid = 94;
	else if cnccfdid = '30047' then ffqid = 53;
	else if cnccfdid = '30052' then ffqid = 84;
	else if cnccfdid = '30064' then ffqid = 8;
	else if cnccfdid = '30066' then ffqid = 8;
	else if cnccfdid = '30080' then ffqid = 8;
	else if cnccfdid = '30091' then ffqid = 8;
	else if cnccfdid = '30101' then ffqid = 7;
	else if cnccfdid = '30171' then ffqid = 8;
	else if cnccfdid = '30172' then ffqid = 8;
	else if cnccfdid = '30174' then ffqid = 8;
	else if cnccfdid = '30187' then ffqid = 8;
	else if cnccfdid = '30212' then ffqid = 33.1;
	else if cnccfdid = '30264' then ffqid = 8;
	else if cnccfdid = '30271' then ffqid = 8;
	else if cnccfdid = '30277' then ffqid = 8;
	else if cnccfdid = '30317' then ffqid = 8;
	else if cnccfdid = '30363' then ffqid = 8;
	else if cnccfdid = '30364' then ffqid = 8;
	else if cnccfdid = '30365' then ffqid = 8;
	else if cnccfdid = '30366' then ffqid = 8;
	else if cnccfdid = '30367' then ffqid = 8;
	else if cnccfdid = '30368' then ffqid = 8;
	else if cnccfdid = '30369' then ffqid = 8;
	else if cnccfdid = '30370' then ffqid = 8;
	else if cnccfdid = '30371' then ffqid = 8;
	else if cnccfdid = '30373' then ffqid = 8;
	else if cnccfdid = '30374' then ffqid = 8;
	else if cnccfdid = '30375' then ffqid = 8;
	else if cnccfdid = '30376' then ffqid = 8;
	else if cnccfdid = '30377' then ffqid = 8;
	else if cnccfdid = '30378' then ffqid = 8;
	else if cnccfdid = '30381' then ffqid = 8;
	else if cnccfdid = '30407' then ffqid = 8;
	else if cnccfdid = '30418' then ffqid = 8;
	else if cnccfdid = '30421' then ffqid = 8;
	else if cnccfdid = '30423' then ffqid = 8;
	else if cnccfdid = '30430' then ffqid = 8;
	else if cnccfdid = '30431' then ffqid = 8;
	else if cnccfdid = '30432' then ffqid = 8;
	else if cnccfdid = '30433' then ffqid = 8;
	else if cnccfdid = '30435' then ffqid = 8;
	else if cnccfdid = '30436' then ffqid = 8;
	else if cnccfdid = '30444' then ffqid = 7;
	else if cnccfdid = '30445' then ffqid = 7;
	else if cnccfdid = '30447' then ffqid = 7;
	else if cnccfdid = '30451' then ffqid = 8;
	else if cnccfdid = '30454' then ffqid = 7;
	else if cnccfdid = '30464' then ffqid = 8;
	else if cnccfdid = '30465' then ffqid = 8;
	else if cnccfdid = '30503' then ffqid = 8;
	else if cnccfdid = '30504' then ffqid = 8;
	else if cnccfdid = '30509' then ffqid = 8;
	else if cnccfdid = '30510' then ffqid = 8;
	else if cnccfdid = '30511' then ffqid = 8;
	else if cnccfdid = '30515' then ffqid = 8;
	else if cnccfdid = '30517' then ffqid = 8;
	else if cnccfdid = '30519' then ffqid = 8;
	else if cnccfdid = '30520' then ffqid = 8;
	else if cnccfdid = '30524' then ffqid = 8;
	else if cnccfdid = '30526' then ffqid = 8;
	else if cnccfdid = '30527' then ffqid = 8;
	else if cnccfdid = '30534' then ffqid = 8;
	else if cnccfdid = '30539' then ffqid = 8;
	else if cnccfdid = '30542' then ffqid = 8;
	else if cnccfdid = '30551' then ffqid = 8;
	else if cnccfdid = '30553' then ffqid = 8;
	else if cnccfdid = '30568' then ffqid = 8;
	else if cnccfdid = '30598' then ffqid = 7;
	else if cnccfdid = '30604' then ffqid = 7;
	else if cnccfdid = '30606' then ffqid = 8;
	else if cnccfdid = '30607' then ffqid = 8;
	else if cnccfdid = '30608' then ffqid = 8;
	else if cnccfdid = '30611' then ffqid = 8;
	else if cnccfdid = '30612' then ffqid = 8;
	else if cnccfdid = '30613' then ffqid = 8;
	else if cnccfdid = '30615' then ffqid = 8;
	else if cnccfdid = '30616' then ffqid = 8;
	else if cnccfdid = '30617' then ffqid = 8;
	else if cnccfdid = '30620' then ffqid = 8;
	else if cnccfdid = '30622' then ffqid = 8;
	else if cnccfdid = '30623' then ffqid = 8;
	else if cnccfdid = '30625' then ffqid = 8;
	else if cnccfdid = '30626' then ffqid = 8;
	else if cnccfdid = '30632' then ffqid = 7;
	else if cnccfdid = '30634' then ffqid = 7;
	else if cnccfdid = '30637' then ffqid = 7;
	else if cnccfdid = '30641' then ffqid = 7;
	else if cnccfdid = '30644' then ffqid = 7;
	else if cnccfdid = '30650' then ffqid = 8;
	else if cnccfdid = '30655' then ffqid = 8;
	else if cnccfdid = '30675' then ffqid = 7;
	else if cnccfdid = '30682' then ffqid = 8;
	else if cnccfdid = '30704' then ffqid = 8;
	else if cnccfdid = '30724' then ffqid = 8;
	else if cnccfdid = '30737' then ffqid = 8;
	else if cnccfdid = '30738' then ffqid = 8;
	else if cnccfdid = '30742' then ffqid = 8;
	else if cnccfdid = '30744' then ffqid = 8;
	else if cnccfdid = '30749' then ffqid = 8;
	else if cnccfdid = '30752' then ffqid = 7;
	else if cnccfdid = '30753' then ffqid = 7;
	else if cnccfdid = '30760' then ffqid = 8;
	else if cnccfdid = '30762' then ffqid = 8;
	else if cnccfdid = '30764' then ffqid = 8;
	else if cnccfdid = '30768' then ffqid = 8;
	else if cnccfdid = '30772' then ffqid = 8;
	else if cnccfdid = '30774' then ffqid = 8;
	else if cnccfdid = '30775' then ffqid = 8;
	else if cnccfdid = '30776' then ffqid = 8;
	else if cnccfdid = '30780' then ffqid = 8;
	else if cnccfdid = '30824' then ffqid = 103;
	else if cnccfdid = '30827' then ffqid = 98;
	else if cnccfdid = '30829' then ffqid = 98;
	else if cnccfdid = '30833' then ffqid = 100;
	else if cnccfdid = '30838' then ffqid = 103;
	else if cnccfdid = '30841' then ffqid = 103;
	else if cnccfdid = '30844' then ffqid = 103;
	else if cnccfdid = '30853' then ffqid = 102;
	else if cnccfdid = '30854' then ffqid = 102;
	else if cnccfdid = '30857' then ffqid = 102;
	else if cnccfdid = '30862' then ffqid = 102;
	else if cnccfdid = '30863' then ffqid = 102;
	else if cnccfdid = '30864' then ffqid = 102;
	else if cnccfdid = '30865' then ffqid = 103;
	else if cnccfdid = '30868' then ffqid = 102;
	else if cnccfdid = '30881' then ffqid = 103;
	else if cnccfdid = '30885' then ffqid = 102;
	else if cnccfdid = '30890' then ffqid = 103;
	else if cnccfdid = '30893' then ffqid = 102;
	else if cnccfdid = '30895' then ffqid = 100;
	else if cnccfdid = '30896' then ffqid = 101;
	else if cnccfdid = '30898' then ffqid = 100;
	else if cnccfdid = '30900' then ffqid = 102;
	else if cnccfdid = '30905' then ffqid = 102;
	else if cnccfdid = '30906' then ffqid = 102;
	else if cnccfdid = '30910' then ffqid = 104;
	else if cnccfdid = '30916' then ffqid = 103;
	else if cnccfdid = '30919' then ffqid = 103;
	else if cnccfdid = '30922' then ffqid = 103;
	else if cnccfdid = '30928' then ffqid = 103;
	else if cnccfdid = '30929' then ffqid = 103;
	else if cnccfdid = '30930' then ffqid = 103;
	else if cnccfdid = '30940' then ffqid = 103;
	else if cnccfdid = '30941' then ffqid = 103;
	else if cnccfdid = '30945' then ffqid = 103;
	else if cnccfdid = '30954' then ffqid = 103;
	else if cnccfdid = '30956' then ffqid = 103;
	else if cnccfdid = '30958' then ffqid = 102;
	else if cnccfdid = '30960' then ffqid = 103;
	else if cnccfdid = '30966' then ffqid = 103;
	else if cnccfdid = '30968' then ffqid = 103;
	else if cnccfdid = '30972' then ffqid = 102;
	else if cnccfdid = '30975' then ffqid = 102;
	else if cnccfdid = '30978' then ffqid = 103;
	else if cnccfdid = '30979' then ffqid = 103;
	else if cnccfdid = '30985' then ffqid = 100;
	else if cnccfdid = '30986' then ffqid = 100;
	else if cnccfdid = '30988' then ffqid = 100;
	else if cnccfdid = '30990' then ffqid = 100;
	else if cnccfdid = '30992' then ffqid = 100;
	else if cnccfdid = '30997' then ffqid = 100;
	else if cnccfdid = '31000' then ffqid = 103;
	else if cnccfdid = '31004' then ffqid = 101;
	else if cnccfdid = '31007' then ffqid = 101;
	else if cnccfdid = '31008' then ffqid = 101;
	else if cnccfdid = '31009' then ffqid = 101;
	else if cnccfdid = '31012' then ffqid = 101;
	else if cnccfdid = '31016' then ffqid = 101;
	else if cnccfdid = '31029' then ffqid = 101;
	else if cnccfdid = '31030' then ffqid = 101;
	else if cnccfdid = '31031' then ffqid = 100;
	else if cnccfdid = '31032' then ffqid = 101;
	else if cnccfdid = '31034' then ffqid = 101;
	else if cnccfdid = '31038' then ffqid = 101;
	else if cnccfdid = '31039' then ffqid = 101;
	else if cnccfdid = '31040' then ffqid = 101;
	else if cnccfdid = '31043' then ffqid = 101;
	else if cnccfdid = '31046' then ffqid = 101;
	else if cnccfdid = '31048' then ffqid = 101;
	else if cnccfdid = '31051' then ffqid = 103;
	else if cnccfdid = '31053' then ffqid = 103;
	else if cnccfdid = '31054' then ffqid = 101;
	else if cnccfdid = '31056' then ffqid = 101;
	else if cnccfdid = '31057' then ffqid = 103;
	else if cnccfdid = '31066' then ffqid = 101;
	else if cnccfdid = '31070' then ffqid = 101;
	else if cnccfdid = '31071' then ffqid = 101;
	else if cnccfdid = '31075' then ffqid = 101;
	else if cnccfdid = '31076' then ffqid = 101;
	else if cnccfdid = '31079' then ffqid = 101;
	else if cnccfdid = '31081' then ffqid = 94;
	else if cnccfdid = '31089' then ffqid = 69;
	else if cnccfdid = '31090' then ffqid = 69;
	else if cnccfdid = '31480' then ffqid = 29;
	else if cnccfdid = '31482' then ffqid = 26;
	else if cnccfdid = '31484' then ffqid = 29;
	else if cnccfdid = '31486' then ffqid = 74;
	else if cnccfdid = '31487' then ffqid = 70;
	else if cnccfdid = '31488' then ffqid = 70;
	else if cnccfdid = '31489' then ffqid = 70;
	else if cnccfdid = '31496' then ffqid = 70;
	else if cnccfdid = '31499' then ffqid = 75;
	else if cnccfdid = '31500' then ffqid = 75;
	else if cnccfdid = '31502' then ffqid = 68;
	else if cnccfdid = '31505' then ffqid = 155;
	else if cnccfdid = '31506' then ffqid = 155;
	else if cnccfdid = '31507' then ffqid = 154;
	else if cnccfdid = '31509' then ffqid = 70;
	else if cnccfdid = '31510' then ffqid = 70;
	else if cnccfdid = '31511' then ffqid = 71;
	else if cnccfdid = '31513' then ffqid = 70;
	else if cnccfdid = '31514' then ffqid = 70;
	else if cnccfdid = '31515' then ffqid = 70;
	else if cnccfdid = '31516' then ffqid = 70;
	else if cnccfdid = '31517' then ffqid = 70;
	else if cnccfdid = '31518' then ffqid = 70;
	else if cnccfdid = '31519' then ffqid = 70;
	else if cnccfdid = '31520' then ffqid = 66;
	else if cnccfdid = '31521' then ffqid = 66;
	else if cnccfdid = '31522' then ffqid = 160;
	else if cnccfdid = '31523' then ffqid = 65;
	else if cnccfdid = '31524' then ffqid = 65;
	else if cnccfdid = '31525' then ffqid = 70;
	else if cnccfdid = '31526' then ffqid = 70;
	else if cnccfdid = '31527' then ffqid = 74;
	else if cnccfdid = '31528' then ffqid = 76;
	else if cnccfdid = '31529' then ffqid = 71;
	else if cnccfdid = '31531' then ffqid = 71;
	else if cnccfdid = '31532' then ffqid = 64;
	else if cnccfdid = '31533' then ffqid = 64;
	else if cnccfdid = '31535' then ffqid = 64;
	else if cnccfdid = '31536' then ffqid = 71;
	else if cnccfdid = '31537' then ffqid = 64;
	else if cnccfdid = '31538' then ffqid = 64;
	else if cnccfdid = '31539' then ffqid = 64;
	else if cnccfdid = '31540' then ffqid = 71;
	else if cnccfdid = '31542' then ffqid = 71;
	else if cnccfdid = '31543' then ffqid = 40;
	else if cnccfdid = '31544' then ffqid = 65;
	else if cnccfdid = '31545' then ffqid = 65;
	else if cnccfdid = '31547' then ffqid = 40;
	else if cnccfdid = '31550' then ffqid = 71;
	else if cnccfdid = '31553' then ffqid = 104;
	else if cnccfdid = '31569' then ffqid = 71;
	else if cnccfdid = '31570' then ffqid = 71;
	else if cnccfdid = '31571' then ffqid = 71;
	else if cnccfdid = '31572' then ffqid = 71;
	else if cnccfdid = '31574' then ffqid = 71;
	else if cnccfdid = '31575' then ffqid = 71;
	else if cnccfdid = '31579' then ffqid = 70;
	else if cnccfdid = '31582' then ffqid = 71;
	else if cnccfdid = '31585' then ffqid = 65;
	else if cnccfdid = '31586' then ffqid = 71;
	else if cnccfdid = '31587' then ffqid = 71;
	else if cnccfdid = '31588' then ffqid = 71;
	else if cnccfdid = '31589' then ffqid = 71;
	else if cnccfdid = '31590' then ffqid = 71;
	else if cnccfdid = '31592' then ffqid = 71;
	else if cnccfdid = '31593' then ffqid = 71;
	else if cnccfdid = '31595' then ffqid = 70;
	else if cnccfdid = '31596' then ffqid = 67;
	else if cnccfdid = '31599' then ffqid = 71;
	else if cnccfdid = '31600' then ffqid = 71;
	else if cnccfdid = '31601' then ffqid = 71;
	else if cnccfdid = '31602' then ffqid = 80;
	else if cnccfdid = '31604' then ffqid = 160;
	else if cnccfdid = '31612' then ffqid = 35;
	else if cnccfdid = '31617' then ffqid = 66;
	else if cnccfdid = '31620' then ffqid = 66;
	else if cnccfdid = '31628' then ffqid = 29;
	else if cnccfdid = '31630' then ffqid = 29;
	else if cnccfdid = '31636' then ffqid = 29;
	else if cnccfdid = '31639' then ffqid = 29;
	else if cnccfdid = '31640' then ffqid = 29;
	else if cnccfdid = '31641' then ffqid = 29;
	else if cnccfdid = '31642' then ffqid = 29;
	else if cnccfdid = '31648' then ffqid = 29;
	else if cnccfdid = '31653' then ffqid = 29;
	else if cnccfdid = '31659' then ffqid = 29;
	else if cnccfdid = '31661' then ffqid = 52;
	else if cnccfdid = '31664' then ffqid = 89;
	else if cnccfdid = '31665' then ffqid = 131;
	else if cnccfdid = '31666' then ffqid = 160;
	else if cnccfdid = '31667' then ffqid = 93;
	else if cnccfdid = '31670' then ffqid = 8;
	else if cnccfdid = '31672' then ffqid = 153;
	else if cnccfdid = '31674' then ffqid = 24;
	else if cnccfdid = '31677' then ffqid = 123;
	else if cnccfdid = '31678' then ffqid = 123;
	else if cnccfdid = '31682' then ffqid = 123;
	else if cnccfdid = '31687' then ffqid = 68;
	else if cnccfdid = '31688' then ffqid = 69;
	else if cnccfdid = '31703' then ffqid = 57;
	else if cnccfdid = '31704' then ffqid = 98;
	else if cnccfdid = '31705' then ffqid = 98;
	else if cnccfdid = '31706' then ffqid = 98;
	else if cnccfdid = '31708' then ffqid = 133;
	else if cnccfdid = '31711' then ffqid = 135;
	else if cnccfdid = '31716' then ffqid = 74;
	else if cnccfdid = '31755' then ffqid = 74;
	else if cnccfdid = '31759' then ffqid = 89;
	else if cnccfdid = '31761' then ffqid = 67;
	else if cnccfdid = '31764' then ffqid = 99;
	else if cnccfdid = '31780' then ffqid = 82;
	else if cnccfdid = '31806' then ffqid = 160;
	else if cnccfdid = '31859' then ffqid = 99;
	else if cnccfdid = '31861' then ffqid = 74;
	else if cnccfdid = '31910' then ffqid = 175;
	else if cnccfdid = '31911' then ffqid = 161;
	else if cnccfdid = '31937' then ffqid = 175;
	else if cnccfdid = '31938' then ffqid = 175;
	else if cnccfdid = '31951' then ffqid = 115.1;
	else if cnccfdid = '31958' then ffqid = 104;
	else if cnccfdid = '31962' then ffqid = 175;
	else if cnccfdid = '31967' then ffqid = 85;
	else if cnccfdid = '31968' then ffqid = 85;
	else if cnccfdid = '31975' then ffqid = 104;
	else if cnccfdid = '31976' then ffqid = 160;
	else if cnccfdid = '32026' then ffqid = 137;
	else if cnccfdid = '32029' then ffqid = 85;
	else if cnccfdid = '32031' then ffqid = 85;
	else if cnccfdid = '32032' then ffqid = 85;
	else if cnccfdid = '32033' then ffqid = 85;
	else if cnccfdid = '32034' then ffqid = 85;
	else if cnccfdid = '32036' then ffqid = 85;
	else if cnccfdid = '32037' then ffqid = 85;
	else if cnccfdid = '32040' then ffqid = 85;
	else if cnccfdid = '32041' then ffqid = 73;
	else if cnccfdid = '32042' then ffqid = 85;
	else if cnccfdid = '32043' then ffqid = 103;
	else if cnccfdid = '32047' then ffqid = 159;
	else if cnccfdid = '32049' then ffqid = 82;
	else if cnccfdid = '32054' then ffqid = 61.3;
	else if cnccfdid = '32055' then ffqid = 61.3;
	else if cnccfdid = '32071' then ffqid = 163;
	else if cnccfdid = '32072' then ffqid = 82;
	else if cnccfdid = '32116' then ffqid = 133;
	else if cnccfdid = '32119' then ffqid = 133;
	else if cnccfdid = '32123' then ffqid = 121;
	else if cnccfdid = '32167' then ffqid = 99;
	else if cnccfdid = '32203' then ffqid = 121;
	else if cnccfdid = '32205' then ffqid = 121;
	else if cnccfdid = '32214' then ffqid = 121;
	else if cnccfdid = '32222' then ffqid = 121;
	else if cnccfdid = '32223' then ffqid = 120;
	else if cnccfdid = '32230' then ffqid = 121;
	else if cnccfdid = '32279' then ffqid = 121;
	else if cnccfdid = '32321' then ffqid = 160;
	else if cnccfdid = '32324' then ffqid = 12;
	else if cnccfdid = '32325' then ffqid = 12;
	else if cnccfdid = '32330' then ffqid = 136;
	else if cnccfdid = '32331' then ffqid = 136;
	else if cnccfdid = '32340' then ffqid = 136;
	else if cnccfdid = '32343' then ffqid = 136;
	else if cnccfdid = '32348' then ffqid = 136;
	else if cnccfdid = '32363' then ffqid = 163;
	else if cnccfdid = '32365' then ffqid = 125;
	else if cnccfdid = '32366' then ffqid = 126.1;
	else if cnccfdid = '32367' then ffqid = 126.1;
	else if cnccfdid = '32371' then ffqid = 126.1;
	else if cnccfdid = '32373' then ffqid = 126.1;
	else if cnccfdid = '32375' then ffqid = 126.1;
	else if cnccfdid = '32376' then ffqid = 126.1;
	else if cnccfdid = '32380' then ffqid = 126.1;
	else if cnccfdid = '32385' then ffqid = 175;
	else if cnccfdid = '32386' then ffqid = 126.1;
	else if cnccfdid = '32387' then ffqid = 160;
	else if cnccfdid = '32420' then ffqid = 98;
	else if cnccfdid = '32421' then ffqid = 98;
	else if cnccfdid = '32428' then ffqid = 98;
	else if cnccfdid = '32429' then ffqid = 98;
	else if cnccfdid = '32432' then ffqid = 98;
	else if cnccfdid = '32436' then ffqid = 98;
	else if cnccfdid = '32455' then ffqid = 98;
	else if cnccfdid = '32456' then ffqid = 98;
	else if cnccfdid = '32462' then ffqid = 98;
	else if cnccfdid = '32463' then ffqid = 98;
	else if cnccfdid = '32475' then ffqid = 98;
	else if cnccfdid = '32509' then ffqid = 66;
	else if cnccfdid = '32514' then ffqid = 74;
	else if cnccfdid = '32543' then ffqid = 74;
	else if cnccfdid = '32563' then ffqid = 88;
	else if cnccfdid = '32593' then ffqid = 88;
	else if cnccfdid = '32605' then ffqid = 145;
	else if cnccfdid = '32606' then ffqid = 145;
	else if cnccfdid = '32607' then ffqid = 145;
	else if cnccfdid = '32624' then ffqid = 88;
	else if cnccfdid = '32632' then ffqid = 88;
	else if cnccfdid = '32643' then ffqid = 88;
	else if cnccfdid = '32644' then ffqid = 88;
	else if cnccfdid = '32653' then ffqid = 88;
	else if cnccfdid = '32687' then ffqid = 145;
	else if cnccfdid = '32690' then ffqid = 128;
	else if cnccfdid = '32693' then ffqid = 128;
	else if cnccfdid = '32704' then ffqid = 129;
	else if cnccfdid = '32708' then ffqid = 129;
	else if cnccfdid = '32709' then ffqid = 129;
	else if cnccfdid = '32710' then ffqid = 129;
	else if cnccfdid = '32770' then ffqid = 175;
	else if cnccfdid = '32776' then ffqid = 175;
	else if cnccfdid = '32788' then ffqid = 104;
	else if cnccfdid = '32820' then ffqid = 66;
	else if cnccfdid = '32828' then ffqid = 85;
	else if cnccfdid = '32831' then ffqid = 66;
	else if cnccfdid = '32834' then ffqid = 66;
	else if cnccfdid = '32849' then ffqid = 66;
	else if cnccfdid = '32852' then ffqid = 66;
	else if cnccfdid = '32853' then ffqid = 66;
	else if cnccfdid = '32859' then ffqid = 8;
	else if cnccfdid = '32860' then ffqid = 86;
	else if cnccfdid = '32861' then ffqid = 89;
	else if cnccfdid = '32864' then ffqid = 131;
	else if cnccfdid = '32876' then ffqid = 33.1;
	else if cnccfdid = '32879' then ffqid = 131;
	else if cnccfdid = '32881' then ffqid = 131;
	else if cnccfdid = '32891' then ffqid = 142;
	else if cnccfdid = '32894' then ffqid = 26;
	else if cnccfdid = '32896' then ffqid = 74;
	else if cnccfdid = '32897' then ffqid = 74;
	else if cnccfdid = '32898' then ffqid = 74;
	else if cnccfdid = '32900' then ffqid = 70;
	else if cnccfdid = '32925' then ffqid = 70;
	else if cnccfdid = '32926' then ffqid = 99;
	else if cnccfdid = '32939' then ffqid = 61.3;
	else if cnccfdid = '32940' then ffqid = 61.3;
	else if cnccfdid = '32941' then ffqid = 162;
	else if cnccfdid = '32943' then ffqid = 34;
	else if cnccfdid = '32944' then ffqid = 34;
	else if cnccfdid = '32960' then ffqid = 88;
	else if cnccfdid = '33023' then ffqid = 121;
	else if cnccfdid = '33037' then ffqid = 121;
	else if cnccfdid = '33087' then ffqid = 34;
	else if cnccfdid = '33094' then ffqid = 88;
	else if cnccfdid = '33121' then ffqid = 98;
	else if cnccfdid = '33123' then ffqid = 98;
	else if cnccfdid = '33128' then ffqid = 98;
	else if cnccfdid = '33166' then ffqid = 98;
	else if cnccfdid = '33170' then ffqid = 98;
	else if cnccfdid = '33171' then ffqid = 98;
	else if cnccfdid = '33174' then ffqid = 98;
	else if cnccfdid = '33177' then ffqid = 98;
	else if cnccfdid = '33216' then ffqid = 129;
	else if cnccfdid = '33217' then ffqid = 129;
	else if cnccfdid = '33340' then ffqid = 73;
	else if cnccfdid = '33349' then ffqid = 160;
	else if cnccfdid = '33353' then ffqid = 81;
	else if cnccfdid = '33354' then ffqid = 78;
	else if cnccfdid = '33356' then ffqid = 8;
	else if cnccfdid = '33357' then ffqid = 8;
	else if cnccfdid = '33359' then ffqid = 8;
	else if cnccfdid = '33363' then ffqid = 73;
	else if cnccfdid = '33366' then ffqid = 12;
	else if cnccfdid = '33372' then ffqid = 153;
	else if cnccfdid = '33379' then ffqid = 153;
	else if cnccfdid = '33380' then ffqid = 150;
	else if cnccfdid = '33381' then ffqid = 153;
	else if cnccfdid = '33385' then ffqid = 152.1;
	else if cnccfdid = '33425' then ffqid = 150;
	else if cnccfdid = '33435' then ffqid = 153;
	else if cnccfdid = '33436' then ffqid = 153;
	else if cnccfdid = '33437' then ffqid = 153;
	else if cnccfdid = '33441' then ffqid = 150;
	else if cnccfdid = '33443' then ffqid = 151;
	else if cnccfdid = '33444' then ffqid = 151;
	else if cnccfdid = '33447' then ffqid = 151;
	else if cnccfdid = '33448' then ffqid = 151;
	else if cnccfdid = '33449' then ffqid = 151;
	else if cnccfdid = '33450' then ffqid = 151;
	else if cnccfdid = '33453' then ffqid = 152.1;
	else if cnccfdid = '33455' then ffqid = 153;
	else if cnccfdid = '33457' then ffqid = 153;
	else if cnccfdid = '33458' then ffqid = 152.1;
	else if cnccfdid = '33459' then ffqid = 153;
	else if cnccfdid = '33461' then ffqid = 153;
	else if cnccfdid = '33464' then ffqid = 153;
	else if cnccfdid = '33467' then ffqid = 153;
	else if cnccfdid = '33470' then ffqid = 153;
	else if cnccfdid = '33471' then ffqid = 151;
	else if cnccfdid = '33474' then ffqid = 153;
	else if cnccfdid = '33477' then ffqid = 153;
	else if cnccfdid = '33488' then ffqid = 153;
	else if cnccfdid = '33490' then ffqid = 153;
	else if cnccfdid = '33502' then ffqid = 151;
	else if cnccfdid = '33506' then ffqid = 153;
	else if cnccfdid = '33519' then ffqid = 153;
	else if cnccfdid = '33520' then ffqid = 152.1;
	else if cnccfdid = '33521' then ffqid = 153;
	else if cnccfdid = '33529' then ffqid = 150;
	else if cnccfdid = '33530' then ffqid = 153;
	else if cnccfdid = '33531' then ffqid = 153;
	else if cnccfdid = '33535' then ffqid = 153;
	else if cnccfdid = '33537' then ffqid = 153;
	else if cnccfdid = '33540' then ffqid = 152.1;
	else if cnccfdid = '33542' then ffqid = 153;
	else if cnccfdid = '33546' then ffqid = 150;
	else if cnccfdid = '33554' then ffqid = 151;
	else if cnccfdid = '33566' then ffqid = 151;
	else if cnccfdid = '33575' then ffqid = 151;
	else if cnccfdid = '33579' then ffqid = 153;
	else if cnccfdid = '33601' then ffqid = 153;
	else if cnccfdid = '33610' then ffqid = 153;
	else if cnccfdid = '33618' then ffqid = 153;
	else if cnccfdid = '33649' then ffqid = 153;
	else if cnccfdid = '33678' then ffqid = 153;
	else if cnccfdid = '33707' then ffqid = 153;
	else if cnccfdid = '33733' then ffqid = 70;
	else if cnccfdid = '33745' then ffqid = 84;
	else if cnccfdid = '33748' then ffqid = 96;
	else if cnccfdid = '33749' then ffqid = 74;
	else if cnccfdid = '33751' then ffqid = 153;
	else if cnccfdid = '33752' then ffqid = 153;
	else if cnccfdid = '33760' then ffqid = 74;
	else if cnccfdid = '33779' then ffqid = 28;
	else if cnccfdid = '33780' then ffqid = 36;
	else if cnccfdid = '33782' then ffqid = 59;
	else if cnccfdid = '33783' then ffqid = 59;
	else if cnccfdid = '33784' then ffqid = 59;
	else if cnccfdid = '33786' then ffqid = 28;
	else if cnccfdid = '33787' then ffqid = 28;
	else if cnccfdid = '33791' then ffqid = 99;
	else if cnccfdid = '34253' then ffqid = 84;
	else if cnccfdid = '34352' then ffqid = 79;
	else if cnccfdid = '34373' then ffqid = 1;
	else if cnccfdid = '34406' then ffqid = 102;
	else if cnccfdid = '34408' then ffqid = 103;
	else if cnccfdid = '34410' then ffqid = 103;
	else if cnccfdid = '34414' then ffqid = 12;
	else if cnccfdid = '34415' then ffqid = 12;
	else if cnccfdid = '34419' then ffqid = 119;
	else if cnccfdid = '34420' then ffqid = 119;
	else if cnccfdid = '34421' then ffqid = 119;
	else if cnccfdid = '34423' then ffqid = 119;
	else if cnccfdid = '34424' then ffqid = 119;
	else if cnccfdid = '34426' then ffqid = 119;
	else if cnccfdid = '34431' then ffqid = 81;
	else if cnccfdid = '34441' then ffqid = 116;
	else if cnccfdid = '34442' then ffqid = 118;
	else if cnccfdid = '34446' then ffqid = 116;
	else if cnccfdid = '34453' then ffqid = 116;
	else if cnccfdid = '34454' then ffqid = 118;
	else if cnccfdid = '34460' then ffqid = 119;
	else if cnccfdid = '34472' then ffqid = 78;
	else if cnccfdid = '34511' then ffqid = 116;
	else if cnccfdid = '34528' then ffqid = 100;
	else if cnccfdid = '34534' then ffqid = 66;
	else if cnccfdid = '34536' then ffqid = 68;
	else if cnccfdid = '34548' then ffqid = 143;
	else if cnccfdid = '34572' then ffqid = 74;
	else if cnccfdid = '34578' then ffqid = 74;
	else if cnccfdid = '34580' then ffqid = 74;
	else if cnccfdid = '103086' then ffqid = 27;
	else if cnccfdid = '103089' then ffqid = 137;
	else if cnccfdid = '103090' then ffqid = 139.1;
	else if cnccfdid = '103091' then ffqid = 139.1;
	else if cnccfdid = '103092' then ffqid = 175;
	else if cnccfdid = '103093' then ffqid = 40;
	else if cnccfdid = '103126' then ffqid = 7;
	else if cnccfdid = '103172' then ffqid = 13;
	else if cnccfdid = '103186' then ffqid = 74;
	else if cnccfdid = '103191' then ffqid = 66;
	else if cnccfdid = '103197' then ffqid = 61;
	else if cnccfdid = '103198' then ffqid = 16.1;
	else if cnccfdid = '103221' then ffqid = 12;
	else if cnccfdid = '103229' then ffqid = 153;
	else if cnccfdid = '103234' then ffqid = 76;
	else if cnccfdid = '103303' then ffqid = 16.4;
	else if cnccfdid = '103348' then ffqid = 134;
	else if cnccfdid = '103349' then ffqid = 134;
	else if cnccfdid = '103362' then ffqid = 15;
	else if cnccfdid = '103363' then ffqid = 15;
	else if cnccfdid = '103364' then ffqid = 15;
	else if cnccfdid = '103366' then ffqid = 15;
	else if cnccfdid = '103367' then ffqid = 15;
	else if cnccfdid = '103368' then ffqid = 14;
	else if cnccfdid = '103370' then ffqid = 16.2;
	else if cnccfdid = '103372' then ffqid = 16;
	else if cnccfdid = '103373' then ffqid = 16.3;
	else if cnccfdid = '103375' then ffqid = 134;
	else if cnccfdid = '103379' then ffqid = 134;
	else if cnccfdid = '103381' then ffqid = 134;
	else if cnccfdid = '103382' then ffqid = 16.1;
	else if cnccfdid = '103384' then ffqid = 16.2;
	else if cnccfdid = '103386' then ffqid = 16.1;
	else if cnccfdid = '103393' then ffqid = 16.2;
	else if cnccfdid = '103399' then ffqid = 16.1;
	else if cnccfdid = '103404' then ffqid = 16.1;
	else if cnccfdid = '103410' then ffqid = 16.1;
	else if cnccfdid = '103419' then ffqid = 16.1;
	else if cnccfdid = '103425' then ffqid = 15;
	else if cnccfdid = '103435' then ffqid = 16.1;
	else if cnccfdid = '103436' then ffqid = 16.1;
	else if cnccfdid = '103439' then ffqid = 16.2;
	else if cnccfdid = '103440' then ffqid = 16.1;
	else if cnccfdid = '103442' then ffqid = 16.1;
	else if cnccfdid = '103443' then ffqid = 16.1;
	else if cnccfdid = '103444' then ffqid = 16.1;
	else if cnccfdid = '103445' then ffqid = 16.2;
	else if cnccfdid = '103446' then ffqid = 16.2;
	else if cnccfdid = '103451' then ffqid = 16.2;
	else if cnccfdid = '103456' then ffqid = 16.1;
	else if cnccfdid = '103457' then ffqid = 16.1;
	else if cnccfdid = '103458' then ffqid = 16.1;
	else if cnccfdid = '103470' then ffqid = 16.1;
	else if cnccfdid = '103514' then ffqid = 63.1;
	else if cnccfdid = '103515' then ffqid = 63.1;
	else if cnccfdid = '103516' then ffqid = 115.1;
	else if cnccfdid = '103518' then ffqid = 115.1;
	else if cnccfdid = '103520' then ffqid = 115.1;
	else if cnccfdid = '103521' then ffqid = 115.1;
	else if cnccfdid = '103537' then ffqid = 4;
	else if cnccfdid = '103538' then ffqid = 4;
	else if cnccfdid = '103539' then ffqid = 4;
	else if cnccfdid = '103540' then ffqid = 4;
	else if cnccfdid = '103542' then ffqid = 4;
	else if cnccfdid = '103543' then ffqid = 4;
	else if cnccfdid = '103544' then ffqid = 4;
	else if cnccfdid = '103545' then ffqid = 4;
	else if cnccfdid = '103546' then ffqid = 4;
	else if cnccfdid = '103547' then ffqid = 4;
	else if cnccfdid = '103548' then ffqid = 4;
	else if cnccfdid = '103549' then ffqid = 4;
	else if cnccfdid = '103551' then ffqid = 4;
	else if cnccfdid = '103552' then ffqid = 4;
	else if cnccfdid = '103553' then ffqid = 4;
	else if cnccfdid = '103556' then ffqid = 4;
	else if cnccfdid = '103557' then ffqid = 4;
	else if cnccfdid = '103558' then ffqid = 4;
	else if cnccfdid = '103567' then ffqid = 99;
	else if cnccfdid = '103569' then ffqid = 99;
	else if cnccfdid = '103570' then ffqid = 99;
	else if cnccfdid = '103572' then ffqid = 99;
	else if cnccfdid = '103573' then ffqid = 99;
	else if cnccfdid = '103574' then ffqid = 99;
	else if cnccfdid = '103578' then ffqid = 99;
	else if cnccfdid = '103580' then ffqid = 99;
	else if cnccfdid = '103581' then ffqid = 99;
	else if cnccfdid = '103583' then ffqid = 99;
	else if cnccfdid = '103584' then ffqid = 99;
	else if cnccfdid = '103591' then ffqid = 76.1;
	else if cnccfdid = '103627' then ffqid = 160;
	else if cnccfdid = '103629' then ffqid = 160;
	else if cnccfdid = '103632' then ffqid = 85;
	else if cnccfdid = '103633' then ffqid = 85;
	else if cnccfdid = '103635' then ffqid = 85;
	else if cnccfdid = '103638' then ffqid = 85;
	else if cnccfdid = '103640' then ffqid = 74;
	else if cnccfdid = '103652' then ffqid = 74;
	else if cnccfdid = '103658' then ffqid = 63.1;
	else if cnccfdid = '103660' then ffqid = 40;
	else if cnccfdid = '103661' then ffqid = 40;
	else if cnccfdid = '103662' then ffqid = 40;
	else if cnccfdid = '103673' then ffqid = 175;
	else if cnccfdid = '103674' then ffqid = 111;
	else if cnccfdid = '103681' then ffqid = 112;
	else if cnccfdid = '103682' then ffqid = 112;
	else if cnccfdid = '103683' then ffqid = 112;
	else if cnccfdid = '103693' then ffqid = 74;
	else if cnccfdid = '103734' then ffqid = 71;
	else if cnccfdid = '103735' then ffqid = 73;
	else if cnccfdid = '103746' then ffqid = 99;
	else if cnccfdid = '103747' then ffqid = 99;
	else if cnccfdid = '103749' then ffqid = 99;
	else if cnccfdid = '103757' then ffqid = 68;
	else if cnccfdid = '103762' then ffqid = 40;
	else if cnccfdid = '103763' then ffqid = 40;
	else if cnccfdid = '103764' then ffqid = 40;
	else if cnccfdid = '103765' then ffqid = 40;
	else if cnccfdid = '103767' then ffqid = 40;
	else if cnccfdid = '103769' then ffqid = 40;
	else if cnccfdid = '103771' then ffqid = 40;
	else if cnccfdid = '103772' then ffqid = 40;
	else if cnccfdid = '103775' then ffqid = 40;
	else if cnccfdid = '103776' then ffqid = 40;
	else if cnccfdid = '103783' then ffqid = 66;
	else if cnccfdid = '103800' then ffqid = 74;
	else if cnccfdid = '103804' then ffqid = 74;
	else if cnccfdid = '103834' then ffqid = 35;
	else if cnccfdid = '103835' then ffqid = 35;
	else if cnccfdid = '103840' then ffqid = 82;
	else if cnccfdid = '103841' then ffqid = 82;
	else if cnccfdid = '103842' then ffqid = 83;
	else if cnccfdid = '103844' then ffqid = 82;
	else if cnccfdid = '103845' then ffqid = 82;
	else if cnccfdid = '103850' then ffqid = 158;
	else if cnccfdid = '103853' then ffqid = 133;
	else if cnccfdid = '103855' then ffqid = 126;
	else if cnccfdid = '103856' then ffqid = 75;
	else if cnccfdid = '103857' then ffqid = 10;
	else if cnccfdid = '103861' then ffqid = 12;
	else if cnccfdid = '103862' then ffqid = 104;
	else if cnccfdid = '103874' then ffqid = 82;
	else if cnccfdid = '103875' then ffqid = 82;
	else if cnccfdid = '103881' then ffqid = 82;
	else if cnccfdid = '103888' then ffqid = 40;
	else if cnccfdid = '103890' then ffqid = 40;
	else if cnccfdid = '103892' then ffqid = 40;
	else if cnccfdid = '103897' then ffqid = 61.3;
	else if cnccfdid = '103898' then ffqid = 61.3;
	else if cnccfdid = '103899' then ffqid = 61.3;
	else if cnccfdid = '103900' then ffqid = 108;
	else if cnccfdid = '103901' then ffqid = 107;
	else if cnccfdid = '106021' then ffqid = 70;
	else if cnccfdid = '106024' then ffqid = 99;
	else if cnccfdid = '106040' then ffqid = 82;
	else if cnccfdid = '106048' then ffqid = 160;
	else if cnccfdid = '106055' then ffqid = 99;
	else if cnccfdid = '106056' then ffqid = 99;
	else if cnccfdid = '106058' then ffqid = 67;
	else if cnccfdid = '106061' then ffqid = 36;
	else if cnccfdid = '106069' then ffqid = 82;
	else if cnccfdid = '106073' then ffqid = 82;
	else if cnccfdid = '106074' then ffqid = 82;
	else if cnccfdid = '106077' then ffqid = 82;
	else if cnccfdid = '106108' then ffqid = 133;
	else if cnccfdid = '106109' then ffqid = 133;
	else if cnccfdid = '106112' then ffqid = 124;
	else if cnccfdid = '106113' then ffqid = 160;
	else if cnccfdid = '106114' then ffqid = 82;
	else if cnccfdid = '106122' then ffqid = 160;
	else if cnccfdid = '106123' then ffqid = 160;
	else if cnccfdid = '106130' then ffqid = 90;
	else if cnccfdid = '106134' then ffqid = 108;
	else if cnccfdid = '106137' then ffqid = 107;
	else if cnccfdid = '106138' then ffqid = 107;
	else if cnccfdid = '106139' then ffqid = 108;
	else if cnccfdid = '106140' then ffqid = 107;
	else if cnccfdid = '106142' then ffqid = 108;
	else if cnccfdid = '106143' then ffqid = 82;
	else if cnccfdid = '106144' then ffqid = 82;
	else if cnccfdid = '106179' then ffqid = 99;
	else if cnccfdid = '106180' then ffqid = 99;
	else if cnccfdid = '106181' then ffqid = 99;
	else if cnccfdid = '106183' then ffqid = 99;
	else if cnccfdid = '106184' then ffqid = 99;
	else if cnccfdid = '106187' then ffqid = 99;
	else if cnccfdid = '106188' then ffqid = 99;
	else if cnccfdid = '106191' then ffqid = 99;
	else if cnccfdid = '106196' then ffqid = 89;
	else if cnccfdid = '106204' then ffqid = 82;
	else if cnccfdid = '106206' then ffqid = 66;
	else if cnccfdid = '106208' then ffqid = 66;
	else if cnccfdid = '106209' then ffqid = 66;
	else if cnccfdid = '106210' then ffqid = 66;
	else if cnccfdid = '106215' then ffqid = 66;
	else if cnccfdid = '106218' then ffqid = 74;
	else if cnccfdid = '106224' then ffqid = 66;
	else if cnccfdid = '106235' then ffqid = 131;
	else if cnccfdid = '106236' then ffqid = 74;
	else if cnccfdid = '106237' then ffqid = 76.2;
	else if cnccfdid = '106282' then ffqid = 66;
	else if cnccfdid = '106293' then ffqid = 99;
	else if cnccfdid = '106297' then ffqid = 66;
	else if cnccfdid = '106303' then ffqid = 74;
	else if cnccfdid = '106304' then ffqid = 66;
	else if cnccfdid = '106310' then ffqid = 133;
	else if cnccfdid = '106318' then ffqid = 133;
	else if cnccfdid = '106322' then ffqid = 133;
	else if cnccfdid = '106323' then ffqid = 133;
	else if cnccfdid = '106332' then ffqid = 133;
	else if cnccfdid = '106334' then ffqid = 133;
	else if cnccfdid = '106345' then ffqid = 135;
	else if cnccfdid = '106346' then ffqid = 134;
	else if cnccfdid = '106347' then ffqid = 134;
	else if cnccfdid = '106348' then ffqid = 134;
	else if cnccfdid = '106349' then ffqid = 134;
	else if cnccfdid = '106350' then ffqid = 135;
	else if cnccfdid = '106351' then ffqid = 135;
	else if cnccfdid = '106353' then ffqid = 134;
	else if cnccfdid = '106354' then ffqid = 134;
	else if cnccfdid = '106368' then ffqid = 133;
	else if cnccfdid = '106376' then ffqid = 134;
	else if cnccfdid = '106378' then ffqid = 134;
	else if cnccfdid = '106379' then ffqid = 134;
	else if cnccfdid = '106385' then ffqid = 134;
	else if cnccfdid = '106387' then ffqid = 135;
	else if cnccfdid = '106390' then ffqid = 135;
	else if cnccfdid = '106393' then ffqid = 135;
	else if cnccfdid = '106399' then ffqid = 5;
	else if cnccfdid = '106401' then ffqid = 5;
	else if cnccfdid = '106420' then ffqid = 160;
	else if cnccfdid = '106431' then ffqid = 73;
	else if cnccfdid = '106432' then ffqid = 72;
	else if cnccfdid = '106434' then ffqid = 160;
	else if cnccfdid = '106437' then ffqid = 68;
	else if cnccfdid = '106438' then ffqid = 74;
	else if cnccfdid = '106457' then ffqid = 160;
	else if cnccfdid = '106465' then ffqid = 131;
	else if cnccfdid = '106466' then ffqid = 131;
	else if cnccfdid = '106468' then ffqid = 71;
	else if cnccfdid = '106470' then ffqid = 71;
	else if cnccfdid = '106472' then ffqid = 71;
	else if cnccfdid = '106474' then ffqid = 91;
	else if cnccfdid = '106475' then ffqid = 91;
	else if cnccfdid = '106476' then ffqid = 91;
	else if cnccfdid = '106477' then ffqid = 91;
	else if cnccfdid = '106478' then ffqid = 91;
	else if cnccfdid = '106479' then ffqid = 91;
	else if cnccfdid = '106481' then ffqid = 158;
	else if cnccfdid = '106603' then ffqid = 40;
	else if cnccfdid = '106609' then ffqid = 74;
	else if cnccfdid = '106610' then ffqid = 66;
	else if cnccfdid = '106614' then ffqid = 66;
	else if cnccfdid = '106633' then ffqid = 16;
	else if cnccfdid = '106635' then ffqid = 16;
	else if cnccfdid = '106641' then ffqid = 66;
	else if cnccfdid = '106643' then ffqid = 121;
	else if cnccfdid = '106651' then ffqid = 38;
	else if cnccfdid = '106653' then ffqid = 149;
	else if cnccfdid = '106663' then ffqid = 73;
	else if cnccfdid = '106672' then ffqid = 153;
	else if cnccfdid = '106675' then ffqid = 151;
	else if cnccfdid = '106684' then ffqid = 99;
	else if cnccfdid = '106686' then ffqid = 160;
	else if cnccfdid = '106687' then ffqid = 160;
	else if cnccfdid = '106688' then ffqid = 139;
	else if cnccfdid = '106689' then ffqid = 33;
	else if cnccfdid = '106690' then ffqid = 33.1;
	else if cnccfdid = '106691' then ffqid = 33.1;
	else if cnccfdid = '106692' then ffqid = 25;
	else if cnccfdid = '106693' then ffqid = 32;
	else if cnccfdid = '106694' then ffqid = 23;
	else if cnccfdid = '106695' then ffqid = 33.1;
	else if cnccfdid = '106778' then ffqid = 73;
	else if cnccfdid = '106782' then ffqid = 73;
	else if cnccfdid = '106783' then ffqid = 74;
	else if cnccfdid = '106854' then ffqid = 131;
	else if cnccfdid = '106861' then ffqid = 66;
	else if cnccfdid = '106872' then ffqid = 91;
	else if cnccfdid = '106873' then ffqid = 91;
	else if cnccfdid = '106874' then ffqid = 91;
	else if cnccfdid = '106875' then ffqid = 91;
	else if cnccfdid = '106876' then ffqid = 91;
	else if cnccfdid = '106877' then ffqid = 97;
	else if cnccfdid = '106879' then ffqid = 68;
	else if cnccfdid = '106880' then ffqid = 68;
	else if cnccfdid = '106886' then ffqid = 160;
	else if cnccfdid = '106889' then ffqid = 153;
	else if cnccfdid = '106892' then ffqid = 153;
	else if cnccfdid = '106898' then ffqid = 70;
	else if cnccfdid = '106899' then ffqid = 71;
	else if cnccfdid = '106901' then ffqid = 73;
	else if cnccfdid = '106904' then ffqid = 66;
	else if cnccfdid = '106915' then ffqid = 151;
	else if cnccfdid = '106916' then ffqid = 121;
	else if cnccfdid = '106917' then ffqid = 91;
	else if cnccfdid = '106928' then ffqid = 73;
	else if cnccfdid = '106929' then ffqid = 65;
	else if cnccfdid = '106931' then ffqid = 40;
	else if cnccfdid = '106934' then ffqid = 40;
	else if cnccfdid = '106937' then ffqid = 40;
	else if cnccfdid = '106942' then ffqid = 40;
	else if cnccfdid = '106943' then ffqid = 68;
	else if cnccfdid = '106949' then ffqid = 91;
	else if cnccfdid = '106950' then ffqid = 91;
	else if cnccfdid = '106951' then ffqid = 91;
	else if cnccfdid = '106952' then ffqid = 91;
	else if cnccfdid = '106953' then ffqid = 91;
	else if cnccfdid = '106956' then ffqid = 91;
	else if cnccfdid = '106957' then ffqid = 91;
	else if cnccfdid = '106963' then ffqid = 91;
	else if cnccfdid = '106974' then ffqid = 26;
	else if cnccfdid = '106975' then ffqid = 29;
	else if cnccfdid = '106979' then ffqid = 61.4;
	else if cnccfdid = '106980' then ffqid = 160;
	else if cnccfdid = '107000' then ffqid = 12;
	else if cnccfdid = '107036' then ffqid = 7;
	else if cnccfdid = '107037' then ffqid = 7;
	else if cnccfdid = '107038' then ffqid = 7;
	else if cnccfdid = '107039' then ffqid = 7;
	else if cnccfdid = '107041' then ffqid = 7;
	else if cnccfdid = '107043' then ffqid = 7;
	else if cnccfdid = '107064' then ffqid = 49;
	else if cnccfdid = '107065' then ffqid = 40;
	else if cnccfdid = '107066' then ffqid = 104;
	else if cnccfdid = '107074' then ffqid = 61;
	else if cnccfdid = '107077' then ffqid = 7;
	else if cnccfdid = '107078' then ffqid = 8;
	else if cnccfdid = '107079' then ffqid = 8;
	else if cnccfdid = '107080' then ffqid = 7;
	else if cnccfdid = '107081' then ffqid = 7;
	else if cnccfdid = '107083' then ffqid = 7;
	else if cnccfdid = '107087' then ffqid = 7;
	else if cnccfdid = '107088' then ffqid = 12;
	else if cnccfdid = '107089' then ffqid = 12;
	else if cnccfdid = '107090' then ffqid = 12;
	else if cnccfdid = '107092' then ffqid = 12;
	else if cnccfdid = '107095' then ffqid = 12;
	else if cnccfdid = '107096' then ffqid = 12;
	else if cnccfdid = '107097' then ffqid = 12;
	else if cnccfdid = '107099' then ffqid = 12;
	else if cnccfdid = '107100' then ffqid = 12;
	else if cnccfdid = '107101' then ffqid = 12;
	else if cnccfdid = '107103' then ffqid = 12;
	else if cnccfdid = '107106' then ffqid = 13;
	else if cnccfdid = '107109' then ffqid = 12;
	else if cnccfdid = '107110' then ffqid = 12;
	else if cnccfdid = '107111' then ffqid = 12;
	else if cnccfdid = '107112' then ffqid = 12;
	else if cnccfdid = '107116' then ffqid = 7;
	else if cnccfdid = '107123' then ffqid = 7;
	else if cnccfdid = '107130' then ffqid = 8;
	else if cnccfdid = '107157' then ffqid = 8;
	else if cnccfdid = '107159' then ffqid = 8;
	else if cnccfdid = '107163' then ffqid = 8;
	else if cnccfdid = '107168' then ffqid = 8;
	else if cnccfdid = '107169' then ffqid = 8;
	else if cnccfdid = '107171' then ffqid = 8;
	else if cnccfdid = '107181' then ffqid = 8;
	else if cnccfdid = '107183' then ffqid = 8;
	else if cnccfdid = '107186' then ffqid = 8;
	else if cnccfdid = '107189' then ffqid = 8;
	else if cnccfdid = '107190' then ffqid = 8;
	else if cnccfdid = '107199' then ffqid = 8;
	else if cnccfdid = '107201' then ffqid = 8;
	else if cnccfdid = '107203' then ffqid = 8;
	else if cnccfdid = '107204' then ffqid = 8;
	else if cnccfdid = '107208' then ffqid = 7;
	else if cnccfdid = '107209' then ffqid = 7;
	else if cnccfdid = '107210' then ffqid = 7;
	else if cnccfdid = '107211' then ffqid = 7;
	else if cnccfdid = '107212' then ffqid = 7;
	else if cnccfdid = '107217' then ffqid = 8;
	else if cnccfdid = '107222' then ffqid = 7;
	else if cnccfdid = '107225' then ffqid = 8;
	else if cnccfdid = '107234' then ffqid = 8;
	else if cnccfdid = '107235' then ffqid = 8;
	else if cnccfdid = '107238' then ffqid = 8;
	else if cnccfdid = '107243' then ffqid = 8;
	else if cnccfdid = '107248' then ffqid = 8;
	else if cnccfdid = '107252' then ffqid = 7;
	else if cnccfdid = '107255' then ffqid = 7;
	else if cnccfdid = '107256' then ffqid = 7;
	else if cnccfdid = '107257' then ffqid = 7;
	else if cnccfdid = '107260' then ffqid = 8;
	else if cnccfdid = '107265' then ffqid = 8;
	else if cnccfdid = '107285' then ffqid = 8;
	else if cnccfdid = '107297' then ffqid = 8;
	else if cnccfdid = '107299' then ffqid = 8;
	else if cnccfdid = '107300' then ffqid = 8;
	else if cnccfdid = '107308' then ffqid = 8;
	else if cnccfdid = '107312' then ffqid = 8;
	else if cnccfdid = '107315' then ffqid = 7;
	else if cnccfdid = '107318' then ffqid = 7;
	else if cnccfdid = '107319' then ffqid = 7;
	else if cnccfdid = '107320' then ffqid = 7;
	else if cnccfdid = '107323' then ffqid = 8;
	else if cnccfdid = '107327' then ffqid = 8;
	else if cnccfdid = '107335' then ffqid = 8;
	else if cnccfdid = '107336' then ffqid = 8;
	else if cnccfdid = '107358' then ffqid = 8;
	else if cnccfdid = '107359' then ffqid = 8;
	else if cnccfdid = '107365' then ffqid = 8;
	else if cnccfdid = '107367' then ffqid = 8;
	else if cnccfdid = '107369' then ffqid = 8;
	else if cnccfdid = '107404' then ffqid = 8;
	else if cnccfdid = '107414' then ffqid = 8;
	else if cnccfdid = '107435' then ffqid = 8;
	else if cnccfdid = '107439' then ffqid = 8;
	else if cnccfdid = '107449' then ffqid = 8;
	else if cnccfdid = '107453' then ffqid = 8;
	else if cnccfdid = '107459' then ffqid = 8;
	else if cnccfdid = '107463' then ffqid = 8;
	else if cnccfdid = '107505' then ffqid = 8;
	else if cnccfdid = '107520' then ffqid = 8;
	else if cnccfdid = '107522' then ffqid = 8;
	else if cnccfdid = '107531' then ffqid = 8;
	else if cnccfdid = '107535' then ffqid = 8;
	else if cnccfdid = '107540' then ffqid = 8;
	else if cnccfdid = '107543' then ffqid = 8;
	else if cnccfdid = '107545' then ffqid = 8;
	else if cnccfdid = '107547' then ffqid = 8;
	else if cnccfdid = '107548' then ffqid = 8;
	else if cnccfdid = '107552' then ffqid = 8;
	else if cnccfdid = '107554' then ffqid = 8;
	else if cnccfdid = '107555' then ffqid = 8;
	else if cnccfdid = '107558' then ffqid = 7;
	else if cnccfdid = '107559' then ffqid = 7;
	else if cnccfdid = '107562' then ffqid = 7;
	else if cnccfdid = '107571' then ffqid = 11;
	else if cnccfdid = '107572' then ffqid = 12;
	else if cnccfdid = '107578' then ffqid = 94;
	else if cnccfdid = '107579' then ffqid = 94;
	else if cnccfdid = '107580' then ffqid = 94;
	else if cnccfdid = '107581' then ffqid = 23;
	else if cnccfdid = '107582' then ffqid = 94;
	else if cnccfdid = '107583' then ffqid = 94;
	else if cnccfdid = '107585' then ffqid = 61.3;
	else if cnccfdid = '107586' then ffqid = 160;
	else if cnccfdid = '107587' then ffqid = 33.1;
	else if cnccfdid = '107589' then ffqid = 160;
	else if cnccfdid = '107598' then ffqid = 5;
	else if cnccfdid = '107599' then ffqid = 5;
	else if cnccfdid = '107643' then ffqid = 7;
	else if cnccfdid = '107647' then ffqid = 8;
	else if cnccfdid = '107651' then ffqid = 40;
	else if cnccfdid = '107654' then ffqid = 175;
	else if cnccfdid = '107655' then ffqid = 175;
	else if cnccfdid = '107658' then ffqid = 104;
	else if cnccfdid = '107660' then ffqid = 72;
	else if cnccfdid = '107694' then ffqid = 139;
	else if cnccfdid = '107695' then ffqid = 72;
	else if cnccfdid = '107696' then ffqid = 119;
	else if cnccfdid = '107697' then ffqid = 61.3;
	else if cnccfdid = '107698' then ffqid = 61.3;
	else if cnccfdid = '107699' then ffqid = 10;
	else if cnccfdid = '107701' then ffqid = 9;
	else if cnccfdid = '107702' then ffqid = 9;
	else if cnccfdid = '107703' then ffqid = 9;
	else if cnccfdid = '107704' then ffqid = 9;
	else if cnccfdid = '107705' then ffqid = 9;
	else if cnccfdid = '107707' then ffqid = 10;
	else if cnccfdid = '107709' then ffqid = 9;
	else if cnccfdid = '107710' then ffqid = 9;
	else if cnccfdid = '107711' then ffqid = 9;
	else if cnccfdid = '107712' then ffqid = 10;
	else if cnccfdid = '107716' then ffqid = 9;
	else if cnccfdid = '107720' then ffqid = 10;
	else if cnccfdid = '107723' then ffqid = 9;
	else if cnccfdid = '107724' then ffqid = 9;
	else if cnccfdid = '107725' then ffqid = 9;
	else if cnccfdid = '107726' then ffqid = 9;
	else if cnccfdid = '107760' then ffqid = 66;
	else if cnccfdid = '107772' then ffqid = 74;
	else if cnccfdid = '107776' then ffqid = 66;
	else if cnccfdid = '107779' then ffqid = 74;
	else if cnccfdid = '107843' then ffqid = 111;
	else if cnccfdid = '107857' then ffqid = 112;
	else if cnccfdid = '107858' then ffqid = 175;
	else if cnccfdid = '107861' then ffqid = 61.3;
	else if cnccfdid = '107862' then ffqid = 61.3;
	else if cnccfdid = '107863' then ffqid = 29;
	else if cnccfdid = '107871' then ffqid = 99;
	else if cnccfdid = '107872' then ffqid = 99;
	else if cnccfdid = '107874' then ffqid = 99;
	else if cnccfdid = '107875' then ffqid = 99;
	else if cnccfdid = '107876' then ffqid = 66;
	else if cnccfdid = '107877' then ffqid = 99;
	else if cnccfdid = '107879' then ffqid = 74;
	else if cnccfdid = '107881' then ffqid = 66;
	else if cnccfdid = '107884' then ffqid = 74;
	else if cnccfdid = '107886' then ffqid = 10;
	else if cnccfdid = '107893' then ffqid = 23;
	else if cnccfdid = '107901' then ffqid = 66;
	else if cnccfdid = '107908' then ffqid = 66;
	else if cnccfdid = '107920' then ffqid = 66;
	else if cnccfdid = '107924' then ffqid = 74;
	else if cnccfdid = '107925' then ffqid = 74;
	else if cnccfdid = '107935' then ffqid = 66;
	else if cnccfdid = '107956' then ffqid = 9;
	else if cnccfdid = '107962' then ffqid = 10;
	else if cnccfdid = '107968' then ffqid = 10;
	else if cnccfdid = '107969' then ffqid = 9;
	else if cnccfdid = '107970' then ffqid = 9;
	else if cnccfdid = '107973' then ffqid = 9;
	else if cnccfdid = '107977' then ffqid = 10;
	else if cnccfdid = '107978' then ffqid = 10;
	else if cnccfdid = '107991' then ffqid = 9;
	else if cnccfdid = '107992' then ffqid = 10;
	else if cnccfdid = '107997' then ffqid = 10;
	else if cnccfdid = '108008' then ffqid = 10;
	else if cnccfdid = '108009' then ffqid = 10;
	else if cnccfdid = '108010' then ffqid = 10;
	else if cnccfdid = '108011' then ffqid = 10;
	else if cnccfdid = '108012' then ffqid = 10;
	else if cnccfdid = '108013' then ffqid = 10;
	else if cnccfdid = '108014' then ffqid = 10;
	else if cnccfdid = '108019' then ffqid = 9;
	else if cnccfdid = '108020' then ffqid = 10;
	else if cnccfdid = '108025' then ffqid = 9;
	else if cnccfdid = '108036' then ffqid = 10;
	else if cnccfdid = '108038' then ffqid = 9;
	else if cnccfdid = '108039' then ffqid = 10;
	else if cnccfdid = '108040' then ffqid = 10;
	else if cnccfdid = '108042' then ffqid = 10;
	else if cnccfdid = '108065' then ffqid = 99;
	else if cnccfdid = '108067' then ffqid = 99;
	else if cnccfdid = '108069' then ffqid = 99;
	else if cnccfdid = '108070' then ffqid = 99;
	else if cnccfdid = '108075' then ffqid = 99;
	else if cnccfdid = '108098' then ffqid = 144;
	else if cnccfdid = '108099' then ffqid = 144;
	else if cnccfdid = '108100' then ffqid = 160;
	else if cnccfdid = '108101' then ffqid = 145;
	else if cnccfdid = '108104' then ffqid = 66;
	else if cnccfdid = '108108' then ffqid = 89;
	else if cnccfdid = '108131' then ffqid = 66;
	else if cnccfdid = '108132' then ffqid = 66;
	else if cnccfdid = '108150' then ffqid = 131;
	else if cnccfdid = '108151' then ffqid = 131;
	else if cnccfdid = '108153' then ffqid = 6;
	else if cnccfdid = '108154' then ffqid = 6;
	else if cnccfdid = '108158' then ffqid = 160;
	else if cnccfdid = '108159' then ffqid = 160;
	else if cnccfdid = '108163' then ffqid = 66;
	else if cnccfdid = '108166' then ffqid = 2;
	else if cnccfdid = '108170' then ffqid = 8;
	else if cnccfdid = '108173' then ffqid = 23;
	else if cnccfdid = '108174' then ffqid = 160;
	else if cnccfdid = '108178' then ffqid = 74;
	else if cnccfdid = '108179' then ffqid = 136;
	else if cnccfdid = '108180' then ffqid = 126;
	else if cnccfdid = '108181' then ffqid = 126;
	else if cnccfdid = '108182' then ffqid = 126;
	else if cnccfdid = '108186' then ffqid = 126;
	else if cnccfdid = '108187' then ffqid = 126;
	else if cnccfdid = '108189' then ffqid = 126;
	else if cnccfdid = '108191' then ffqid = 66;
	else if cnccfdid = '108192' then ffqid = 66;
	else if cnccfdid = '108193' then ffqid = 66;
	else if cnccfdid = '108195' then ffqid = 66;
	else if cnccfdid = '108196' then ffqid = 80;
	else if cnccfdid = '108203' then ffqid = 73;
	else if cnccfdid = '108206' then ffqid = 66;
	else if cnccfdid = '108217' then ffqid = 160;
	else if cnccfdid = '108223' then ffqid = 153;
	else if cnccfdid = '108225' then ffqid = 66;
	else if cnccfdid = '108230' then ffqid = 61;
	else if cnccfdid = '108231' then ffqid = 126.1;
	else if cnccfdid = '108232' then ffqid = 126.1;
	else if cnccfdid = '108234' then ffqid = 125;
	else if cnccfdid = '108235' then ffqid = 106;
	else if cnccfdid = '108237' then ffqid = 125;
	else if cnccfdid = '108358' then ffqid = 85;
	else if cnccfdid = '108359' then ffqid = 160;
	else if cnccfdid = '108369' then ffqid = 73;
	else if cnccfdid = '108382' then ffqid = 160;
	else if cnccfdid = '108386' then ffqid = 116;
	else if cnccfdid = '108387' then ffqid = 117;
	else if cnccfdid = '108397' then ffqid = 83;
	else if cnccfdid = '108404' then ffqid = 160;
	else if cnccfdid = '108405' then ffqid = 160;
	else if cnccfdid = '108406' then ffqid = 163;
	else if cnccfdid = '108419' then ffqid = 25;
	else if cnccfdid = '108425' then ffqid = 121;
	else if cnccfdid = '108426' then ffqid = 122;
	else if cnccfdid = '108428' then ffqid = 121;
	else if cnccfdid = '108429' then ffqid = 121;
	else if cnccfdid = '108431' then ffqid = 15;
	else if cnccfdid = '108434' then ffqid = 82;
	else if cnccfdid = '108441' then ffqid = 82;
	else if cnccfdid = '108443' then ffqid = 160;
	else if cnccfdid = '108444' then ffqid = 160;
	else if cnccfdid = '108446' then ffqid = 82;
	else if cnccfdid = '108455' then ffqid = 40;
	else if cnccfdid = '108465' then ffqid = 73;
	else if cnccfdid = '108466' then ffqid = 74;
	else if cnccfdid = '108467' then ffqid = 73;
	else if cnccfdid = '108469' then ffqid = 74;
	else if cnccfdid = '108476' then ffqid = 5;
	else if cnccfdid = '108486' then ffqid = 82;
	else if cnccfdid = '108493' then ffqid = 82;
	else if cnccfdid = '108498' then ffqid = 82;
	else if cnccfdid = '108499' then ffqid = 82;
	else if cnccfdid = '108500' then ffqid = 82;
	else if cnccfdid = '108507' then ffqid = 82;
	else if cnccfdid = '108508' then ffqid = 82;
	else if cnccfdid = '108509' then ffqid = 82;
	else if cnccfdid = '108512' then ffqid = 82;
	else if cnccfdid = '108513' then ffqid = 82;
	else if cnccfdid = '108515' then ffqid = 82;
	else if cnccfdid = '108516' then ffqid = 61.4;
	else if cnccfdid = '108518' then ffqid = 61.4;
	else if cnccfdid = '108519' then ffqid = 61.4;
	else if cnccfdid = '108520' then ffqid = 61.4;
	else if cnccfdid = '108521' then ffqid = 61.4;
	else if cnccfdid = '108545' then ffqid = 1;
	else if cnccfdid = '108547' then ffqid = 144;
	else if cnccfdid = '108548' then ffqid = 8;
	else if cnccfdid = '108553' then ffqid = 90;
	else if cnccfdid = '108554' then ffqid = 90;
	else if cnccfdid = '108555' then ffqid = 90;
	else if cnccfdid = '108557' then ffqid = 90;
	else if cnccfdid = '108558' then ffqid = 90;
	else if cnccfdid = '108560' then ffqid = 90;
	else if cnccfdid = '108561' then ffqid = 90;
	else if cnccfdid = '108563' then ffqid = 90;
	else if cnccfdid = '108569' then ffqid = 90;
	else if cnccfdid = '108570' then ffqid = 90;
	else if cnccfdid = '108571' then ffqid = 90;
	else if cnccfdid = '108576' then ffqid = 82;
	else if cnccfdid = '108578' then ffqid = 82;
	else if cnccfdid = '108581' then ffqid = 121;
	else if cnccfdid = '108583' then ffqid = 88;
	else if cnccfdid = '108585' then ffqid = 88;
	else if cnccfdid = '108586' then ffqid = 88;
	else if cnccfdid = '108587' then ffqid = 8;
	else if cnccfdid = '108588' then ffqid = 8;
	else if cnccfdid = '108590' then ffqid = 8;
	else if cnccfdid = '108592' then ffqid = 8;
	else if cnccfdid = '108593' then ffqid = 8;
	else if cnccfdid = '108594' then ffqid = 7;
	else if cnccfdid = '108595' then ffqid = 8;
	else if cnccfdid = '108596' then ffqid = 8;
	else if cnccfdid = '108600' then ffqid = 8;
	else if cnccfdid = '108601' then ffqid = 8;
	else if cnccfdid = '108603' then ffqid = 8;
	else if cnccfdid = '108616' then ffqid = 90;
	else if cnccfdid = '108620' then ffqid = 82;
	else if cnccfdid = '108621' then ffqid = 82;
	else if cnccfdid = '108622' then ffqid = 133;
	else if cnccfdid = '108629' then ffqid = 68;
	else if cnccfdid = '108634' then ffqid = 37;
	else if cnccfdid = '108635' then ffqid = 7;
	else if cnccfdid = '108636' then ffqid = 7;
	else if cnccfdid = '108655' then ffqid = 74;
	else if cnccfdid = '108668' then ffqid = 153;
	else if cnccfdid = '108691' then ffqid = 73;
	else if cnccfdid = '108696' then ffqid = 160;
	else if cnccfdid = '108701' then ffqid = 99;
	else if cnccfdid = '108704' then ffqid = 99;
	else if cnccfdid = '108706' then ffqid = 99;
	else if cnccfdid = '108707' then ffqid = 131;
	else if cnccfdid = '108715' then ffqid = 153;
	else if cnccfdid = '108727' then ffqid = 153;
	else if cnccfdid = '108731' then ffqid = 153;
	else if cnccfdid = '108733' then ffqid = 151;
	else if cnccfdid = '108734' then ffqid = 153;
	else if cnccfdid = '108736' then ffqid = 153;
	else if cnccfdid = '108737' then ffqid = 153;
	else if cnccfdid = '108738' then ffqid = 153;
	else if cnccfdid = '108739' then ffqid = 153;
	else if cnccfdid = '108740' then ffqid = 151;
	else if cnccfdid = '108741' then ffqid = 151;
	else if cnccfdid = '108743' then ffqid = 151;
	else if cnccfdid = '108744' then ffqid = 153;
	else if cnccfdid = '108745' then ffqid = 153;
	else if cnccfdid = '108747' then ffqid = 151;
	else if cnccfdid = '108752' then ffqid = 153;
	else if cnccfdid = '108757' then ffqid = 153;
	else if cnccfdid = '108761' then ffqid = 153;
	else if cnccfdid = '108765' then ffqid = 153;
	else if cnccfdid = '108770' then ffqid = 153;
	else if cnccfdid = '108774' then ffqid = 153;
	else if cnccfdid = '108776' then ffqid = 152.1;
	else if cnccfdid = '108777' then ffqid = 153;
	else if cnccfdid = '108779' then ffqid = 153;
	else if cnccfdid = '108780' then ffqid = 152.1;
	else if cnccfdid = '108781' then ffqid = 152.1;
	else if cnccfdid = '108783' then ffqid = 153;
	else if cnccfdid = '108787' then ffqid = 153;
	else if cnccfdid = '108792' then ffqid = 151;
	else if cnccfdid = '108802' then ffqid = 153;
	else if cnccfdid = '108804' then ffqid = 151;
	else if cnccfdid = '108805' then ffqid = 151;
	else if cnccfdid = '108806' then ffqid = 151;
	else if cnccfdid = '108810' then ffqid = 151;
	else if cnccfdid = '108811' then ffqid = 153;
	else if cnccfdid = '108813' then ffqid = 153;
	else if cnccfdid = '108814' then ffqid = 152.1;
	else if cnccfdid = '108815' then ffqid = 151;
	else if cnccfdid = '108816' then ffqid = 151;
	else if cnccfdid = '108817' then ffqid = 153;
	else if cnccfdid = '108818' then ffqid = 151;
	else if cnccfdid = '108819' then ffqid = 151;
	else if cnccfdid = '108820' then ffqid = 152;
	else if cnccfdid = '108821' then ffqid = 153;
	else if cnccfdid = '108823' then ffqid = 150;
	else if cnccfdid = '108824' then ffqid = 150;
	else if cnccfdid = '108828' then ffqid = 150;
	else if cnccfdid = '108843' then ffqid = 152.1;
	else if cnccfdid = '108852' then ffqid = 151;
	else if cnccfdid = '108854' then ffqid = 151;
	else if cnccfdid = '108855' then ffqid = 151;
	else if cnccfdid = '108858' then ffqid = 151;
	else if cnccfdid = '108860' then ffqid = 151;
	else if cnccfdid = '108861' then ffqid = 151;
	else if cnccfdid = '108862' then ffqid = 151;
	else if cnccfdid = '108868' then ffqid = 153;
	else if cnccfdid = '108869' then ffqid = 152;
	else if cnccfdid = '108882' then ffqid = 153;
	else if cnccfdid = '108883' then ffqid = 151;
	else if cnccfdid = '108885' then ffqid = 153;
	else if cnccfdid = '108889' then ffqid = 73;
	else if cnccfdid = '108904' then ffqid = 150;
	else if cnccfdid = '108906' then ffqid = 8;
	else if cnccfdid = '108907' then ffqid = 8;
	else if cnccfdid = '108908' then ffqid = 115;
	else if cnccfdid = '108917' then ffqid = 148;
	else if cnccfdid = '108918' then ffqid = 147;
	else if cnccfdid = '108920' then ffqid = 148;
	else if cnccfdid = '108922' then ffqid = 148;
	else if cnccfdid = '108938' then ffqid = 160;
	else if cnccfdid = '108940' then ffqid = 66;
	else if cnccfdid = '108942' then ffqid = 160;
	else if cnccfdid = '108943' then ffqid = 160;
	else if cnccfdid = '108948' then ffqid = 121;
	else if cnccfdid = '108949' then ffqid = 66;
	else if cnccfdid = '108950' then ffqid = 66;
	else if cnccfdid = '108951' then ffqid = 66;
	else if cnccfdid = '108952' then ffqid = 66;
	else if cnccfdid = '108953' then ffqid = 65;
	else if cnccfdid = '108956' then ffqid = 40;
	else if cnccfdid = '108957' then ffqid = 160;
	else if cnccfdid = '108958' then ffqid = 160;
	else if cnccfdid = '108961' then ffqid = 158;
	else if cnccfdid = '108968' then ffqid = 73;
	else if cnccfdid = '108969' then ffqid = 73;
	else if cnccfdid = '108972' then ffqid = 73;
	else if cnccfdid = '108977' then ffqid = 73;
	else if cnccfdid = '108979' then ffqid = 73;
	else if cnccfdid = '108982' then ffqid = 73;
	else if cnccfdid = '108983' then ffqid = 73;
	else if cnccfdid = '108984' then ffqid = 73;
	else if cnccfdid = '108985' then ffqid = 73;
	else if cnccfdid = '108986' then ffqid = 73;
	else if cnccfdid = '108988' then ffqid = 73;
	else if cnccfdid = '108989' then ffqid = 73;
	else if cnccfdid = '108990' then ffqid = 73;
	else if cnccfdid = '108991' then ffqid = 73;
	else if cnccfdid = '108992' then ffqid = 73;
	else if cnccfdid = '108995' then ffqid = 73;
	else if cnccfdid = '108997' then ffqid = 73;
	else if cnccfdid = '109003' then ffqid = 73;
	else if cnccfdid = '109004' then ffqid = 73;
	else if cnccfdid = '109008' then ffqid = 73;
	else if cnccfdid = '109009' then ffqid = 73;
	else if cnccfdid = '109010' then ffqid = 73;
	else if cnccfdid = '109011' then ffqid = 73;
	else if cnccfdid = '109012' then ffqid = 73;
	else if cnccfdid = '109017' then ffqid = 73;
	else if cnccfdid = '109019' then ffqid = 73;
	else if cnccfdid = '109020' then ffqid = 73;
	else if cnccfdid = '109021' then ffqid = 73;
	else if cnccfdid = '109024' then ffqid = 73;
	else if cnccfdid = '109027' then ffqid = 73;
	else if cnccfdid = '109029' then ffqid = 73;
	else if cnccfdid = '109030' then ffqid = 73;
	else if cnccfdid = '109031' then ffqid = 73;
	else if cnccfdid = '109032' then ffqid = 118;
	else if cnccfdid = '109033' then ffqid = 119;
	else if cnccfdid = '109038' then ffqid = 61.3;
	else if cnccfdid = '109044' then ffqid = 160;
	else if cnccfdid = '109045' then ffqid = 160;
	else if cnccfdid = '109047' then ffqid = 160;
	else if cnccfdid = '109050' then ffqid = 160;
	else if cnccfdid = '109051' then ffqid = 160;
	else if cnccfdid = '109052' then ffqid = 160;
	else if cnccfdid = '109059' then ffqid = 66;
	else if cnccfdid = '109077' then ffqid = 66;
	else if cnccfdid = '109078' then ffqid = 74;
	else if cnccfdid = '109084' then ffqid = 99;
	else if cnccfdid = '109085' then ffqid = 99;
	else if cnccfdid = '109086' then ffqid = 66;
	else if cnccfdid = '109087' then ffqid = 66;
	else if cnccfdid = '109088' then ffqid = 66;
	else if cnccfdid = '109089' then ffqid = 74;
	else if cnccfdid = '109091' then ffqid = 66;
	else if cnccfdid = '109093' then ffqid = 79;
	else if cnccfdid = '109095' then ffqid = 66;
	else if cnccfdid = '109096' then ffqid = 66;
	else if cnccfdid = '109123' then ffqid = 162;
	else if cnccfdid = '109126' then ffqid = 74;
	else if cnccfdid = '109152' then ffqid = 93;
	else if cnccfdid = '109153' then ffqid = 93;
	else if cnccfdid = '109154' then ffqid = 93;
	else if cnccfdid = '109158' then ffqid = 149;
	else if cnccfdid = '109159' then ffqid = 160;
	else if cnccfdid = '109161' then ffqid = 127;
	else if cnccfdid = '109162' then ffqid = 40;
	else if cnccfdid = '109163' then ffqid = 40;
	else if cnccfdid = '109167' then ffqid = 145;
	else if cnccfdid = '109181' then ffqid = 80;
	else if cnccfdid = '109202' then ffqid = 121;
	else if cnccfdid = '109208' then ffqid = 121;
	else if cnccfdid = '109211' then ffqid = 121;
	else if cnccfdid = '109214' then ffqid = 121;
	else if cnccfdid = '109217' then ffqid = 121;
	else if cnccfdid = '109221' then ffqid = 121;
	else if cnccfdid = '109224' then ffqid = 121;
	else if cnccfdid = '109228' then ffqid = 121;
	else if cnccfdid = '109236' then ffqid = 121;
	else if cnccfdid = '109251' then ffqid = 121;
	else if cnccfdid = '109276' then ffqid = 121;
	else if cnccfdid = '109279' then ffqid = 121;
	else if cnccfdid = '109299' then ffqid = 121;
	else if cnccfdid = '109313' then ffqid = 121;
	else if cnccfdid = '109356' then ffqid = 121;
	else if cnccfdid = '109358' then ffqid = 121;
	else if cnccfdid = '109359' then ffqid = 121;
	else if cnccfdid = '109364' then ffqid = 121;
	else if cnccfdid = '109365' then ffqid = 121;
	else if cnccfdid = '109367' then ffqid = 121;
	else if cnccfdid = '109375' then ffqid = 121;
	else if cnccfdid = '109376' then ffqid = 121;
	else if cnccfdid = '109377' then ffqid = 121;
	else if cnccfdid = '109378' then ffqid = 120;
	else if cnccfdid = '109381' then ffqid = 121;
	else if cnccfdid = '109382' then ffqid = 121;
	else if cnccfdid = '109385' then ffqid = 121;
	else if cnccfdid = '109386' then ffqid = 121;
	else if cnccfdid = '109387' then ffqid = 121;
	else if cnccfdid = '109390' then ffqid = 121;
	else if cnccfdid = '109392' then ffqid = 121;
	else if cnccfdid = '109398' then ffqid = 121;
	else if cnccfdid = '109404' then ffqid = 121;
	else if cnccfdid = '109413' then ffqid = 121;
	else if cnccfdid = '109426' then ffqid = 121;
	else if cnccfdid = '109442' then ffqid = 121;
	else if cnccfdid = '109449' then ffqid = 121;
	else if cnccfdid = '109450' then ffqid = 121;
	else if cnccfdid = '109451' then ffqid = 121;
	else if cnccfdid = '109456' then ffqid = 121;
	else if cnccfdid = '109457' then ffqid = 121;
	else if cnccfdid = '109473' then ffqid = 121;
	else if cnccfdid = '109474' then ffqid = 121;
	else if cnccfdid = '109475' then ffqid = 121;
	else if cnccfdid = '109476' then ffqid = 121;
	else if cnccfdid = '109477' then ffqid = 121;
	else if cnccfdid = '109478' then ffqid = 121;
	else if cnccfdid = '109480' then ffqid = 121;
	else if cnccfdid = '109486' then ffqid = 121;
	else if cnccfdid = '109487' then ffqid = 121;
	else if cnccfdid = '109490' then ffqid = 121;
	else if cnccfdid = '109497' then ffqid = 121;
	else if cnccfdid = '109500' then ffqid = 121;
	else if cnccfdid = '109502' then ffqid = 121;
	else if cnccfdid = '109503' then ffqid = 121;
	else if cnccfdid = '109505' then ffqid = 121;
	else if cnccfdid = '109507' then ffqid = 121;
	else if cnccfdid = '109509' then ffqid = 121;
	else if cnccfdid = '109512' then ffqid = 121;
	else if cnccfdid = '109513' then ffqid = 121;
	else if cnccfdid = '109514' then ffqid = 121;
	else if cnccfdid = '109519' then ffqid = 121;
	else if cnccfdid = '109520' then ffqid = 121;
	else if cnccfdid = '109522' then ffqid = 121;
	else if cnccfdid = '109525' then ffqid = 121;
	else if cnccfdid = '109534' then ffqid = 121;
	else if cnccfdid = '109540' then ffqid = 121;
	else if cnccfdid = '109541' then ffqid = 121;
	else if cnccfdid = '109542' then ffqid = 119;
	else if cnccfdid = '109543' then ffqid = 121;
	else if cnccfdid = '109547' then ffqid = 121;
	else if cnccfdid = '109548' then ffqid = 121;
	else if cnccfdid = '109549' then ffqid = 121;
	else if cnccfdid = '109551' then ffqid = 121;
	else if cnccfdid = '109555' then ffqid = 121;
	else if cnccfdid = '109558' then ffqid = 121;
	else if cnccfdid = '109559' then ffqid = 121;
	else if cnccfdid = '109561' then ffqid = 121;
	else if cnccfdid = '109563' then ffqid = 121;
	else if cnccfdid = '109565' then ffqid = 121;
	else if cnccfdid = '109566' then ffqid = 121;
	else if cnccfdid = '109577' then ffqid = 121;
	else if cnccfdid = '109583' then ffqid = 74;
	else if cnccfdid = '109584' then ffqid = 66;
	else if cnccfdid = '109589' then ffqid = 150;
	else if cnccfdid = '109590' then ffqid = 16.1;
	else if cnccfdid = '109639' then ffqid = 74;
	else if cnccfdid = '109644' then ffqid = 66;
	else if cnccfdid = '109650' then ffqid = 75;
	else if cnccfdid = '109653' then ffqid = 74;
	else if cnccfdid = '109656' then ffqid = 66;
	else if cnccfdid = '109660' then ffqid = 74;
	else if cnccfdid = '109701' then ffqid = 121;
	else if cnccfdid = '109702' then ffqid = 121;
	else if cnccfdid = '109703' then ffqid = 120;
	else if cnccfdid = '109705' then ffqid = 88;
	else if cnccfdid = '109707' then ffqid = 121;
	else if cnccfdid = '109716' then ffqid = 66;
	else if cnccfdid = '109718' then ffqid = 121;
	else if cnccfdid = '109719' then ffqid = 121;
	else if cnccfdid = '109723' then ffqid = 121;
	else if cnccfdid = '109724' then ffqid = 121;
	else if cnccfdid = '109725' then ffqid = 121;
	else if cnccfdid = '109726' then ffqid = 121;
	else if cnccfdid = '109727' then ffqid = 121;
	else if cnccfdid = '109730' then ffqid = 121;
	else if cnccfdid = '109731' then ffqid = 121;
	else if cnccfdid = '109733' then ffqid = 121;
	else if cnccfdid = '109734' then ffqid = 74;
	else if cnccfdid = '109735' then ffqid = 66;
	else if cnccfdid = '109736' then ffqid = 66;
	else if cnccfdid = '109741' then ffqid = 74;
	else if cnccfdid = '109759' then ffqid = 121;
	else if cnccfdid = '109760' then ffqid = 88;
	else if cnccfdid = '109767' then ffqid = 88;
	else if cnccfdid = '109769' then ffqid = 88;
	else if cnccfdid = '109771' then ffqid = 88;
	else if cnccfdid = '109780' then ffqid = 88;
	else if cnccfdid = '109781' then ffqid = 88;
	else if cnccfdid = '109783' then ffqid = 88;
	else if cnccfdid = '109786' then ffqid = 88;
	else if cnccfdid = '109810' then ffqid = 88;
	else if cnccfdid = '109812' then ffqid = 88;
	else if cnccfdid = '109813' then ffqid = 88;
	else if cnccfdid = '109815' then ffqid = 88;
	else if cnccfdid = '109818' then ffqid = 88;
	else if cnccfdid = '109819' then ffqid = 88;
	else if cnccfdid = '109822' then ffqid = 88;
	else if cnccfdid = '109825' then ffqid = 88;
	else if cnccfdid = '109826' then ffqid = 88;
	else if cnccfdid = '109827' then ffqid = 88;
	else if cnccfdid = '109830' then ffqid = 88;
	else if cnccfdid = '109831' then ffqid = 88;
	else if cnccfdid = '109846' then ffqid = 88;
	else if cnccfdid = '109847' then ffqid = 88;
	else if cnccfdid = '109849' then ffqid = 88;
	else if cnccfdid = '109850' then ffqid = 88;
	else if cnccfdid = '109852' then ffqid = 88;
	else if cnccfdid = '109853' then ffqid = 88;
	else if cnccfdid = '109854' then ffqid = 88;
	else if cnccfdid = '109856' then ffqid = 88;
	else if cnccfdid = '109857' then ffqid = 88;
	else if cnccfdid = '109858' then ffqid = 88;
	else if cnccfdid = '109860' then ffqid = 88;
	else if cnccfdid = '109861' then ffqid = 88;
	else if cnccfdid = '109865' then ffqid = 88;
	else if cnccfdid = '109871' then ffqid = 88;
	else if cnccfdid = '109877' then ffqid = 88;
	else if cnccfdid = '109878' then ffqid = 88;
	else if cnccfdid = '109879' then ffqid = 88;
	else if cnccfdid = '109880' then ffqid = 88;
	else if cnccfdid = '109883' then ffqid = 88;
	else if cnccfdid = '109885' then ffqid = 88;
	else if cnccfdid = '109890' then ffqid = 88;
	else if cnccfdid = '109891' then ffqid = 88;
	else if cnccfdid = '109893' then ffqid = 88;
	else if cnccfdid = '109894' then ffqid = 88;
	else if cnccfdid = '109895' then ffqid = 88;
	else if cnccfdid = '109896' then ffqid = 88;
	else if cnccfdid = '109898' then ffqid = 88;
	else if cnccfdid = '109899' then ffqid = 88;
	else if cnccfdid = '109900' then ffqid = 88;
	else if cnccfdid = '109901' then ffqid = 88;
	else if cnccfdid = '109902' then ffqid = 88;
	else if cnccfdid = '109903' then ffqid = 88;
	else if cnccfdid = '109904' then ffqid = 88;
	else if cnccfdid = '109911' then ffqid = 88;
	else if cnccfdid = '109914' then ffqid = 88;
	else if cnccfdid = '109916' then ffqid = 88;
	else if cnccfdid = '109917' then ffqid = 88;
	else if cnccfdid = '109921' then ffqid = 88;
	else if cnccfdid = '109922' then ffqid = 88;
	else if cnccfdid = '109925' then ffqid = 88;
	else if cnccfdid = '109926' then ffqid = 88;
	else if cnccfdid = '109927' then ffqid = 88;
	else if cnccfdid = '109933' then ffqid = 88;
	else if cnccfdid = '109935' then ffqid = 88;
	else if cnccfdid = '109938' then ffqid = 66;
	else if cnccfdid = '109964' then ffqid = 88;
	else if cnccfdid = '109968' then ffqid = 88;
	else if cnccfdid = '109979' then ffqid = 88;
	else if cnccfdid = '109981' then ffqid = 88;
	else if cnccfdid = '109986' then ffqid = 88;
	else if cnccfdid = '109988' then ffqid = 88;
	else if cnccfdid = '109989' then ffqid = 88;
	else if cnccfdid = '109991' then ffqid = 88;
	else if cnccfdid = '109993' then ffqid = 88;
	else if cnccfdid = '109994' then ffqid = 88;
	else if cnccfdid = '110003' then ffqid = 73;
	else if cnccfdid = '110009' then ffqid = 66;
	else if cnccfdid = '110010' then ffqid = 68;
	else if cnccfdid = '110013' then ffqid = 160;
	else if cnccfdid = '110014' then ffqid = 153;
	else if cnccfdid = '110015' then ffqid = 153;
	else if cnccfdid = '110025' then ffqid = 49;
	else if cnccfdid = '110039' then ffqid = 121;
	else if cnccfdid = '110042' then ffqid = 94;
	else if cnccfdid = '110043' then ffqid = 94;
	else if cnccfdid = '110044' then ffqid = 94;
	else if cnccfdid = '110050' then ffqid = 99;
	else if cnccfdid = '110051' then ffqid = 88;
	else if cnccfdid = '110056' then ffqid = 65;
	else if cnccfdid = '110058' then ffqid = 65;
	else if cnccfdid = '110059' then ffqid = 66;
	else if cnccfdid = '110060' then ffqid = 151;
	else if cnccfdid = '110066' then ffqid = 146;
	else if cnccfdid = '110072' then ffqid = 158;
	else if cnccfdid = '110075' then ffqid = 88;
	else if cnccfdid = '110078' then ffqid = 88;
	else if cnccfdid = '110080' then ffqid = 88;
	else if cnccfdid = '110084' then ffqid = 100;
	else if cnccfdid = '110093' then ffqid = 101;
	else if cnccfdid = '110100' then ffqid = 101;
	else if cnccfdid = '110105' then ffqid = 101;
	else if cnccfdid = '110106' then ffqid = 101;
	else if cnccfdid = '110115' then ffqid = 101;
	else if cnccfdid = '110119' then ffqid = 101;
	else if cnccfdid = '110123' then ffqid = 101;
	else if cnccfdid = '110132' then ffqid = 100;
	else if cnccfdid = '110133' then ffqid = 100;
	else if cnccfdid = '110137' then ffqid = 102;
	else if cnccfdid = '110138' then ffqid = 100;
	else if cnccfdid = '110139' then ffqid = 100;
	else if cnccfdid = '110140' then ffqid = 100;
	else if cnccfdid = '110141' then ffqid = 102;
	else if cnccfdid = '110142' then ffqid = 100;
	else if cnccfdid = '110143' then ffqid = 103;
	else if cnccfdid = '110144' then ffqid = 102;
	else if cnccfdid = '110145' then ffqid = 103;
	else if cnccfdid = '110148' then ffqid = 103;
	else if cnccfdid = '110153' then ffqid = 102;
	else if cnccfdid = '110154' then ffqid = 100;
	else if cnccfdid = '110158' then ffqid = 101;
	else if cnccfdid = '110162' then ffqid = 101;
	else if cnccfdid = '110163' then ffqid = 102;
	else if cnccfdid = '110165' then ffqid = 100;
	else if cnccfdid = '110169' then ffqid = 100;
	else if cnccfdid = '110172' then ffqid = 100;
	else if cnccfdid = '110177' then ffqid = 100;
	else if cnccfdid = '110178' then ffqid = 103;
	else if cnccfdid = '110179' then ffqid = 103;
	else if cnccfdid = '110194' then ffqid = 74;
	else if cnccfdid = '110196' then ffqid = 74;
	else if cnccfdid = '110197' then ffqid = 74;
	else if cnccfdid = '110199' then ffqid = 74;
	else if cnccfdid = '110220' then ffqid = 74;
	else if cnccfdid = '110230' then ffqid = 67;
	else if cnccfdid = '110233' then ffqid = 80;
	else if cnccfdid = '110236' then ffqid = 74;
	else if cnccfdid = '110237' then ffqid = 74;
	else if cnccfdid = '110238' then ffqid = 74;
	else if cnccfdid = '110244' then ffqid = 13;
	else if cnccfdid = '110248' then ffqid = 153;
	else if cnccfdid = '110250' then ffqid = 13;
	else if cnccfdid = '110268' then ffqid = 33.1;
	else if cnccfdid = '110284' then ffqid = 61.3;
	else if cnccfdid = '110285' then ffqid = 59;
	else if cnccfdid = '110286' then ffqid = 59;
	else if cnccfdid = '110288' then ffqid = 59;
	else if cnccfdid = '110289' then ffqid = 59;
	else if cnccfdid = '110307' then ffqid = 16.1;
	else if cnccfdid = '110308' then ffqid = 109.1;
	else if cnccfdid = '110317' then ffqid = 52;
	else if cnccfdid = '110325' then ffqid = 42;
	else if cnccfdid = '110326' then ffqid = 42;
	else if cnccfdid = '110328' then ffqid = 78;
	else if cnccfdid = '110330' then ffqid = 78;
	else if cnccfdid = '110335' then ffqid = 81;
	else if cnccfdid = '110344' then ffqid = 78;
	else if cnccfdid = '110358' then ffqid = 78;
	else if cnccfdid = '110361' then ffqid = 78;
	else if cnccfdid = '110373' then ffqid = 66;
	else if cnccfdid = '110374' then ffqid = 66;
	else if cnccfdid = '110383' then ffqid = 29;
	else if cnccfdid = '110384' then ffqid = 10;
	else if cnccfdid = '110385' then ffqid = 31;
	else if cnccfdid = '110386' then ffqid = 33.1;
	else if cnccfdid = '110387' then ffqid = 33.1;
	else if cnccfdid = '110388' then ffqid = 33.1;
	else if cnccfdid = '110389' then ffqid = 30;
	else if cnccfdid = '110396' then ffqid = 33.1;
	else if cnccfdid = '110406' then ffqid = 33.1;
	else if cnccfdid = '110407' then ffqid = 33.1;
	else if cnccfdid = '110408' then ffqid = 33.1;
	else if cnccfdid = '110413' then ffqid = 73;
	else if cnccfdid = '110415' then ffqid = 73;
	else if cnccfdid = '110425' then ffqid = 99;
	else if cnccfdid = '110454' then ffqid = 162;
	else if cnccfdid = '110456' then ffqid = 162;
	else if cnccfdid = '110465' then ffqid = 127;
	else if cnccfdid = '110469' then ffqid = 80;
	else if cnccfdid = '110471' then ffqid = 16.1;
	else if cnccfdid = '110472' then ffqid = 16.2;
	else if cnccfdid = '110473' then ffqid = 16;
	else if cnccfdid = '110476' then ffqid = 6;
	else if cnccfdid = '110477' then ffqid = 151;
	else if cnccfdid = '110478' then ffqid = 67;
	else if cnccfdid = '110482' then ffqid = 29;
	else if cnccfdid = '110483' then ffqid = 85;
	else if cnccfdid = '110491' then ffqid = 109;
	else if cnccfdid = '110492' then ffqid = 109;
	else if cnccfdid = '110493' then ffqid = 109;
	else if cnccfdid = '110495' then ffqid = 109;
	else if cnccfdid = '110498' then ffqid = 115;
	else if cnccfdid = '110499' then ffqid = 115;
	else if cnccfdid = '110501' then ffqid = 115;
	else if cnccfdid = '110502' then ffqid = 115;
	else if cnccfdid = '110504' then ffqid = 61.3;
	else if cnccfdid = '110506' then ffqid = 61.3;
	else if cnccfdid = '110507' then ffqid = 160;
	else if cnccfdid = '110509' then ffqid = 68;
	else if cnccfdid = '110514' then ffqid = 16;
	else if cnccfdid = '110516' then ffqid = 16;
	else if cnccfdid = '110517' then ffqid = 16;
	else if cnccfdid = '110529' then ffqid = 74;
	else if cnccfdid = '110530' then ffqid = 74;
	else if cnccfdid = '110535' then ffqid = 66;
	else if cnccfdid = '110539' then ffqid = 8;
	else if cnccfdid = '110548' then ffqid = 104;
	else if cnccfdid = '110549' then ffqid = 66;
	else if cnccfdid = '110550' then ffqid = 74;
	else if cnccfdid = '110552' then ffqid = 66;
	else if cnccfdid = '110554' then ffqid = 74;
	else if cnccfdid = '110558' then ffqid = 121;
	else if cnccfdid = '110559' then ffqid = 98;
	else if cnccfdid = '110561' then ffqid = 88;
	else if cnccfdid = '110562' then ffqid = 88;
	else if cnccfdid = '110563' then ffqid = 20;
	else if cnccfdid = '110564' then ffqid = 40;
	else if cnccfdid = '110565' then ffqid = 98;
	else if cnccfdid = '110567' then ffqid = 98;
	else if cnccfdid = '110569' then ffqid = 74;
	else if cnccfdid = '110571' then ffqid = 68;
	else if cnccfdid = '110590' then ffqid = 134;
	else if cnccfdid = '110591' then ffqid = 134;
	else if cnccfdid = '110592' then ffqid = 134;
	else if cnccfdid = '110595' then ffqid = 134;
	else if cnccfdid = '110596' then ffqid = 134;
	else if cnccfdid = '110598' then ffqid = 134;
	else if cnccfdid = '110599' then ffqid = 133;
	else if cnccfdid = '110601' then ffqid = 134;
	else if cnccfdid = '110602' then ffqid = 134;
	else if cnccfdid = '110603' then ffqid = 134;
	else if cnccfdid = '110608' then ffqid = 134;
	else if cnccfdid = '110609' then ffqid = 135;
	else if cnccfdid = '110612' then ffqid = 134;
	else if cnccfdid = '110613' then ffqid = 134;
	else if cnccfdid = '110614' then ffqid = 134;
	else if cnccfdid = '110616' then ffqid = 134;
	else if cnccfdid = '110617' then ffqid = 134;
	else if cnccfdid = '110618' then ffqid = 134;
	else if cnccfdid = '110619' then ffqid = 134;
	else if cnccfdid = '110620' then ffqid = 134;
	else if cnccfdid = '110621' then ffqid = 134;
	else if cnccfdid = '110622' then ffqid = 134;
	else if cnccfdid = '110626' then ffqid = 134;
	else if cnccfdid = '110631' then ffqid = 135;
	else if cnccfdid = '110667' then ffqid = 82;
	else if cnccfdid = '110671' then ffqid = 82;
	else if cnccfdid = '110672' then ffqid = 82;
	else if cnccfdid = '110673' then ffqid = 82;
	else if cnccfdid = '110674' then ffqid = 82;
	else if cnccfdid = '110675' then ffqid = 82;
	else if cnccfdid = '110685' then ffqid = 98;
	else if cnccfdid = '110688' then ffqid = 98;
	else if cnccfdid = '110694' then ffqid = 133;
	else if cnccfdid = '110695' then ffqid = 133;
	else if cnccfdid = '110697' then ffqid = 133;
	else if cnccfdid = '110698' then ffqid = 133;
	else if cnccfdid = '110699' then ffqid = 133;
	else if cnccfdid = '110701' then ffqid = 133;
	else if cnccfdid = '110702' then ffqid = 133;
	else if cnccfdid = '110705' then ffqid = 135;
	else if cnccfdid = '110706' then ffqid = 135;
	else if cnccfdid = '110707' then ffqid = 133;
	else if cnccfdid = '110708' then ffqid = 133;
	else if cnccfdid = '110709' then ffqid = 133;
	else if cnccfdid = '110710' then ffqid = 133;
	else if cnccfdid = '110712' then ffqid = 133;
	else if cnccfdid = '110713' then ffqid = 133;
	else if cnccfdid = '110714' then ffqid = 133;
	else if cnccfdid = '110715' then ffqid = 133;
	else if cnccfdid = '110716' then ffqid = 133;
	else if cnccfdid = '110717' then ffqid = 133;
	else if cnccfdid = '110718' then ffqid = 133;
	else if cnccfdid = '110727' then ffqid = 133;
	else if cnccfdid = '110728' then ffqid = 133;
	else if cnccfdid = '110729' then ffqid = 133;
	else if cnccfdid = '110730' then ffqid = 133;
	else if cnccfdid = '110732' then ffqid = 133;
	else if cnccfdid = '110734' then ffqid = 133;
	else if cnccfdid = '110736' then ffqid = 133;
	else if cnccfdid = '110737' then ffqid = 133;
	else if cnccfdid = '110739' then ffqid = 133;
	else if cnccfdid = '110741' then ffqid = 133;
	else if cnccfdid = '110742' then ffqid = 135;
	else if cnccfdid = '110744' then ffqid = 133;
	else if cnccfdid = '110747' then ffqid = 135;
	else if cnccfdid = '110750' then ffqid = 135;
	else if cnccfdid = '110751' then ffqid = 135;
	else if cnccfdid = '110752' then ffqid = 135;
	else if cnccfdid = '110753' then ffqid = 135;
	else if cnccfdid = '110755' then ffqid = 135;
	else if cnccfdid = '110756' then ffqid = 135;
	else if cnccfdid = '110764' then ffqid = 135;
	else if cnccfdid = '110765' then ffqid = 135;
	else if cnccfdid = '110767' then ffqid = 133;
	else if cnccfdid = '110768' then ffqid = 134;
	else if cnccfdid = '110770' then ffqid = 133;
	else if cnccfdid = '110773' then ffqid = 133;
	else if cnccfdid = '110778' then ffqid = 135;
	else if cnccfdid = '110779' then ffqid = 135;
	else if cnccfdid = '110781' then ffqid = 98;
	else if cnccfdid = '110783' then ffqid = 98;
	else if cnccfdid = '110803' then ffqid = 98;
	else if cnccfdid = '110807' then ffqid = 98;
	else if cnccfdid = '110814' then ffqid = 98;
	else if cnccfdid = '110816' then ffqid = 98;
	else if cnccfdid = '110817' then ffqid = 98;
	else if cnccfdid = '110821' then ffqid = 98;
	else if cnccfdid = '110822' then ffqid = 98;
	else if cnccfdid = '110823' then ffqid = 98;
	else if cnccfdid = '110824' then ffqid = 98;
	else if cnccfdid = '110825' then ffqid = 98;
	else if cnccfdid = '110826' then ffqid = 98;
	else if cnccfdid = '110828' then ffqid = 98;
	else if cnccfdid = '110829' then ffqid = 98;
	else if cnccfdid = '110830' then ffqid = 98;
	else if cnccfdid = '110832' then ffqid = 98;
	else if cnccfdid = '110835' then ffqid = 98;
	else if cnccfdid = '110836' then ffqid = 98;
	else if cnccfdid = '110841' then ffqid = 98;
	else if cnccfdid = '110842' then ffqid = 98;
	else if cnccfdid = '110844' then ffqid = 98;
	else if cnccfdid = '110846' then ffqid = 98;
	else if cnccfdid = '110848' then ffqid = 98;
	else if cnccfdid = '110849' then ffqid = 98;
	else if cnccfdid = '110855' then ffqid = 98;
	else if cnccfdid = '110857' then ffqid = 98;
	else if cnccfdid = '110862' then ffqid = 98;
	else if cnccfdid = '110864' then ffqid = 98;
	else if cnccfdid = '110865' then ffqid = 98;
	else if cnccfdid = '110866' then ffqid = 98;
	else if cnccfdid = '110867' then ffqid = 98;
	else if cnccfdid = '110870' then ffqid = 98;
	else if cnccfdid = '110871' then ffqid = 98;
	else if cnccfdid = '110873' then ffqid = 98;
	else if cnccfdid = '110874' then ffqid = 98;
	else if cnccfdid = '110876' then ffqid = 98;
	else if cnccfdid = '110877' then ffqid = 98;
	else if cnccfdid = '110880' then ffqid = 98;
	else if cnccfdid = '110882' then ffqid = 98;
	else if cnccfdid = '110883' then ffqid = 98;
	else if cnccfdid = '110884' then ffqid = 98;
	else if cnccfdid = '110895' then ffqid = 98;
	else if cnccfdid = '110900' then ffqid = 98;
	else if cnccfdid = '110902' then ffqid = 98;
	else if cnccfdid = '110904' then ffqid = 98;
	else if cnccfdid = '110906' then ffqid = 98;
	else if cnccfdid = '110916' then ffqid = 98;
	else if cnccfdid = '110918' then ffqid = 98;
	else if cnccfdid = '110932' then ffqid = 88;
	else if cnccfdid = '110933' then ffqid = 88;
	else if cnccfdid = '110934' then ffqid = 163;
	else if cnccfdid = '110935' then ffqid = 88;
	else if cnccfdid = '110937' then ffqid = 163;
	else if cnccfdid = '110938' then ffqid = 163;
	else if cnccfdid = '110944' then ffqid = 88;
	else if cnccfdid = '110946' then ffqid = 163;
	else if cnccfdid = '110949' then ffqid = 109;
	else if cnccfdid = '110955' then ffqid = 98;
	else if cnccfdid = '110956' then ffqid = 98;
	else if cnccfdid = '110958' then ffqid = 98;
	else if cnccfdid = '110963' then ffqid = 98;
	else if cnccfdid = '110966' then ffqid = 98;
	else if cnccfdid = '110968' then ffqid = 98;
	else if cnccfdid = '110969' then ffqid = 98;
	else if cnccfdid = '110970' then ffqid = 98;
	else if cnccfdid = '110971' then ffqid = 98;
	else if cnccfdid = '110972' then ffqid = 98;
	else if cnccfdid = '110976' then ffqid = 98;
	else if cnccfdid = '110978' then ffqid = 98;
	else if cnccfdid = '110984' then ffqid = 98;
	else if cnccfdid = '110989' then ffqid = 98;
	else if cnccfdid = '110990' then ffqid = 98;
	else if cnccfdid = '110992' then ffqid = 98;
	else if cnccfdid = '111002' then ffqid = 163;
	else if cnccfdid = '111003' then ffqid = 163;
	else if cnccfdid = '111006' then ffqid = 91;
	else if cnccfdid = '111007' then ffqid = 124;
	else if cnccfdid = '111012' then ffqid = 89;
	else if cnccfdid = '111013' then ffqid = 74;
	else if cnccfdid = '111014' then ffqid = 94;
	else if cnccfdid = '111018' then ffqid = 6;
	else if cnccfdid = '111019' then ffqid = 6;
	else if cnccfdid = '111021' then ffqid = 66;
	else if cnccfdid = '111024' then ffqid = 66;
	else if cnccfdid = '111026' then ffqid = 94;
	else if cnccfdid = '111027' then ffqid = 66;
	else if cnccfdid = '111028' then ffqid = 66;
	else if cnccfdid = '111032' then ffqid = 99;
	else if cnccfdid = '111069' then ffqid = 95;
	else if cnccfdid = '111070' then ffqid = 95;
	else if cnccfdid = '111071' then ffqid = 95;
	else if cnccfdid = '111072' then ffqid = 93;
	else if cnccfdid = '111073' then ffqid = 39;
	else if cnccfdid = '111074' then ffqid = 39;
	else if cnccfdid = '111075' then ffqid = 49;
	else if cnccfdid = '111076' then ffqid = 74;
	else if cnccfdid = '111077' then ffqid = 68;
	else if cnccfdid = '111078' then ffqid = 74;
	else if cnccfdid = '111079' then ffqid = 76;
	else if cnccfdid = '111080' then ffqid = 37;
	else if cnccfdid = '111081' then ffqid = 37;
	else if cnccfdid = '111082' then ffqid = 37;
	else if cnccfdid = '111083' then ffqid = 37;
	else if cnccfdid = '111084' then ffqid = 16.1;
	else if cnccfdid = '111085' then ffqid = 5;
	else if cnccfdid = '111087' then ffqid = 57;
	else if cnccfdid = '111088' then ffqid = 98;
	else if cnccfdid = '111089' then ffqid = 160;
	else if cnccfdid = '111090' then ffqid = 94;
	else if cnccfdid = '111091' then ffqid = 94;
	else if cnccfdid = '111092' then ffqid = 94;
	else if cnccfdid = '111114' then ffqid = 63.1;
	else if cnccfdid = '111119' then ffqid = 5;
	else if cnccfdid = '111121' then ffqid = 5;
	else if cnccfdid = '111126' then ffqid = 6;
	else if cnccfdid = '111326' then ffqid = 144;
	else if cnccfdid = '111328' then ffqid = 144;
	else if cnccfdid = '111339' then ffqid = 23;
	else if cnccfdid = '111343' then ffqid = 66;
	else if cnccfdid = '111345' then ffqid = 111;
	else if cnccfdid = '111434' then ffqid = 94;
	else if cnccfdid = '111441' then ffqid = 66;
	else if cnccfdid = '111446' then ffqid = 74;
	else if cnccfdid = '111447' then ffqid = 66;
	else if cnccfdid = '111454' then ffqid = 70;
	else if cnccfdid = '111455' then ffqid = 66;
	else if cnccfdid = '111456' then ffqid = 66;
	else if cnccfdid = '111459' then ffqid = 66;
	else if cnccfdid = '111476' then ffqid = 117;
	else if cnccfdid = '111479' then ffqid = 151;
	else if cnccfdid = '111480' then ffqid = 151;
	else if cnccfdid = '111481' then ffqid = 151;
	else if cnccfdid = '111484' then ffqid = 151;
	else if cnccfdid = '111485' then ffqid = 151;
	else if cnccfdid = '111486' then ffqid = 151;
	else if cnccfdid = '111488' then ffqid = 153;
	else if cnccfdid = '111493' then ffqid = 162;
	else if cnccfdid = '111497' then ffqid = 31;
	else if cnccfdid = '111498' then ffqid = 139.1;
	else if cnccfdid = '111501' then ffqid = 39;
	else if cnccfdid = '111503' then ffqid = 160;
	else if cnccfdid = '111505' then ffqid = 160;
	else if cnccfdid = '111506' then ffqid = 160;
	else if cnccfdid = '111510' then ffqid = 131;
	else if cnccfdid = '111511' then ffqid = 131;
	else if cnccfdid = '111514' then ffqid = 48;
	else if cnccfdid = '111515' then ffqid = 48;
	else if cnccfdid = '111516' then ffqid = 48;
	else if cnccfdid = '111517' then ffqid = 48;
	else if cnccfdid = '111518' then ffqid = 48;
	else if cnccfdid = '111522' then ffqid = 48;
	else if cnccfdid = '111523' then ffqid = 48;
	else if cnccfdid = '111525' then ffqid = 48;
	else if cnccfdid = '111526' then ffqid = 48;
	else if cnccfdid = '111548' then ffqid = 80;
	else if cnccfdid = '111557' then ffqid = 136;
	else if cnccfdid = '111572' then ffqid = 88;
	else if cnccfdid = '111575' then ffqid = 136;
	else if cnccfdid = '111576' then ffqid = 136;
	else if cnccfdid = '111577' then ffqid = 136;
	else if cnccfdid = '111578' then ffqid = 136;
	else if cnccfdid = '111579' then ffqid = 136;
	else if cnccfdid = '111584' then ffqid = 136;
	else if cnccfdid = '111586' then ffqid = 136;
	else if cnccfdid = '111587' then ffqid = 136;
	else if cnccfdid = '111588' then ffqid = 136;
	else if cnccfdid = '111590' then ffqid = 136;
	else if cnccfdid = '111594' then ffqid = 136;
	else if cnccfdid = '111602' then ffqid = 136;
	else if cnccfdid = '111606' then ffqid = 136;
	else if cnccfdid = '111608' then ffqid = 136;
	else if cnccfdid = '111609' then ffqid = 136;
	else if cnccfdid = '111611' then ffqid = 136;
	else if cnccfdid = '111612' then ffqid = 136;
	else if cnccfdid = '111613' then ffqid = 136;
	else if cnccfdid = '111615' then ffqid = 136;
	else if cnccfdid = '111616' then ffqid = 136;
	else if cnccfdid = '111617' then ffqid = 136;
	else if cnccfdid = '111618' then ffqid = 136;
	else if cnccfdid = '111619' then ffqid = 136;
	else if cnccfdid = '111621' then ffqid = 136;
	else if cnccfdid = '111622' then ffqid = 136;
	else if cnccfdid = '111624' then ffqid = 136;
	else if cnccfdid = '111627' then ffqid = 136;
	else if cnccfdid = '111628' then ffqid = 136;
	else if cnccfdid = '111629' then ffqid = 136;
	else if cnccfdid = '111631' then ffqid = 136;
	else if cnccfdid = '111632' then ffqid = 136;
	else if cnccfdid = '111635' then ffqid = 136;
	else if cnccfdid = '111636' then ffqid = 136;
	else if cnccfdid = '111640' then ffqid = 160;
	else if cnccfdid = '111644' then ffqid = 12;
	else if cnccfdid = '111645' then ffqid = 145;
	else if cnccfdid = '111651' then ffqid = 23;
	else if cnccfdid = '111659' then ffqid = 79;
	else if cnccfdid = '111660' then ffqid = 78;
	else if cnccfdid = '111663' then ffqid = 99;
	else if cnccfdid = '111667' then ffqid = 66;
	else if cnccfdid = '111669' then ffqid = 74;
	else if cnccfdid = '111671' then ffqid = 66;
	else if cnccfdid = '111672' then ffqid = 66;
	else if cnccfdid = '111675' then ffqid = 66;
	else if cnccfdid = '111676' then ffqid = 79;
	else if cnccfdid = '111683' then ffqid = 74;
	else if cnccfdid = '111685' then ffqid = 74;
	else if cnccfdid = '111688' then ffqid = 74;
	else if cnccfdid = '111689' then ffqid = 66;
	else if cnccfdid = '111696' then ffqid = 12;
	else if cnccfdid = '111700' then ffqid = 12;
	else if cnccfdid = '111703' then ffqid = 12;
	else if cnccfdid = '111705' then ffqid = 12;
	else if cnccfdid = '111706' then ffqid = 12;
	else if cnccfdid = '111708' then ffqid = 12;
	else if cnccfdid = '111712' then ffqid = 12;
	else if cnccfdid = '111713' then ffqid = 12;
	else if cnccfdid = '111717' then ffqid = 12;
	else if cnccfdid = '111720' then ffqid = 12;
	else if cnccfdid = '111724' then ffqid = 12;
	else if cnccfdid = '111725' then ffqid = 12;
	else if cnccfdid = '111726' then ffqid = 12;
	else if cnccfdid = '111727' then ffqid = 12;
	else if cnccfdid = '111728' then ffqid = 12;
	else if cnccfdid = '111729' then ffqid = 12;
	else if cnccfdid = '111730' then ffqid = 12;
	else if cnccfdid = '111732' then ffqid = 12;
	else if cnccfdid = '111738' then ffqid = 12;
	else if cnccfdid = '111743' then ffqid = 12;
	else if cnccfdid = '111744' then ffqid = 12;
	else if cnccfdid = '111747' then ffqid = 13;
	else if cnccfdid = '111748' then ffqid = 13;
	else if cnccfdid = '111760' then ffqid = 74;
	else if cnccfdid = '111768' then ffqid = 12;
	else if cnccfdid = '111769' then ffqid = 12;
	else if cnccfdid = '111770' then ffqid = 13;
	else if cnccfdid = '111771' then ffqid = 13;
	else if cnccfdid = '111773' then ffqid = 12;
	else if cnccfdid = '111774' then ffqid = 12;
	else if cnccfdid = '111775' then ffqid = 12;
	else if cnccfdid = '111776' then ffqid = 12;
	else if cnccfdid = '111777' then ffqid = 12;
	else if cnccfdid = '111778' then ffqid = 12;
	else if cnccfdid = '111779' then ffqid = 12;
	else if cnccfdid = '111780' then ffqid = 12;
	else if cnccfdid = '111781' then ffqid = 12;
	else if cnccfdid = '111782' then ffqid = 12;
	else if cnccfdid = '111783' then ffqid = 13;
	else if cnccfdid = '111784' then ffqid = 12;
	else if cnccfdid = '111786' then ffqid = 12;
	else if cnccfdid = '111787' then ffqid = 12;
	else if cnccfdid = '111788' then ffqid = 12;
	else if cnccfdid = '111793' then ffqid = 121;
	else if cnccfdid = '111799' then ffqid = 66;
	else if cnccfdid = '111822' then ffqid = 121;
	else if cnccfdid = '111824' then ffqid = 121;
	else if cnccfdid = '111842' then ffqid = 121;
	else if cnccfdid = '111856' then ffqid = 99;
	else if cnccfdid = '111858' then ffqid = 66;
	else if cnccfdid = '111877' then ffqid = 153;
	else if cnccfdid = '111884' then ffqid = 66;
	else if cnccfdid = '111885' then ffqid = 66;
	else if cnccfdid = '111886' then ffqid = 74;
	else if cnccfdid = '111887' then ffqid = 67;
	else if cnccfdid = '111888' then ffqid = 90;
	else if cnccfdid = '111891' then ffqid = 9;
	else if cnccfdid = '111902' then ffqid = 10;
	else if cnccfdid = '111904' then ffqid = 10;
	else if cnccfdid = '111905' then ffqid = 10;
	else if cnccfdid = '111906' then ffqid = 9;
	else if cnccfdid = '111907' then ffqid = 9;
	else if cnccfdid = '111908' then ffqid = 10;
	else if cnccfdid = '111910' then ffqid = 10;
	else if cnccfdid = '111911' then ffqid = 10;
	else if cnccfdid = '111912' then ffqid = 10;
	else if cnccfdid = '111915' then ffqid = 10;
	else if cnccfdid = '111917' then ffqid = 9;
	else if cnccfdid = '111926' then ffqid = 10;
	else if cnccfdid = '111936' then ffqid = 10;
	else if cnccfdid = '111937' then ffqid = 10;
	else if cnccfdid = '111942' then ffqid = 9;
	else if cnccfdid = '111943' then ffqid = 9;
	else if cnccfdid = '111946' then ffqid = 9;
	else if cnccfdid = '111947' then ffqid = 10;
	else if cnccfdid = '111948' then ffqid = 10;
	else if cnccfdid = '111949' then ffqid = 10;
	else if cnccfdid = '111950' then ffqid = 10;
	else if cnccfdid = '111951' then ffqid = 10;
	else if cnccfdid = '111952' then ffqid = 10;
	else if cnccfdid = '111959' then ffqid = 12;
	else if cnccfdid = '111963' then ffqid = 121;
	else if cnccfdid = '111966' then ffqid = 124;
	else if cnccfdid = '111968' then ffqid = 124;
	else if cnccfdid = '111972' then ffqid = 8;
	else if cnccfdid = '111976' then ffqid = 125;
	else if cnccfdid = '111994' then ffqid = 124;
	else if cnccfdid = '111996' then ffqid = 124;
	else if cnccfdid = '112015' then ffqid = 124;
	else if cnccfdid = '112027' then ffqid = 124;
	else if cnccfdid = '112029' then ffqid = 124;
	else if cnccfdid = '112041' then ffqid = 131;
	else if cnccfdid = '112050' then ffqid = 124;
	else if cnccfdid = '112053' then ffqid = 131;
	else if cnccfdid = '112055' then ffqid = 131;
	else if cnccfdid = '112095' then ffqid = 129;
	else if cnccfdid = '112124' then ffqid = 160;
	else if cnccfdid = '112126' then ffqid = 129;
	else if cnccfdid = '112131' then ffqid = 128;
	else if cnccfdid = '112133' then ffqid = 129;
	else if cnccfdid = '112135' then ffqid = 129;
	else if cnccfdid = '112136' then ffqid = 129;
	else if cnccfdid = '112139' then ffqid = 128;
	else if cnccfdid = '112144' then ffqid = 128;
	else if cnccfdid = '112145' then ffqid = 128;
	else if cnccfdid = '112146' then ffqid = 128;
	else if cnccfdid = '112147' then ffqid = 128;
	else if cnccfdid = '112151' then ffqid = 128;
	else if cnccfdid = '112153' then ffqid = 129;
	else if cnccfdid = '112154' then ffqid = 128;
	else if cnccfdid = '112156' then ffqid = 129;
	else if cnccfdid = '112157' then ffqid = 129;
	else if cnccfdid = '112160' then ffqid = 129;
	else if cnccfdid = '112161' then ffqid = 129;
	else if cnccfdid = '112168' then ffqid = 129;
	else if cnccfdid = '112171' then ffqid = 129;
	else if cnccfdid = '112172' then ffqid = 129;
	else if cnccfdid = '112174' then ffqid = 129;
	else if cnccfdid = '112175' then ffqid = 129;
	else if cnccfdid = '112176' then ffqid = 129;
	else if cnccfdid = '112181' then ffqid = 129;
	else if cnccfdid = '112183' then ffqid = 129;
	else if cnccfdid = '112185' then ffqid = 129;
	else if cnccfdid = '112186' then ffqid = 129;
	else if cnccfdid = '112187' then ffqid = 129;
	else if cnccfdid = '112188' then ffqid = 129;
	else if cnccfdid = '112189' then ffqid = 129;
	else if cnccfdid = '112190' then ffqid = 128;
	else if cnccfdid = '112192' then ffqid = 128;
	else if cnccfdid = '112196' then ffqid = 160;
	else if cnccfdid = '112197' then ffqid = 160;
	else if cnccfdid = '112199' then ffqid = 119;
	else if cnccfdid = '112200' then ffqid = 119;
	else if cnccfdid = '112201' then ffqid = 126;
	else if cnccfdid = '112208' then ffqid = 160;
	else if cnccfdid = '112209' then ffqid = 160;
	else if cnccfdid = '112215' then ffqid = 16;
	else if cnccfdid = '112226' then ffqid = 74;
	else if cnccfdid = '112231' then ffqid = 16;
	else if cnccfdid = '112271' then ffqid = 99;
	else if cnccfdid = '112273' then ffqid = 99;
	else if cnccfdid = '112293' then ffqid = 61.3;
	else if cnccfdid = '112294' then ffqid = 61.3;
	else if cnccfdid = '112295' then ffqid = 68;
	else if cnccfdid = '112297' then ffqid = 66;
	else if cnccfdid = '112301' then ffqid = 66;
	else if cnccfdid = '112317' then ffqid = 153;
	else if cnccfdid = '112358' then ffqid = 151;
	else if cnccfdid = '112359' then ffqid = 151;
	else if cnccfdid = '112360' then ffqid = 151;
	else if cnccfdid = '112361' then ffqid = 153;
	else if cnccfdid = '112362' then ffqid = 153;
	else if cnccfdid = '112363' then ffqid = 153;
	else if cnccfdid = '112365' then ffqid = 153;
	else if cnccfdid = '112367' then ffqid = 153;
	else if cnccfdid = '112368' then ffqid = 150;
	else if cnccfdid = '112369' then ffqid = 150;
	else if cnccfdid = '112370' then ffqid = 153;
	else if cnccfdid = '112371' then ffqid = 151;
	else if cnccfdid = '112372' then ffqid = 151;
	else if cnccfdid = '112373' then ffqid = 151;
	else if cnccfdid = '112374' then ffqid = 151;
	else if cnccfdid = '112375' then ffqid = 151;
	else if cnccfdid = '112376' then ffqid = 153;
	else if cnccfdid = '112377' then ffqid = 153;
	else if cnccfdid = '112379' then ffqid = 153;
	else if cnccfdid = '112386' then ffqid = 153;
	else if cnccfdid = '112387' then ffqid = 153;
	else if cnccfdid = '112389' then ffqid = 153;
	else if cnccfdid = '112391' then ffqid = 153;
	else if cnccfdid = '112393' then ffqid = 152.1;
	else if cnccfdid = '112394' then ffqid = 153;
	else if cnccfdid = '112396' then ffqid = 153;
	else if cnccfdid = '112400' then ffqid = 153;
	else if cnccfdid = '112401' then ffqid = 153;
	else if cnccfdid = '112405' then ffqid = 153;
	else if cnccfdid = '112409' then ffqid = 152;
	else if cnccfdid = '112410' then ffqid = 153;
	else if cnccfdid = '112413' then ffqid = 151;
	else if cnccfdid = '112419' then ffqid = 153;
	else if cnccfdid = '112421' then ffqid = 153;
	else if cnccfdid = '112424' then ffqid = 153;
	else if cnccfdid = '112425' then ffqid = 153;
	else if cnccfdid = '112428' then ffqid = 153;
	else if cnccfdid = '112429' then ffqid = 153;
	else if cnccfdid = '112432' then ffqid = 151;
	else if cnccfdid = '112433' then ffqid = 151;
	else if cnccfdid = '112441' then ffqid = 153;
	else if cnccfdid = '112444' then ffqid = 153;
	else if cnccfdid = '112447' then ffqid = 153;
	else if cnccfdid = '112449' then ffqid = 153;
	else if cnccfdid = '112451' then ffqid = 153;
	else if cnccfdid = '112452' then ffqid = 152.1;
	else if cnccfdid = '112453' then ffqid = 151;
	else if cnccfdid = '112454' then ffqid = 151;
	else if cnccfdid = '112455' then ffqid = 151;
	else if cnccfdid = '112456' then ffqid = 151;
	else if cnccfdid = '112461' then ffqid = 151;
	else if cnccfdid = '112462' then ffqid = 151;
	else if cnccfdid = '112464' then ffqid = 153;
	else if cnccfdid = '112465' then ffqid = 153;
	else if cnccfdid = '112481' then ffqid = 153;
	else if cnccfdid = '112484' then ffqid = 153;
	else if cnccfdid = '112486' then ffqid = 153;
	else if cnccfdid = '112488' then ffqid = 153;
	else if cnccfdid = '112489' then ffqid = 153;
	else if cnccfdid = '112498' then ffqid = 152.1;
	else if cnccfdid = '112499' then ffqid = 151;
	else if cnccfdid = '112500' then ffqid = 151;
	else if cnccfdid = '112501' then ffqid = 151;
	else if cnccfdid = '112502' then ffqid = 152.1;
	else if cnccfdid = '112515' then ffqid = 153;
	else if cnccfdid = '112518' then ffqid = 153;
	else if cnccfdid = '112522' then ffqid = 153;
	else if cnccfdid = '112536' then ffqid = 40;
	else if cnccfdid = '112538' then ffqid = 74;
	else if cnccfdid = '112539' then ffqid = 40;
	else if cnccfdid = '112542' then ffqid = 40;
	else if cnccfdid = '112545' then ffqid = 68;
	else if cnccfdid = '112546' then ffqid = 40;
	else if cnccfdid = '112547' then ffqid = 153;
	else if cnccfdid = '112548' then ffqid = 147;
	else if cnccfdid = '112549' then ffqid = 147;
	else if cnccfdid = '112551' then ffqid = 147;
	else if cnccfdid = '112553' then ffqid = 147;
	else if cnccfdid = '112554' then ffqid = 148;
	else if cnccfdid = '112561' then ffqid = 160;
	else if cnccfdid = '112564' then ffqid = 104;
	else if cnccfdid = '112573' then ffqid = 66;
	else if cnccfdid = '112595' then ffqid = 66;
	else if cnccfdid = '112596' then ffqid = 74;
	else if cnccfdid = '112597' then ffqid = 66;
	else if cnccfdid = '112598' then ffqid = 66;
	else if cnccfdid = '112599' then ffqid = 66;
	else if cnccfdid = '112603' then ffqid = 66;
	else if cnccfdid = '112604' then ffqid = 74;
	else if cnccfdid = '112606' then ffqid = 94;
	else if cnccfdid = '112607' then ffqid = 68;
	else if cnccfdid = '112610' then ffqid = 68;
	else if cnccfdid = '112612' then ffqid = 94;
	else if cnccfdid = '112614' then ffqid = 42;
	else if cnccfdid = '112615' then ffqid = 68;
	else if cnccfdid = '112640' then ffqid = 8;
	else if cnccfdid = '112641' then ffqid = 8;
	else if cnccfdid = '112642' then ffqid = 8;
	else if cnccfdid = '112643' then ffqid = 8;
	else if cnccfdid = '112653' then ffqid = 67;
	else if cnccfdid = '112654' then ffqid = 67;
	else if cnccfdid = '112655' then ffqid = 67;
	else if cnccfdid = '112656' then ffqid = 67;
	else if cnccfdid = '112680' then ffqid = 67;
	else if cnccfdid = '112682' then ffqid = 160;
	else if cnccfdid = '112683' then ffqid = 160;
	else if cnccfdid = '112690' then ffqid = 96;
	else if cnccfdid = '112691' then ffqid = 96;
	else if cnccfdid = '112695' then ffqid = 131;
	else if cnccfdid = '112698' then ffqid = 73;
	else if cnccfdid = '112699' then ffqid = 73;
	else if cnccfdid = '112701' then ffqid = 73;
	else if cnccfdid = '112706' then ffqid = 66;
	else if cnccfdid = '112719' then ffqid = 66;
	else if cnccfdid = '112723' then ffqid = 16;
	else if cnccfdid = '112733' then ffqid = 70;
	else if cnccfdid = '112735' then ffqid = 85;
	else if cnccfdid = '112738' then ffqid = 103;
	else if cnccfdid = '112739' then ffqid = 100;
	else if cnccfdid = '112744' then ffqid = 104;
	else if cnccfdid = '112745' then ffqid = 101;
	else if cnccfdid = '112756' then ffqid = 104;
	else if cnccfdid = '112758' then ffqid = 8;
	else if cnccfdid = '112760' then ffqid = 8;
	else if cnccfdid = '112774' then ffqid = 67;
	else if cnccfdid = '112775' then ffqid = 67;
	else if cnccfdid = '112782' then ffqid = 66;
	else if cnccfdid = '112785' then ffqid = 97;
	else if cnccfdid = '112786' then ffqid = 66;
	else if cnccfdid = '112788' then ffqid = 66;
	else if cnccfdid = '112789' then ffqid = 66;
	else if cnccfdid = '112791' then ffqid = 66;
	else if cnccfdid = '112800' then ffqid = 44;
	else if cnccfdid = '112802' then ffqid = 96;
	else if cnccfdid = '112807' then ffqid = 8;
	else if cnccfdid = '112808' then ffqid = 104;
	else if cnccfdid = '112809' then ffqid = 103;
	else if cnccfdid = '112810' then ffqid = 100;
	else if cnccfdid = '112811' then ffqid = 103;
	else if cnccfdid = '112813' then ffqid = 160;
	else if cnccfdid = '112816' then ffqid = 160;
	else if cnccfdid = '112818' then ffqid = 133;
	else if cnccfdid = '112819' then ffqid = 160;
	else if cnccfdid = '112823' then ffqid = 151;
	else if cnccfdid = '112825' then ffqid = 153;
	else if cnccfdid = '112827' then ffqid = 150;
	else if cnccfdid = '112828' then ffqid = 151;
	else if cnccfdid = '112831' then ffqid = 98;
	else if cnccfdid = '112835' then ffqid = 8;
	else if cnccfdid = '112837' then ffqid = 104;
	else if cnccfdid = '112843' then ffqid = 33.1;
	else if cnccfdid = '112844' then ffqid = 74;
	else if cnccfdid = '112857' then ffqid = 142;
	else if cnccfdid = '112863' then ffqid = 160;
	else if cnccfdid = '112864' then ffqid = 160;
	else if cnccfdid = '112868' then ffqid = 2;
	else if cnccfdid = '112869' then ffqid = 88;
	else if cnccfdid = '112878' then ffqid = 82;
	else if cnccfdid = '112886' then ffqid = 82;
	else if cnccfdid = '112891' then ffqid = 82;
	else if cnccfdid = '112893' then ffqid = 160;
	else if cnccfdid = '112898' then ffqid = 74;
	else if cnccfdid = '112899' then ffqid = 82;
	else if cnccfdid = '112900' then ffqid = 82;
	else if cnccfdid = '112901' then ffqid = 82;
	else if cnccfdid = '112902' then ffqid = 82;
	else if cnccfdid = '112905' then ffqid = 82;
	else if cnccfdid = '112906' then ffqid = 82;
	else if cnccfdid = '112907' then ffqid = 82;
	else if cnccfdid = '112913' then ffqid = 82;
	else if cnccfdid = '112915' then ffqid = 82;
	else if cnccfdid = '112918' then ffqid = 82;
	else if cnccfdid = '112919' then ffqid = 82;
	else if cnccfdid = '112920' then ffqid = 82;
	else if cnccfdid = '112921' then ffqid = 82;
	else if cnccfdid = '112922' then ffqid = 82;
	else if cnccfdid = '112923' then ffqid = 82;
	else if cnccfdid = '112925' then ffqid = 82;
	else if cnccfdid = '112927' then ffqid = 95;
	else if cnccfdid = '112931' then ffqid = 121;
	else if cnccfdid = '112933' then ffqid = 160;
	else if cnccfdid = '112934' then ffqid = 160;
	else if cnccfdid = '112935' then ffqid = 160;
	else if cnccfdid = '112944' then ffqid = 104;
	else if cnccfdid = '112946' then ffqid = 104;
	else if cnccfdid = '112947' then ffqid = 104;
	else if cnccfdid = '112953' then ffqid = 104;
	else if cnccfdid = '112954' then ffqid = 104;
	else if cnccfdid = '112958' then ffqid = 82;
	else if cnccfdid = '112968' then ffqid = 74;
	else if cnccfdid = '112972' then ffqid = 16;
	else if cnccfdid = '112973' then ffqid = 142;
	else if cnccfdid = '112986' then ffqid = 82;
	else if cnccfdid = '112987' then ffqid = 82;
	else if cnccfdid = '112988' then ffqid = 83;
	else if cnccfdid = '112989' then ffqid = 83;
	else if cnccfdid = '112990' then ffqid = 82;
	else if cnccfdid = '112991' then ffqid = 82;
	else if cnccfdid = '112993' then ffqid = 82;
	else if cnccfdid = '112994' then ffqid = 121;
	else if cnccfdid = '112995' then ffqid = 82;
	else if cnccfdid = '112996' then ffqid = 82;
	else if cnccfdid = '113002' then ffqid = 82;
	else if cnccfdid = '113003' then ffqid = 82;
	else if cnccfdid = '113004' then ffqid = 82;
	else if cnccfdid = '113010' then ffqid = 82;
	else if cnccfdid = '113011' then ffqid = 82;
	else if cnccfdid = '113014' then ffqid = 82;
	else if cnccfdid = '113015' then ffqid = 82;
	else if cnccfdid = '113016' then ffqid = 82;
	else if cnccfdid = '113020' then ffqid = 82;
	else if cnccfdid = '113021' then ffqid = 82;
	else if cnccfdid = '113022' then ffqid = 82;
	else if cnccfdid = '113023' then ffqid = 82;
	else if cnccfdid = '113025' then ffqid = 82;
	else if cnccfdid = '113032' then ffqid = 52;
	else if cnccfdid = '113033' then ffqid = 52;
	else if cnccfdid = '113034' then ffqid = 52;
	else if cnccfdid = '113035' then ffqid = 49;
	else if cnccfdid = '113037' then ffqid = 49;
	else if cnccfdid = '113042' then ffqid = 49;
	else if cnccfdid = '113044' then ffqid = 49;
	else if cnccfdid = '113045' then ffqid = 49;
	else if cnccfdid = '113046' then ffqid = 49;
	else if cnccfdid = '113047' then ffqid = 74;
	else if cnccfdid = '113048' then ffqid = 74;
	else if cnccfdid = '113049' then ffqid = 74;
	else if cnccfdid = '113051' then ffqid = 142;
	else if cnccfdid = '113057' then ffqid = 49;
	else if cnccfdid = '113058' then ffqid = 49;
	else if cnccfdid = '113066' then ffqid = 74;
	else if cnccfdid = '113067' then ffqid = 73;
	else if cnccfdid = '113068' then ffqid = 74;
	else if cnccfdid = '113069' then ffqid = 74;
	else if cnccfdid = '113071' then ffqid = 74;
	else if cnccfdid = '113073' then ffqid = 39;
	else if cnccfdid = '113076' then ffqid = 74;
	else if cnccfdid = '113077' then ffqid = 74;
	else if cnccfdid = '113078' then ffqid = 74;
	else if cnccfdid = '113079' then ffqid = 74;
	else if cnccfdid = '113082' then ffqid = 49;
	else if cnccfdid = '113086' then ffqid = 142;
	else if cnccfdid = '113093' then ffqid = 142;
	else if cnccfdid = '113095' then ffqid = 39;
	else if cnccfdid = '113097' then ffqid = 49;
	else if cnccfdid = '113104' then ffqid = 49;
	else if cnccfdid = '113105' then ffqid = 142;
	else if cnccfdid = '113106' then ffqid = 74;
	else if cnccfdid = '113107' then ffqid = 49;
	else if cnccfdid = '113130' then ffqid = 163;
	else if cnccfdid = '113146' then ffqid = 112;
	else if cnccfdid = '113147' then ffqid = 104;
	else if cnccfdid = '113149' then ffqid = 112;
	else if cnccfdid = '113150' then ffqid = 104;
	else if cnccfdid = '113158' then ffqid = 104;
	else if cnccfdid = '113160' then ffqid = 112;
	else if cnccfdid = '113161' then ffqid = 104;
	else if cnccfdid = '113166' then ffqid = 112;
	else if cnccfdid = '113167' then ffqid = 104;
	else if cnccfdid = '113168' then ffqid = 104;
	else if cnccfdid = '113176' then ffqid = 99;
	else if cnccfdid = '113182' then ffqid = 74;
	else if cnccfdid = '113189' then ffqid = 61;
	else if cnccfdid = '113190' then ffqid = 63;
	else if cnccfdid = '113194' then ffqid = 63;
	else if cnccfdid = '113207' then ffqid = 68;
	else if cnccfdid = '113208' then ffqid = 68;
	else if cnccfdid = '113210' then ffqid = 82;
	else if cnccfdid = '113211' then ffqid = 82;
	else if cnccfdid = '113212' then ffqid = 82;
	else if cnccfdid = '113214' then ffqid = 82;
	else if cnccfdid = '113215' then ffqid = 82;
	else if cnccfdid = '113216' then ffqid = 82;
	else if cnccfdid = '113218' then ffqid = 82;
	else if cnccfdid = '113219' then ffqid = 82;
	else if cnccfdid = '113220' then ffqid = 82;
	else if cnccfdid = '113222' then ffqid = 82;
	else if cnccfdid = '113223' then ffqid = 82;
	else if cnccfdid = '113230' then ffqid = 82;
	else if cnccfdid = '113232' then ffqid = 133;
	else if cnccfdid = '113234' then ffqid = 133;
	else if cnccfdid = '113235' then ffqid = 82;
	else if cnccfdid = '113236' then ffqid = 133;
	else if cnccfdid = '113241' then ffqid = 133;
	else if cnccfdid = '113242' then ffqid = 133;
	else if cnccfdid = '113248' then ffqid = 74;
	else if cnccfdid = '113250' then ffqid = 68;
	else if cnccfdid = '113259' then ffqid = 68;
	else if cnccfdid = '113262' then ffqid = 112;
	else if cnccfdid = '113263' then ffqid = 104;
	else if cnccfdid = '113269' then ffqid = 8;
	else if cnccfdid = '113271' then ffqid = 82;
	else if cnccfdid = '113272' then ffqid = 82;
	else if cnccfdid = '113299' then ffqid = 74;
	else if cnccfdid = '113301' then ffqid = 68;
	else if cnccfdid = '113316' then ffqid = 112;
	else if cnccfdid = '113317' then ffqid = 104;
	else if cnccfdid = '113319' then ffqid = 104;
	else if cnccfdid = '113322' then ffqid = 71;
	else if cnccfdid = '113324' then ffqid = 160;
	else if cnccfdid = '113342' then ffqid = 49;
	else if cnccfdid = '113343' then ffqid = 49;
	else if cnccfdid = '113346' then ffqid = 74;
	else if cnccfdid = '113348' then ffqid = 74;
	else if cnccfdid = '113356' then ffqid = 82;
	else if cnccfdid = '113357' then ffqid = 49;
	else if cnccfdid = '113361' then ffqid = 163;
	else if cnccfdid = '113364' then ffqid = 163;
	else if cnccfdid = '113372' then ffqid = 68;
	else if cnccfdid = '113373' then ffqid = 62;
	else if cnccfdid = '113377' then ffqid = 15;
	else if cnccfdid = '113380' then ffqid = 119;
	else if cnccfdid = '113383' then ffqid = 139.1;
	else if cnccfdid = '113384' then ffqid = 62;
	else if cnccfdid = '113387' then ffqid = 61.4;
	else if cnccfdid = '113390' then ffqid = 83;
	else if cnccfdid = '113391' then ffqid = 83;
	else if cnccfdid = '113397' then ffqid = 66;
	else if cnccfdid = '113412' then ffqid = 74;
	else if cnccfdid = '113414' then ffqid = 66;
	else if cnccfdid = '113415' then ffqid = 66;
	else if cnccfdid = '113420' then ffqid = 85;
	else if cnccfdid = '113422' then ffqid = 76;
	else if cnccfdid = '113457' then ffqid = 74;
	else if cnccfdid = '113458' then ffqid = 74;
	else if cnccfdid = '113459' then ffqid = 74;
	else if cnccfdid = '113462' then ffqid = 74;
	else if cnccfdid = '113467' then ffqid = 74;
	else if cnccfdid = '113468' then ffqid = 74;
	else if cnccfdid = '113486' then ffqid = 142;
	else if cnccfdid = '113495' then ffqid = 110;
	else if cnccfdid = '113496' then ffqid = 104;
	else if cnccfdid = '113497' then ffqid = 104;
	else if cnccfdid = '113498' then ffqid = 104;
	else if cnccfdid = '113499' then ffqid = 104;
	else if cnccfdid = '113500' then ffqid = 104;
	else if cnccfdid = '113501' then ffqid = 110;
	else if cnccfdid = '113508' then ffqid = 104;
	else if cnccfdid = '113510' then ffqid = 104;
	else if cnccfdid = '113513' then ffqid = 104;
	else if cnccfdid = '113515' then ffqid = 104;
	else if cnccfdid = '113516' then ffqid = 104;
	else if cnccfdid = '113517' then ffqid = 104;
	else if cnccfdid = '113518' then ffqid = 104;
	else if cnccfdid = '113519' then ffqid = 104;
	else if cnccfdid = '113537' then ffqid = 101;
	else if cnccfdid = '113538' then ffqid = 101;
	else if cnccfdid = '113539' then ffqid = 101;
	else if cnccfdid = '113540' then ffqid = 101;
	else if cnccfdid = '113541' then ffqid = 110;
	else if cnccfdid = '113542' then ffqid = 104;
	else if cnccfdid = '113561' then ffqid = 23;
	else if cnccfdid = '113571' then ffqid = 160;
	else if cnccfdid = '113601' then ffqid = 104;
	else if cnccfdid = '113623' then ffqid = 162;
	else if cnccfdid = '113624' then ffqid = 162;
	else if cnccfdid = '113630' then ffqid = 17;
	else if cnccfdid = '113651' then ffqid = 99;
	else if cnccfdid = '113652' then ffqid = 99;
	else if cnccfdid = '113653' then ffqid = 99;
	else if cnccfdid = '113654' then ffqid = 99;
	else if cnccfdid = '113656' then ffqid = 99;
	else if cnccfdid = '113658' then ffqid = 99;
	else if cnccfdid = '113659' then ffqid = 99;
	else if cnccfdid = '113662' then ffqid = 99;
	else if cnccfdid = '113664' then ffqid = 99;
	else if cnccfdid = '113667' then ffqid = 99;
	else if cnccfdid = '113668' then ffqid = 99;
	else if cnccfdid = '113671' then ffqid = 99;
	else if cnccfdid = '113673' then ffqid = 160;
	else if cnccfdid = '113675' then ffqid = 162;
	else if cnccfdid = '113676' then ffqid = 162;
	else if cnccfdid = '113694' then ffqid = 66;
	else if cnccfdid = '113699' then ffqid = 126;
	else if cnccfdid = '113701' then ffqid = 26;
	else if cnccfdid = '113703' then ffqid = 26;
	else if cnccfdid = '113706' then ffqid = 116;
	else if cnccfdid = '113724' then ffqid = 66;
	else if cnccfdid = '113740' then ffqid = 142;
	else if cnccfdid = '113752' then ffqid = 67;
	else if cnccfdid = '113758' then ffqid = 121;
	else if cnccfdid = '113759' then ffqid = 121;
	else if cnccfdid = '113760' then ffqid = 37;
	else if cnccfdid = '113773' then ffqid = 16.1;
	else if cnccfdid = '113774' then ffqid = 15;
	else if cnccfdid = '113779' then ffqid = 68;
	else if cnccfdid = '113783' then ffqid = 16.2;
	else if cnccfdid = '113784' then ffqid = 16.3;
	else if cnccfdid = '113785' then ffqid = 16;
	else if cnccfdid = '113793' then ffqid = 66;
	else if cnccfdid = '113797' then ffqid = 74;
	else if cnccfdid = '113803' then ffqid = 74;
	else if cnccfdid = '113816' then ffqid = 74;
	else if cnccfdid = '113830' then ffqid = 160;
	else if cnccfdid = '113833' then ffqid = 68;
	else if cnccfdid = '113836' then ffqid = 104;
	else if cnccfdid = '113859' then ffqid = 74;
	else if cnccfdid = '113860' then ffqid = 16.2;
	else if cnccfdid = '113863' then ffqid = 16;
	else if cnccfdid = '113864' then ffqid = 16;
	else if cnccfdid = '113869' then ffqid = 49;
	else if cnccfdid = '113872' then ffqid = 163;
	else if cnccfdid = '113881' then ffqid = 74;
	else if cnccfdid = '113889' then ffqid = 96;
	else if cnccfdid = '113893' then ffqid = 83;
	else if cnccfdid = '113894' then ffqid = 83;
	else if cnccfdid = '113896' then ffqid = 74;
	else if cnccfdid = '113899' then ffqid = 74;
	else if cnccfdid = '113900' then ffqid = 8;
	else if cnccfdid = '113901' then ffqid = 8;
	else if cnccfdid = '113902' then ffqid = 104;
	else if cnccfdid = '113916' then ffqid = 126;
	else if cnccfdid = '113919' then ffqid = 115.1;
	else if cnccfdid = '113920' then ffqid = 115.1;
	else if cnccfdid = '113921' then ffqid = 115.1;
	else if cnccfdid = '113922' then ffqid = 115.1;
	else if cnccfdid = '113925' then ffqid = 115.1;
	else if cnccfdid = '113926' then ffqid = 115.1;
	else if cnccfdid = '113935' then ffqid = 145;
	else if cnccfdid = '113936' then ffqid = 145;
	else if cnccfdid = '113938' then ffqid = 99;
	else if cnccfdid = '113939' then ffqid = 99;
	else if cnccfdid = '113961' then ffqid = 74;
	else if cnccfdid = '113976' then ffqid = 16.2;
	else if cnccfdid = '113977' then ffqid = 16.2;
	else if cnccfdid = '113978' then ffqid = 16.2;
	else if cnccfdid = '113979' then ffqid = 16.3;
	else if cnccfdid = '113980' then ffqid = 16.1;
	else if cnccfdid = '113981' then ffqid = 16.2;
	else if cnccfdid = '113983' then ffqid = 16.2;
	else if cnccfdid = '113984' then ffqid = 16.2;
	else if cnccfdid = '113985' then ffqid = 16.1;
	else if cnccfdid = '113986' then ffqid = 16.1;
	else if cnccfdid = '113992' then ffqid = 16.2;
	else if cnccfdid = '113993' then ffqid = 16;
	else if cnccfdid = '113994' then ffqid = 16.2;
	else if cnccfdid = '113995' then ffqid = 16.1;
	else if cnccfdid = '113996' then ffqid = 16.2;
	else if cnccfdid = '113997' then ffqid = 16.2;
	else if cnccfdid = '113998' then ffqid = 16.2;
	else if cnccfdid = '113999' then ffqid = 16;
	else if cnccfdid = '114002' then ffqid = 16.1;
	else if cnccfdid = '114003' then ffqid = 16.1;
	else if cnccfdid = '114004' then ffqid = 16.1;
	else if cnccfdid = '114006' then ffqid = 16.3;
	else if cnccfdid = '114020' then ffqid = 16.1;
	else if cnccfdid = '114022' then ffqid = 16.2;
	else if cnccfdid = '114023' then ffqid = 16.2;
	else if cnccfdid = '114025' then ffqid = 16.1;
	else if cnccfdid = '114040' then ffqid = 16.1;
	else if cnccfdid = '114041' then ffqid = 16.1;
	else if cnccfdid = '114048' then ffqid = 15;
	else if cnccfdid = '114054' then ffqid = 16.1;
	else if cnccfdid = '114059' then ffqid = 16.4;
	else if cnccfdid = '114066' then ffqid = 16.1;
	else if cnccfdid = '114080' then ffqid = 16.4;
	else if cnccfdid = '114081' then ffqid = 160;
	else if cnccfdid = '114082' then ffqid = 16.4;
	else if cnccfdid = '114095' then ffqid = 16.4;
	else if cnccfdid = '114102' then ffqid = 67;
	else if cnccfdid = '114103' then ffqid = 66;
	else if cnccfdid = '114105' then ffqid = 81;
	else if cnccfdid = '114106' then ffqid = 80;
	else if cnccfdid = '114107' then ffqid = 80;
	else if cnccfdid = '114109' then ffqid = 81;
	else if cnccfdid = '114110' then ffqid = 80;
	else if cnccfdid = '114111' then ffqid = 80;
	else if cnccfdid = '114112' then ffqid = 94;
	else if cnccfdid = '114113' then ffqid = 94;
	else if cnccfdid = '114118' then ffqid = 94;
	else if cnccfdid = '114119' then ffqid = 94;
	else if cnccfdid = '114121' then ffqid = 94;
	else if cnccfdid = '114122' then ffqid = 94;
	else if cnccfdid = '114133' then ffqid = 94;
	else if cnccfdid = '114134' then ffqid = 94;
	else if cnccfdid = '114139' then ffqid = 94;
	else if cnccfdid = '114145' then ffqid = 94;
	else if cnccfdid = '114146' then ffqid = 94;
	else if cnccfdid = '114151' then ffqid = 94;
	else if cnccfdid = '114152' then ffqid = 94;
	else if cnccfdid = '114157' then ffqid = 94;
	else if cnccfdid = '114163' then ffqid = 80;
	else if cnccfdid = '114164' then ffqid = 80;
	else if cnccfdid = '114166' then ffqid = 162;
	else if cnccfdid = '114169' then ffqid = 162;
	else if cnccfdid = '114173' then ffqid = 94;
	else if cnccfdid = '114174' then ffqid = 74;
	else if cnccfdid = '114175' then ffqid = 74;
	else if cnccfdid = '114177' then ffqid = 153;
	else if cnccfdid = '114178' then ffqid = 153;
	else if cnccfdid = '114179' then ffqid = 153;
	else if cnccfdid = '114182' then ffqid = 74;
	else if cnccfdid = '114186' then ffqid = 74;
	else if cnccfdid = '114189' then ffqid = 74;
	else if cnccfdid = '114197' then ffqid = 68;
	else if cnccfdid = '114210' then ffqid = 143;
	else if cnccfdid = '114235' then ffqid = 61.3;
	else if cnccfdid = '114236' then ffqid = 61.3;
	else if cnccfdid = '114239' then ffqid = 66;
	else if cnccfdid = '114240' then ffqid = 66;
	else if cnccfdid = '114241' then ffqid = 66;
	else if cnccfdid = '114245' then ffqid = 4;
	else if cnccfdid = '114247' then ffqid = 4;
	else if cnccfdid = '114248' then ffqid = 4;
	else if cnccfdid = '114249' then ffqid = 4;
	else if cnccfdid = '114250' then ffqid = 4;
	else if cnccfdid = '114251' then ffqid = 4;
	else if cnccfdid = '114252' then ffqid = 4;
	else if cnccfdid = '114253' then ffqid = 4;
	else if cnccfdid = '114255' then ffqid = 4;
	else if cnccfdid = '114256' then ffqid = 4;
	else if cnccfdid = '114267' then ffqid = 61.1;
	else if cnccfdid = '114268' then ffqid = 115.1;
	else if cnccfdid = '114287' then ffqid = 74;
	else if cnccfdid = '114305' then ffqid = 74;
	else if cnccfdid = '114324' then ffqid = 48;
	else if cnccfdid = '114334' then ffqid = 82;
	else if cnccfdid = '114335' then ffqid = 82;
	else if cnccfdid = '114337' then ffqid = 82;
	else if cnccfdid = '114340' then ffqid = 82;
	else if cnccfdid = '114341' then ffqid = 82;
	else if cnccfdid = '114343' then ffqid = 82;
	else if cnccfdid = '114348' then ffqid = 9;
	else if cnccfdid = '114349' then ffqid = 9;
	else if cnccfdid = '114350' then ffqid = 9;
	else if cnccfdid = '114351' then ffqid = 9;
	else if cnccfdid = '114352' then ffqid = 9;
	else if cnccfdid = '114353' then ffqid = 10;
	else if cnccfdid = '114354' then ffqid = 9;
	else if cnccfdid = '114355' then ffqid = 9;
	else if cnccfdid = '114356' then ffqid = 9;
	else if cnccfdid = '114357' then ffqid = 9;
	else if cnccfdid = '114358' then ffqid = 9;
	else if cnccfdid = '114359' then ffqid = 9;
	else if cnccfdid = '114360' then ffqid = 9;
	else if cnccfdid = '114361' then ffqid = 9;
	else if cnccfdid = '114363' then ffqid = 9;
	else if cnccfdid = '114364' then ffqid = 9;
	else if cnccfdid = '114365' then ffqid = 9;
	else if cnccfdid = '114367' then ffqid = 10;
	else if cnccfdid = '114368' then ffqid = 9;
	else if cnccfdid = '114370' then ffqid = 10;
	else if cnccfdid = '114373' then ffqid = 9;
	else if cnccfdid = '114374' then ffqid = 9;
	else if cnccfdid = '114380' then ffqid = 9;
	else if cnccfdid = '114381' then ffqid = 9;
	else if cnccfdid = '114382' then ffqid = 9;
	else if cnccfdid = '114383' then ffqid = 9;
	else if cnccfdid = '114388' then ffqid = 9;
	else if cnccfdid = '114390' then ffqid = 10;
	else if cnccfdid = '114391' then ffqid = 9;
	else if cnccfdid = '114393' then ffqid = 9;
	else if cnccfdid = '114394' then ffqid = 10;
	else if cnccfdid = '114395' then ffqid = 9;
	else if cnccfdid = '114396' then ffqid = 7;
	else if cnccfdid = '114397' then ffqid = 9;
	else if cnccfdid = '114398' then ffqid = 163;
	else if cnccfdid = '114406' then ffqid = 9;
	else if cnccfdid = '114407' then ffqid = 9;
	else if cnccfdid = '114408' then ffqid = 9;
	else if cnccfdid = '114409' then ffqid = 9;
	else if cnccfdid = '114410' then ffqid = 10;
	else if cnccfdid = '114411' then ffqid = 10;
	else if cnccfdid = '114412' then ffqid = 10;
	else if cnccfdid = '114413' then ffqid = 10;
	else if cnccfdid = '114415' then ffqid = 10;
	else if cnccfdid = '114416' then ffqid = 10;
	else if cnccfdid = '114418' then ffqid = 10;
	else if cnccfdid = '114419' then ffqid = 10;
	else if cnccfdid = '114420' then ffqid = 10;
	else if cnccfdid = '114423' then ffqid = 9;
	else if cnccfdid = '114425' then ffqid = 39;
	else if cnccfdid = '114426' then ffqid = 160;
	else if cnccfdid = '114427' then ffqid = 143;
	else if cnccfdid = '114428' then ffqid = 160;
	else if cnccfdid = '114429' then ffqid = 143;
	else if cnccfdid = '114430' then ffqid = 160;
	else if cnccfdid = '114431' then ffqid = 160;
	else if cnccfdid = '114432' then ffqid = 160;
	else if cnccfdid = '114433' then ffqid = 160;
	else if cnccfdid = '114438' then ffqid = 116;
	else if cnccfdid = '114439' then ffqid = 117;
	else if cnccfdid = '114440' then ffqid = 117;
	else if cnccfdid = '114441' then ffqid = 117;
	else if cnccfdid = '114445' then ffqid = 96;
	else if cnccfdid = '114457' then ffqid = 116;
	else if cnccfdid = '114461' then ffqid = 77;
	else if cnccfdid = '114469' then ffqid = 77;
	else if cnccfdid = '114470' then ffqid = 77;
	else if cnccfdid = '114471' then ffqid = 77;
	else if cnccfdid = '114473' then ffqid = 77;
	else if cnccfdid = '114475' then ffqid = 77;
	else if cnccfdid = '114476' then ffqid = 33.1;
	else if cnccfdid = '114477' then ffqid = 33.1;
	else if cnccfdid = '114479' then ffqid = 74;
	else if cnccfdid = '114488' then ffqid = 74;
	else if cnccfdid = '114496' then ffqid = 68;
	else if cnccfdid = '114514' then ffqid = 96;
	else if cnccfdid = '114516' then ffqid = 29;
	else if cnccfdid = '114530' then ffqid = 160;
	else if cnccfdid = '114531' then ffqid = 160;
	else if cnccfdid = '114532' then ffqid = 148;
	else if cnccfdid = '114534' then ffqid = 148;
	else if cnccfdid = '114545' then ffqid = 121;
	else if cnccfdid = '114546' then ffqid = 92;
	else if cnccfdid = '114555' then ffqid = 66;
	else if cnccfdid = '114569' then ffqid = 8;
	else if cnccfdid = '114578' then ffqid = 79;
	else if cnccfdid = '114586' then ffqid = 119;
	else if cnccfdid = '114587' then ffqid = 119;
	else if cnccfdid = '114593' then ffqid = 119;
	else if cnccfdid = '114594' then ffqid = 119;
	else if cnccfdid = '114607' then ffqid = 117;
	else if cnccfdid = '114609' then ffqid = 117;
	else if cnccfdid = '114619' then ffqid = 119;
	else if cnccfdid = '114620' then ffqid = 119;
	else if cnccfdid = '114622' then ffqid = 119;
	else if cnccfdid = '114628' then ffqid = 119;
	else if cnccfdid = '114629' then ffqid = 119;
	else if cnccfdid = '114635' then ffqid = 119;
	else if cnccfdid = '114639' then ffqid = 118;
	else if cnccfdid = '114644' then ffqid = 119;
	else if cnccfdid = '114647' then ffqid = 119;
	else if cnccfdid = '114663' then ffqid = 161;
	else if cnccfdid = '114681' then ffqid = 104;
	else if cnccfdid = '114689' then ffqid = 160;
	else if cnccfdid = '114693' then ffqid = 160;
	else if cnccfdid = '114694' then ffqid = 160;
	else if cnccfdid = '114698' then ffqid = 160;
	else if cnccfdid = '114700' then ffqid = 160;
	else if cnccfdid = '114701' then ffqid = 160;
	else if cnccfdid = '114702' then ffqid = 160;
	else if cnccfdid = '114707' then ffqid = 160;
	else if cnccfdid = '114708' then ffqid = 160;
	else if cnccfdid = '114714' then ffqid = 160;
	else if cnccfdid = '114715' then ffqid = 160;
	else if cnccfdid = '114718' then ffqid = 160;
	else if cnccfdid = '114741' then ffqid = 118;
	else if cnccfdid = '114746' then ffqid = 117;
	else if cnccfdid = '114747' then ffqid = 116;
	else if cnccfdid = '114750' then ffqid = 116;
	else if cnccfdid = '114755' then ffqid = 116;
	else if cnccfdid = '114757' then ffqid = 117;
	else if cnccfdid = '114758' then ffqid = 118;
	else if cnccfdid = '114760' then ffqid = 118;
	else if cnccfdid = '114765' then ffqid = 118;
	else if cnccfdid = '114770' then ffqid = 119;
	else if cnccfdid = '114778' then ffqid = 118;
	else if cnccfdid = '114781' then ffqid = 119;
	else if cnccfdid = '114782' then ffqid = 116;
	else if cnccfdid = '114785' then ffqid = 119;
	else if cnccfdid = '114788' then ffqid = 118;
	else if cnccfdid = '114790' then ffqid = 48;
	else if cnccfdid = '114791' then ffqid = 41;
	else if cnccfdid = '114792' then ffqid = 39;
	else if cnccfdid = '114806' then ffqid = 116;
	else if cnccfdid = '114825' then ffqid = 68;
	else if cnccfdid = '114826' then ffqid = 67;
	else if cnccfdid = '114827' then ffqid = 68;
	else if cnccfdid = '114828' then ffqid = 68;
	else if cnccfdid = '114829' then ffqid = 94;
	else if cnccfdid = '114830' then ffqid = 57;
	else if cnccfdid = '114837' then ffqid = 117;
	else if cnccfdid = '114839' then ffqid = 118;
	else if cnccfdid = '114841' then ffqid = 116;
	else if cnccfdid = '114842' then ffqid = 117;
	else if cnccfdid = '114843' then ffqid = 116;
	else if cnccfdid = '114845' then ffqid = 117;
	else if cnccfdid = '114849' then ffqid = 116;
	else if cnccfdid = '114850' then ffqid = 117;
	else if cnccfdid = '114851' then ffqid = 118;
	else if cnccfdid = '114852' then ffqid = 116;
	else if cnccfdid = '114857' then ffqid = 102;
	else if cnccfdid = '114867' then ffqid = 118;
	else if cnccfdid = '114868' then ffqid = 118;
	else if cnccfdid = '114869' then ffqid = 118;
	else if cnccfdid = '114880' then ffqid = 118;
	else if cnccfdid = '114885' then ffqid = 118;
	else if cnccfdid = '114891' then ffqid = 116;
	else if cnccfdid = '114893' then ffqid = 118;
	else if cnccfdid = '114897' then ffqid = 94;
	else if cnccfdid = '114898' then ffqid = 74;
	else if cnccfdid = '114917' then ffqid = 119;
	else if cnccfdid = '114924' then ffqid = 119;
	else if cnccfdid = '114939' then ffqid = 118;
	else if cnccfdid = '114961' then ffqid = 33.1;
	else if cnccfdid = '114962' then ffqid = 33.1;
	else if cnccfdid = '114964' then ffqid = 38;
	else if cnccfdid = '114971' then ffqid = 118;
	else if cnccfdid = '114974' then ffqid = 118;
	else if cnccfdid = '114976' then ffqid = 116;
	else if cnccfdid = '114978' then ffqid = 118;
	else if cnccfdid = '114979' then ffqid = 118;
	else if cnccfdid = '114980' then ffqid = 68;
	else if cnccfdid = '114982' then ffqid = 61.1;
	else if cnccfdid = '114985' then ffqid = 33.1;
	else if cnccfdid = '114989' then ffqid = 94;
	else if cnccfdid = '114990' then ffqid = 100;
	else if cnccfdid = '114991' then ffqid = 102;
	else if cnccfdid = '2008-0007' then ffqid = 160;
	else if cnccfdid = '2009-0001S' then ffqid = 29;
	else if cnccfdid = '2009-0014S' then ffqid = 100;
	else if cnccfdid = '2009-0077C' then ffqid = 160;
	else if cnccfdid = '2009-0081M' then ffqid = 37;
	else if cnccfdid = '2009-0091S' then ffqid = 115;
	else if cnccfdid = '2009-0101C' then ffqid = 109;
	else if cnccfdid = '2009-0122' then ffqid = 87;
	else if cnccfdid = '2009-0127' then ffqid = 115.1;
	else if cnccfdid = '2009-0129B' then ffqid = 88;
	else if cnccfdid = '2009-0130B' then ffqid = 135;
	else if cnccfdid = '2009-0132S' then ffqid = 96;
	else if cnccfdid = '2009-0134S' then ffqid = 68;
	else if cnccfdid = '2009-0139' then ffqid = 104;
	else if cnccfdid = '2009-0145' then ffqid = 88;
	else if cnccfdid = '2009-0149' then ffqid = 85;
	else if cnccfdid = '2009-0159S' then ffqid = 139.1;
	else if cnccfdid = '2009-0160B' then ffqid = 160;
	else if cnccfdid = '2009-0161B' then ffqid = 160;
	else if cnccfdid = '2009-0162B' then ffqid = 133;
	else if cnccfdid = '2009-0178M' then ffqid = 123;
	else if cnccfdid = '2009-0185B' then ffqid = 74;
	else if cnccfdid = '2009-0186S' then ffqid = 104;
	else if cnccfdid = '2009-022' then ffqid = 29;
	else if cnccfdid = '2009-024' then ffqid = 29;
	else if cnccfdid = '2009-025' then ffqid = 29;
	else if cnccfdid = '2009-026' then ffqid = 29;
	else if cnccfdid = '2009-027' then ffqid = 67;
	else if cnccfdid = '2009-030' then ffqid = 104;
	else if cnccfdid = '2009-031' then ffqid = 104;
	else if cnccfdid = '2009-041' then ffqid = 88;
	else if cnccfdid = '2009-042' then ffqid = 8;
	else if cnccfdid = '2009-043' then ffqid = 112;
	else if cnccfdid = '2009-045' then ffqid = 24;
	else if cnccfdid = '2009-054' then ffqid = 90;
	else if cnccfdid = '2009-066' then ffqid = 133;
	else if cnccfdid = '2009-074' then ffqid = 98;
	else if cnccfdid = '2009-076' then ffqid = 88;
	else if cnccfdid = '2009-081' then ffqid = 160;
	else if cnccfdid = '2009-083' then ffqid = 131;
	else if cnccfdid = '2009-090' then ffqid = 41;
	else if cnccfdid = '2009-100' then ffqid = 88;
	else if cnccfdid = '2009-101' then ffqid = 16.1;
	else if cnccfdid = '2009-102' then ffqid = 94;
	else if cnccfdid = '2009-103' then ffqid = 94;
	else if cnccfdid = '2009-106' then ffqid = 104;
	else if cnccfdid = '2009-107' then ffqid = 29;
	else if cnccfdid = '2009-117' then ffqid = 104;
	else if cnccfdid = '2009-121' then ffqid = 133;
	else if cnccfdid = '2009-127' then ffqid = 133;
	else if cnccfdid = '2009-142' then ffqid = 29;
	else if cnccfdid = '2009-143' then ffqid = 40;
	else if cnccfdid = '2009-144' then ffqid = 40;
	else if cnccfdid = '2009-149' then ffqid = 133;
	else if cnccfdid = '2009-150' then ffqid = 29;
	else if cnccfdid = '2009-151' then ffqid = 104;
	else if cnccfdid = '2009-152' then ffqid = 104;
	else if cnccfdid = '2009-153' then ffqid = 110;
	else if cnccfdid = '2009-155' then ffqid = 104;
	else if cnccfdid = '2009-156' then ffqid = 98;
	else if cnccfdid = '2009-158' then ffqid = 110;
	else if cnccfdid = '2009-182' then ffqid = 112;
	else if cnccfdid = '2009-183' then ffqid = 135;
	else if cnccfdid = '2009-184' then ffqid = 88;
	else if cnccfdid = '2009-186' then ffqid = 102;
	else if cnccfdid = '2009-189' then ffqid = 87;
	else if cnccfdid = '2009-196' then ffqid = 115.1;
	else if cnccfdid = '2009-200' then ffqid = 10;
	else if cnccfdid = '2009-203' then ffqid = 88;
	else if cnccfdid = '2009-208' then ffqid = 104;
	else if cnccfdid = '2009-214' then ffqid = 88;
	else if cnccfdid = '2009-215' then ffqid = 133;
	else if cnccfdid = '2009-216' then ffqid = 104;
	else if cnccfdid = '2009-220' then ffqid = 29;
	else if cnccfdid = '2009-226' then ffqid = 115.1;
	else if cnccfdid = '2010-001' then ffqid = 49;
	else if cnccfdid = '2010-0014' then ffqid = 110;
	else if cnccfdid = '2010-002' then ffqid = 74;
	else if cnccfdid = '2010-0025' then ffqid = 100;
	else if cnccfdid = '2010-0026S' then ffqid = 104;
	else if cnccfdid = '2010-0028S' then ffqid = 119;
	else if cnccfdid = '2010-0030B' then ffqid = 104;
	else if cnccfdid = '2010-0032B' then ffqid = 115;
	else if cnccfdid = '2010-004' then ffqid = 112;
	else if cnccfdid = '2010-0042N' then ffqid = 29;
	else if cnccfdid = '2010-005' then ffqid = 135;
	else if cnccfdid = '2010-0058S' then ffqid = 112;
	else if cnccfdid = '2010-0068S' then ffqid = 104;
	else if cnccfdid = '2010-007' then ffqid = 104;
	else if cnccfdid = '2010-0071M' then ffqid = 5;
	else if cnccfdid = '2010-0075S' then ffqid = 134;
	else if cnccfdid = '2010-0103C' then ffqid = 70;
	else if cnccfdid = '2010-0112S' then ffqid = 115.1;
	else if cnccfdid = '2010-0118N' then ffqid = 66;
	else if cnccfdid = '2010-0123N' then ffqid = 115.1;
	else if cnccfdid = '2010-0124N' then ffqid = 115.1;
	else if cnccfdid = '2010-013' then ffqid = 160;
	else if cnccfdid = '2010-0130S' then ffqid = 10;
	else if cnccfdid = '2010-0132C' then ffqid = 83;
	else if cnccfdid = '2010-0135B' then ffqid = 8;
	else if cnccfdid = '2010-014' then ffqid = 29;
	else if cnccfdid = '2010-0154N' then ffqid = 133;
	else if cnccfdid = '2010-0156N' then ffqid = 136;
	else if cnccfdid = '2010-016' then ffqid = 8;
	else if cnccfdid = '2010-0162C' then ffqid = 160;
	else if cnccfdid = '2010-0167S' then ffqid = 89;
	else if cnccfdid = '2010-0168S' then ffqid = 94;
	else if cnccfdid = '2010-017' then ffqid = 104;
	else if cnccfdid = '2010-018' then ffqid = 104;
	else if cnccfdid = '2010-019' then ffqid = 104;
	else if cnccfdid = '2010-020' then ffqid = 104;
	else if cnccfdid = '2010-021' then ffqid = 110;
	else if cnccfdid = '2010-027' then ffqid = 104;
	else if cnccfdid = '2010-029' then ffqid = 110;
	else if cnccfdid = '2010-030' then ffqid = 110;
	else if cnccfdid = '2010-031' then ffqid = 110;
	else if cnccfdid = '2010-032' then ffqid = 110;
	else if cnccfdid = '2010-033' then ffqid = 110;
	else if cnccfdid = '2010-034' then ffqid = 110;
	else if cnccfdid = '2010-035' then ffqid = 110;
	else if cnccfdid = '2010-036' then ffqid = 82;
	else if cnccfdid = '2010-037' then ffqid = 9;
	else if cnccfdid = '2010-038' then ffqid = 10;
	else if cnccfdid = '2010-039' then ffqid = 160;
	else if cnccfdid = '2010-040' then ffqid = 133;
	else if cnccfdid = '2010-041' then ffqid = 115;
	else if cnccfdid = '2010-042' then ffqid = 115.1;
	else if cnccfdid = '2010-043' then ffqid = 29;
	else if cnccfdid = '2010-044' then ffqid = 104;
	else if cnccfdid = '2010-045' then ffqid = 104;
	else if cnccfdid = '2010-046' then ffqid = 104;
	else if cnccfdid = '2010-060' then ffqid = 14;
	else if cnccfdid = '2010-061' then ffqid = 70;
	else if cnccfdid = '2010-062' then ffqid = 74;
	else if cnccfdid = '2010-066' then ffqid = 9;
	else if cnccfdid = '2010-067' then ffqid = 9;
	else if cnccfdid = '2010-068' then ffqid = 10;
	else if cnccfdid = '2010-069' then ffqid = 10;
	else if cnccfdid = '2010-070' then ffqid = 104;
	else if cnccfdid = '2010-071' then ffqid = 66;
	else if cnccfdid = '2010-073' then ffqid = 82;
	else if cnccfdid = '2010-074' then ffqid = 115.1;
	else if cnccfdid = '2010-075' then ffqid = 115.1;
	else if cnccfdid = '2010-077' then ffqid = 115.1;
	else if cnccfdid = '2010-078' then ffqid = 115.1;
	else if cnccfdid = '2010-079' then ffqid = 115.1;
	else if cnccfdid = '2010-080' then ffqid = 115.1;
	else if cnccfdid = '2010-082' then ffqid = 10;
	else if cnccfdid = '2010-083' then ffqid = 10;
	else if cnccfdid = '2010-084' then ffqid = 83;
	else if cnccfdid = '2010-085' then ffqid = 83;
	else if cnccfdid = '2010-087' then ffqid = 70;
	else if cnccfdid = '2010-090' then ffqid = 104;
	else if cnccfdid = '2010-091' then ffqid = 9;
	else if cnccfdid = '2010-092' then ffqid = 83;
	else if cnccfdid = '2010-093' then ffqid = 110;
	else if cnccfdid = '2010-095' then ffqid = 66;
	else if cnccfdid = '2010-096' then ffqid = 66;
	else if cnccfdid = '2010-097' then ffqid = 29;
	else if cnccfdid = '2010-099' then ffqid = 87;
	else if cnccfdid = '2010-100' then ffqid = 70;
	else if cnccfdid = '2010-101' then ffqid = 104;
	else if cnccfdid = '2010-102' then ffqid = 118;
	else if cnccfdid = '2010-103' then ffqid = 79;
	else if cnccfdid = '2010-104' then ffqid = 104;
	else if cnccfdid = '2010-105' then ffqid = 104;
	else if cnccfdid = '2010-106' then ffqid = 104;
	else if cnccfdid = '2010-107' then ffqid = 1;
	else if cnccfdid = '2010-109' then ffqid = 50;
	else if cnccfdid = '2010-110' then ffqid = 160;
	else if cnccfdid = '2010-111' then ffqid = 111;
	else if cnccfdid = '2010-112' then ffqid = 104;
	else if cnccfdid = '2010-113' then ffqid = 94;
	else if cnccfdid = '2010-114' then ffqid = 68;
	else if cnccfdid = '2010-115' then ffqid = 8;
	else if cnccfdid = '2010-117' then ffqid = 9;
	else if cnccfdid = '2010-118' then ffqid = 82;
	else if cnccfdid = '2010-119' then ffqid = 9;
	else if cnccfdid = '2010-120' then ffqid = 99;
	else if cnccfdid = '2010-121' then ffqid = 160;
	else if cnccfdid = '2010-122' then ffqid = 83;
	else if cnccfdid = '2010-123' then ffqid = 88;
	else if cnccfdid = '2010-125' then ffqid = 66;
	else if cnccfdid = '2010-126' then ffqid = 89;
	else if cnccfdid = '2010-127' then ffqid = 88;
	else if cnccfdid = '2010-128' then ffqid = 104;
	else if cnccfdid = '2010-129' then ffqid = 70;
	else if cnccfdid = '2010-131' then ffqid = 88;
	else if cnccfdid = '2010-133' then ffqid = 104;
	else if cnccfdid = '2010-134' then ffqid = 115.1;
	else if cnccfdid = '2010-135' then ffqid = 104;
	else if cnccfdid = '2010-136' then ffqid = 98;
	else if cnccfdid = '2010-137' then ffqid = 74;
	else if cnccfdid = '2010-138' then ffqid = 135;
	else if cnccfdid = '2010-139' then ffqid = 82;
	else if cnccfdid = '2010-140' then ffqid = 82;
	else if cnccfdid = '2010-141' then ffqid = 74;
	else if cnccfdid = '2010-144' then ffqid = 39;
	else if cnccfdid = '2010-146' then ffqid = 135;
	else if cnccfdid = '2010-147' then ffqid = 115;
	else if cnccfdid = '2010-148' then ffqid = 160;
	else if cnccfdid = '2010-149' then ffqid = 133;
	else if cnccfdid = '2010-150' then ffqid = 133;
	else if cnccfdid = '2010-151' then ffqid = 133;
	else if cnccfdid = '2010-152' then ffqid = 133;
	else if cnccfdid = '2010-154' then ffqid = 104;
	else if cnccfdid = '2010-156' then ffqid = 153;
	else if cnccfdid = '2010-157' then ffqid = 115.1;
	else if cnccfdid = '2010-158' then ffqid = 118;
	else if cnccfdid = '2010-159' then ffqid = 66;
	else if cnccfdid = '2010-160' then ffqid = 134;
	else if cnccfdid = '2010-161' then ffqid = 61.3;
	else if cnccfdid = '2010-162' then ffqid = 126;
	else if cnccfdid = '2010-163' then ffqid = 94;
	else if cnccfdid = '2010-164' then ffqid = 94;
	else if cnccfdid = '2010-165' then ffqid = 82;
	else if cnccfdid = '2010-166' then ffqid = 134;
	else if cnccfdid = '2010-167' then ffqid = 117;
	else if cnccfdid = '2010-169' then ffqid = 135;
	else if cnccfdid = '2010-170' then ffqid = 121;
	else if cnccfdid = '2010-171' then ffqid = 134;
	else if cnccfdid = '2010-172' then ffqid = 112;
	else if cnccfdid = '2010-173' then ffqid = 134;
	else if cnccfdid = '2010-174' then ffqid = 160;
	else if cnccfdid = '2010-175' then ffqid = 98;
	else if cnccfdid = '2010-176' then ffqid = 8;
	else if cnccfdid = '2010-177' then ffqid = 133;
	else if cnccfdid = '2010-178' then ffqid = 73;
	else if cnccfdid = '2010-179' then ffqid = 66;
	else if cnccfdid = '2010-180' then ffqid = 160;
	else if cnccfdid = '2010-181' then ffqid = 66;
	else if cnccfdid = '2010-183' then ffqid = 118;
	else if cnccfdid = '2010-184' then ffqid = 98;
	else if cnccfdid = '2010-185' then ffqid = 104;
	else if cnccfdid = '2010-186' then ffqid = 98;
	else if cnccfdid = '2010-187' then ffqid = 29;
	else if cnccfdid = '2010-188' then ffqid = 88;
	else if cnccfdid = '2010-189' then ffqid = 88;
	else if cnccfdid = '2010-190' then ffqid = 49;
	else if cnccfdid = '2010-191' then ffqid = 90;
	else if cnccfdid = '2010-192' then ffqid = 66;
	else if cnccfdid = '2010-194' then ffqid = 139.1;
	else if cnccfdid = '2010-195' then ffqid = 66;
	else if cnccfdid = '2010-196' then ffqid = 110;
	else if cnccfdid = '2010-197' then ffqid = 160;
	else if cnccfdid = '2010-199' then ffqid = 10;
	else if cnccfdid = '2010-200' then ffqid = 10;
	else if cnccfdid = '2010-201' then ffqid = 82;
	else if cnccfdid = '2010-202' then ffqid = 70;
	else if cnccfdid = '2010-203' then ffqid = 88;
	else if cnccfdid = '2010-205' then ffqid = 74;
	else if cnccfdid = '2010-206' then ffqid = 66;
	else if cnccfdid = '2010-207' then ffqid = 115.1;
	else if cnccfdid = '2010-210' then ffqid = 9;
	else if cnccfdid = '2010-211' then ffqid = 70;
	else if cnccfdid = '2010-212' then ffqid = 66;
	else if cnccfdid = '2010-214' then ffqid = 29;
	else if cnccfdid = '2010-215' then ffqid = 10;
	else if cnccfdid = '2010-216' then ffqid = 39;
	else if cnccfdid = '2010-217' then ffqid = 82;
	else if cnccfdid = '2010-219' then ffqid = 88;
	else if cnccfdid = '2010-220' then ffqid = 16.1;
	else if cnccfdid = '2010-221' then ffqid = 74;
	else if cnccfdid = '2010-222' then ffqid = 104;
	else if cnccfdid = '2010-223' then ffqid = 70;
	else if cnccfdid = '2010-225' then ffqid = 88;
	else if cnccfdid = '2010-226' then ffqid = 115.1;
	else if cnccfdid = '2010-227' then ffqid = 87;
	else if cnccfdid = '2010-228' then ffqid = 66;
	else if cnccfdid = '2010-229' then ffqid = 90;
	else if cnccfdid = '2010-230' then ffqid = 91;
	else if cnccfdid = '2010-231' then ffqid = 82;
	else if cnccfdid = '2010-232' then ffqid = 49;
	else if cnccfdid = '2010-234' then ffqid = 104;
	else if cnccfdid = '2010-235' then ffqid = 104;
	else if cnccfdid = '2010-236' then ffqid = 104;
	else if cnccfdid = '2010-237' then ffqid = 49;
	else if cnccfdid = '2010-238' then ffqid = 29;
	else if cnccfdid = '2010-239' then ffqid = 10;
	else if cnccfdid = '2010-240' then ffqid = 66;
	else if cnccfdid = '2010-241' then ffqid = 121;
	else if cnccfdid = '2010-242' then ffqid = 133;
	else if cnccfdid = '2010-243' then ffqid = 61.3;
	else if cnccfdid = '2010-244' then ffqid = 49;
	else if cnccfdid = '2010-245' then ffqid = 135;
	else if cnccfdid = '2010-246' then ffqid = 110;
	else if cnccfdid = '2010-247' then ffqid = 49;
	else if cnccfdid = '2010-248' then ffqid = 7;
	else if cnccfdid = '2010-249' then ffqid = 10;
	else if cnccfdid = '2010-250' then ffqid = 29;
	else if cnccfdid = '2010-251' then ffqid = 104;
	else if cnccfdid = '2010-252' then ffqid = 83;
	else if cnccfdid = '2010-254' then ffqid = 75;
	else if cnccfdid = '2010-255' then ffqid = 7;
	else if cnccfdid = '2010-256' then ffqid = 160;
	else if cnccfdid = '2010-257' then ffqid = 133;
	else if cnccfdid = '2010-258' then ffqid = 133;
	else if cnccfdid = '2010-259' then ffqid = 160;
	else if cnccfdid = '2010-260' then ffqid = 160;
	else if cnccfdid = '2010-261' then ffqid = 66;
	else if cnccfdid = '2010-262' then ffqid = 38;
	else if cnccfdid = '2010-263' then ffqid = 160;
	else if cnccfdid = '2010-264' then ffqid = 160;
	else if cnccfdid = '2010-265' then ffqid = 10;
	else if cnccfdid = '2010-266' then ffqid = 104;
	else if cnccfdid = '2010-267' then ffqid = 104;
	else if cnccfdid = '2010-268' then ffqid = 121;
	else if cnccfdid = '2010-269' then ffqid = 135;
	else if cnccfdid = '2010-270' then ffqid = 104;
	else if cnccfdid = '2010-271' then ffqid = 135;
	else if cnccfdid = '2010-273' then ffqid = 88;
	else if cnccfdid = '2010-274' then ffqid = 135;
	else if cnccfdid = '2010-275' then ffqid = 29;
	else if cnccfdid = '2010-276' then ffqid = 74;
	else if cnccfdid = '2010-277' then ffqid = 133;
	else if cnccfdid = '2010-278' then ffqid = 104;
	else if cnccfdid = '2010-279' then ffqid = 160;
	else if cnccfdid = '2010-280' then ffqid = 9;
	else if cnccfdid = '2010-281' then ffqid = 9;
	else if cnccfdid = '2010-282' then ffqid = 64;
	else if cnccfdid = '2010-283' then ffqid = 82;
	else if cnccfdid = '2010-284' then ffqid = 64;
	else if cnccfdid = '2010-286' then ffqid = 74;
	else if cnccfdid = '2010-287' then ffqid = 16;
	else if cnccfdid = '2010-289' then ffqid = 135;
	else if cnccfdid = '2010-290' then ffqid = 90;
	else if cnccfdid = '2010-291' then ffqid = 40;
	else if cnccfdid = '2010-292' then ffqid = 104;
	else if cnccfdid = '2010-293' then ffqid = 4;
	else if cnccfdid = '2010-294' then ffqid = 133;
	else if cnccfdid = '2010-295' then ffqid = 8;
	else if cnccfdid = '2010-296' then ffqid = 133;
	else if cnccfdid = '2010-298' then ffqid = 66;
	else if cnccfdid = '2010-299' then ffqid = 125;
	else if cnccfdid = '2010-300' then ffqid = 134;
	else if cnccfdid = '2010-301' then ffqid = 134;
	else if cnccfdid = '2010-302' then ffqid = 66;
	else if cnccfdid = '2010-303' then ffqid = 135;
	else if cnccfdid = '2010-304' then ffqid = 66;
	else if cnccfdid = '2010-305' then ffqid = 121;
	else if cnccfdid = '2010-306' then ffqid = 135;
	else if cnccfdid = '2010-307' then ffqid = 24;
	else if cnccfdid = '2010-308' then ffqid = 163;
	else if cnccfdid = '2010-309' then ffqid = 40;
	else if cnccfdid = '2010-310' then ffqid = 70;
	else if cnccfdid = '2010-311' then ffqid = 160;
	else if cnccfdid = '2010-312' then ffqid = 104;
	else if cnccfdid = '2010-314' then ffqid = 135;
	else if cnccfdid = '2010-315' then ffqid = 126;
	else if cnccfdid = '2010-316' then ffqid = 68;
	else if cnccfdid = '2010-317' then ffqid = 84;
	else if cnccfdid = '2010-318' then ffqid = 98;
	else if cnccfdid = '2010-319' then ffqid = 135;
	else if cnccfdid = '2010-320' then ffqid = 160;
	else if cnccfdid = '2010-325' then ffqid = 126;
	else if cnccfdid = '2010-326' then ffqid = 82;
	else if cnccfdid = '2010-327' then ffqid = 7;
	else if cnccfdid = '2010-328' then ffqid = 8;
	else if cnccfdid = '2010-329' then ffqid = 66;
	else if cnccfdid = '2010-330' then ffqid = 40;
	else if cnccfdid = '2010-331' then ffqid = 104;
	else if cnccfdid = '2010-332' then ffqid = 74;
	else if cnccfdid = '2010-333' then ffqid = 8;
	else if cnccfdid = '2010-334' then ffqid = 160;
	else if cnccfdid = '2010-335' then ffqid = 160;
	else if cnccfdid = '2010-336' then ffqid = 160;
	else if cnccfdid = '2010-337' then ffqid = 74;
	else if cnccfdid = '2010-339' then ffqid = 89;
	else if cnccfdid = '2010-340' then ffqid = 135;
	else if cnccfdid = '2010-341' then ffqid = 160;
	else if cnccfdid = '2010-42' then ffqid = 115.1;
	else if cnccfdid = '2011-0007S' then ffqid = 104;
	else if cnccfdid = '2011-002' then ffqid = 118;
	else if cnccfdid = '2011-0020S' then ffqid = 104;
	else if cnccfdid = '2011-0025S' then ffqid = 67;
	else if cnccfdid = '2011-0028B' then ffqid = 160;
	else if cnccfdid = '2011-0029N' then ffqid = 87;
	else if cnccfdid = '2011-0031N' then ffqid = 88;
	else if cnccfdid = '2011-0032N' then ffqid = 121;
	else if cnccfdid = '2011-0033N' then ffqid = 129;
	else if cnccfdid = '2011-0034N' then ffqid = 82;
	else if cnccfdid = '2011-0035N' then ffqid = 73;
	else if cnccfdid = '2011-004' then ffqid = 41;
	else if cnccfdid = '2011-0040S' then ffqid = 160;
	else if cnccfdid = '2011-005' then ffqid = 16.1;
	else if cnccfdid = '2011-006' then ffqid = 104;
	else if cnccfdid = '2011-007' then ffqid = 104;
	else if cnccfdid = '2011-008' then ffqid = 112;
	else if cnccfdid = '2011-009' then ffqid = 135;
	else if cnccfdid = '2011-010' then ffqid = 87;
	else if cnccfdid = '2011-011' then ffqid = 88;
	else if cnccfdid = '2011-012' then ffqid = 133;
	else if cnccfdid = '2011-013' then ffqid = 29;
	else if cnccfdid = '2011-014' then ffqid = 160;
	else if cnccfdid = '2011-015' then ffqid = 71;
	else if cnccfdid = '2011-016' then ffqid = 29;
	else if cnccfdid = '2011-017' then ffqid = 29;
	else if cnccfdid = '2011-018' then ffqid = 29;
	else if cnccfdid = '2011-019' then ffqid = 29;
	else if cnccfdid = '2011-020' then ffqid = 98;
	else if cnccfdid = '2011-021' then ffqid = 29;
	else if cnccfdid = '2011-022' then ffqid = 10;
	else if cnccfdid = '2011-023' then ffqid = 98;
	else if cnccfdid = '2011-026' then ffqid = 160;
	else if cnccfdid = '2011-027' then ffqid = 70;
	else if cnccfdid = '2011-032' then ffqid = 144;
	else if cnccfdid = '2011-035' then ffqid = 135;
	else if cnccfdid = '2011-037' then ffqid = 133;
	else if cnccfdid = '2011-041' then ffqid = 163;
	else if cnccfdid = '2011-042' then ffqid = 66;
	else if cnccfdid = '2011-045' then ffqid = 121;
	else if cnccfdid = '2011-046' then ffqid = 88;
	else if cnccfdid = '2011-047' then ffqid = 121;
	else if cnccfdid = '2011-048' then ffqid = 129;
	else if cnccfdid = '2011-056' then ffqid = 66;
	else if cnccfdid = '2011-057' then ffqid = 66;
	else if cnccfdid = '2011-058' then ffqid = 66;
	else if cnccfdid = '2011-059' then ffqid = 88;
	else if cnccfdid = '2011-060' then ffqid = 104;
	else if cnccfdid = '2011-061' then ffqid = 7;
	else if cnccfdid = '2011-062' then ffqid = 7;
	else if cnccfdid = '2011-066' then ffqid = 160;
	else if cnccfdid = '2011-067' then ffqid = 94;
	else if cnccfdid = '2011-068' then ffqid = 98;
	else if cnccfdid = '2011-069' then ffqid = 29;
	else if cnccfdid = '2011-070' then ffqid = 88;
	else if cnccfdid = '2011-071' then ffqid = 93;
	else if cnccfdid = '2011-072' then ffqid = 66;
	else if cnccfdid = '2011-073' then ffqid = 83;
	else if cnccfdid = '2011-074' then ffqid = 19;
	else if cnccfdid = '2011-075' then ffqid = 104;
	else if cnccfdid = '2011-076' then ffqid = 104;
	else if cnccfdid = '2011-077' then ffqid = 29;
	else if cnccfdid = '2011-078' then ffqid = 104;
	else if cnccfdid = '2011-079' then ffqid = 74;
	else if cnccfdid = '2011-080' then ffqid = 66;
	else if cnccfdid = '2011-081' then ffqid = 5;
	else if cnccfdid = '2011-082' then ffqid = 133;
	else if cnccfdid = '2011-083' then ffqid = 5;
	else if cnccfdid = '2011-084' then ffqid = 29;
	else if cnccfdid = '2011-085' then ffqid = 116;
	else if cnccfdid = '2011-087' then ffqid = 98;
	else if cnccfdid = '2011-088' then ffqid = 104;
	else if cnccfdid = '2011-090' then ffqid = 160;
	else if cnccfdid = '2011-091' then ffqid = 133;
	else if cnccfdid = '2011-092' then ffqid = 66;
	else if cnccfdid = '2011-093' then ffqid = 82;
	else if cnccfdid = '2011-094' then ffqid = 104;
	else if cnccfdid = '2011-095' then ffqid = 76;
	else if cnccfdid = '2011-096' then ffqid = 74;
	else if cnccfdid = '2011-097' then ffqid = 29;
	else if cnccfdid = '2011-099' then ffqid = 133;
	else if cnccfdid = '2011-101' then ffqid = 104;
	else if cnccfdid = '2011-102' then ffqid = 66;
	else if cnccfdid = '2011-103' then ffqid = 80;
	else if cnccfdid = '2011-104' then ffqid = 134;
	else if cnccfdid = '2011-105' then ffqid = 91;
	else if cnccfdid = '2011-106' then ffqid = 10;
	else if cnccfdid = '2011-107' then ffqid = 74;
	else if cnccfdid = '2011-109' then ffqid = 134;
	else if cnccfdid = '2011-110' then ffqid = 116;
	else if cnccfdid = '2011-111' then ffqid = 124;
	else if cnccfdid = '2011-112' then ffqid = 91;
	else if cnccfdid = '2011-113' then ffqid = 134;
	else if cnccfdid = '2011-114' then ffqid = 13;
	else if cnccfdid = '2011-115' then ffqid = 80;
	else if cnccfdid = '2011-116' then ffqid = 66;
	else if cnccfdid = '2011-118' then ffqid = 133;
	else if cnccfdid = '2011-119' then ffqid = 66;
	else if cnccfdid = '2011-120' then ffqid = 74;
	else if cnccfdid = '2011-121' then ffqid = 135;
	else if cnccfdid = '2011-122' then ffqid = 66;
	else if cnccfdid = '2011-123' then ffqid = 77;
	else if cnccfdid = '2011-124' then ffqid = 133;
	else if cnccfdid = '2011-128' then ffqid = 133;
	else if cnccfdid = '2011-129' then ffqid = 104;
	else if cnccfdid = '2011-131' then ffqid = 82;
	else if cnccfdid = '2011-134' then ffqid = 29;
	else if cnccfdid = '2011-140' then ffqid = 104;
	else if cnccfdid = '2011-142' then ffqid = 29;
	else if cnccfdid = '2011-146' then ffqid = 135;
	else if cnccfdid = '2012-0001S' then ffqid = 96;
	else if cnccfdid = '2012-0002N' then ffqid = 9;
	else if cnccfdid = '2012-0005S' then ffqid = 29;
	else if cnccfdid = '2012-0006S' then ffqid = 29;
	else if cnccfdid = '2012-0009S' then ffqid = 104;
	else if cnccfdid = '2012-001' then ffqid = 28;
	else if cnccfdid = '2012-002' then ffqid = 112;
	else if cnccfdid = '2012-003' then ffqid = 135;
	else if cnccfdid = '2012-004' then ffqid = 160;
	else if cnccfdid = '2012-005' then ffqid = 29;
	else if cnccfdid = '2012-006' then ffqid = 109.1;
	else if cnccfdid = '2012-007' then ffqid = 134;
	else if cnccfdid = '2012-010' then ffqid = 104;
	else if cnccfdid = '2012-011' then ffqid = 90;
	else if cnccfdid = '2012-014' then ffqid = 160;
	else if cnccfdid = '2012-015' then ffqid = 1;
	else if cnccfdid = '2012-016' then ffqid = 39;
	else if cnccfdid = '2012-017' then ffqid = 160;
	else if cnccfdid = '2012-018' then ffqid = 104;
	else if cnccfdid = '2012-019' then ffqid = 29;
	else if cnccfdid = '2012-020' then ffqid = 29;
	else if cnccfdid = '2012-021' then ffqid = 160;
	else if cnccfdid = '2012-023' then ffqid = 68;
	else if cnccfdid = '2012-024' then ffqid = 88;
	else if cnccfdid = '2012-025' then ffqid = 104;
	else if cnccfdid = '2012-026' then ffqid = 29;
	else if cnccfdid = '2012-027' then ffqid = 104;
	else if cnccfdid = '2012-028' then ffqid = 133;
	else if cnccfdid = '2012-029' then ffqid = 160;
	else if cnccfdid = '2012-032' then ffqid = 115.1;
	else if cnccfdid = '2012-033' then ffqid = 104;
	else if cnccfdid = '2012-034' then ffqid = 66;
	else if cnccfdid = '2012-035' then ffqid = 104;
	else if cnccfdid = '2012-036' then ffqid = 133;
	else if cnccfdid = '2012-037' then ffqid = 160;
	else if cnccfdid = '2012-038' then ffqid = 160;
	else if cnccfdid = '2012-039' then ffqid = 135;
	else if cnccfdid = '2012-040' then ffqid = 133;
	else if cnccfdid = '2012-041' then ffqid = 133;
	else if cnccfdid = '2012-042' then ffqid = 104;
	else if cnccfdid = '2012-043' then ffqid = 115;
	else if cnccfdid = '2012-044' then ffqid = 104;
	else if cnccfdid = '2012-045' then ffqid = 82;
	else if cnccfdid = '2012-046' then ffqid = 98;
	else if cnccfdid = '2012-047' then ffqid = 74;
	else if cnccfdid = '2012-048' then ffqid = 133;
	else if cnccfdid = '2012-049' then ffqid = 98;
	else if cnccfdid = '2012-050' then ffqid = 82;
	else if cnccfdid = '2012-051' then ffqid = 39;
	else if cnccfdid = '2012-052' then ffqid = 115.1;
	else if cnccfdid = '2012-053' then ffqid = 49;
	else if cnccfdid = '2012-054' then ffqid = 133;
	else if cnccfdid = '2012-055' then ffqid = 29;
	else if cnccfdid = '2012-056' then ffqid = 133;
	else if cnccfdid = '2012-057' then ffqid = 135;
	else if cnccfdid = '2012-058' then ffqid = 89;
	else if cnccfdid = '2012-059' then ffqid = 133;
	else if cnccfdid = '2012-061' then ffqid = 160;
	else if cnccfdid = '2012-062' then ffqid = 160;
	else if cnccfdid = '2012-063' then ffqid = 104;
	else if cnccfdid = '2012-064' then ffqid = 134;
	else if cnccfdid = '2012-065' then ffqid = 65;
	else if cnccfdid = '2012-066' then ffqid = 135;
	else if cnccfdid = '2012-067' then ffqid = 135;
	else if cnccfdid = '2012-070' then ffqid = 160;
	else if cnccfdid = '2012-071' then ffqid = 160;
	else if cnccfdid = '2012-072' then ffqid = 134;
	else if cnccfdid = '2012-073' then ffqid = 68;
	else if cnccfdid = '2012-074' then ffqid = 29;
	else if cnccfdid = '2012-075' then ffqid = 88;
	else if cnccfdid = '2012-079' then ffqid = 163;
	else if cnccfdid = '2012-080' then ffqid = 104;
	else if cnccfdid = '2012-081' then ffqid = 160;
	else if cnccfdid = '2012-082' then ffqid = 110;
	else if cnccfdid = '2012-083' then ffqid = 110;
	else if cnccfdid = '2012-084' then ffqid = 134;
	else if cnccfdid = '2012-085' then ffqid = 134;
	else if cnccfdid = '2012-087' then ffqid = 104;
	else if cnccfdid = '2012-088' then ffqid = 98;
	else if cnccfdid = '2012-089' then ffqid = 85;
	else if cnccfdid = '2012-090' then ffqid = 134;
	else if cnccfdid = '2012-091' then ffqid = 133;
	else if cnccfdid = '2012-092' then ffqid = 142;
	else if cnccfdid = '2012-095' then ffqid = 135;
	else if cnccfdid = '2012-098' then ffqid = 135;
	else if cnccfdid = '2012-105' then ffqid = 104;
	else if cnccfdid = '2012-106' then ffqid = 104;
	else if cnccfdid = '2012-107' then ffqid = 160;
	else if cnccfdid = '2012-108' then ffqid = 33;
	else if cnccfdid = '2012-109' then ffqid = 88;
	else if cnccfdid = '2012-110' then ffqid = 74;
	else if cnccfdid = '2012-111' then ffqid = 66;
	else if cnccfdid = '2012-112' then ffqid = 66;
	else if cnccfdid = '2012-113' then ffqid = 39;
	else if cnccfdid = '2012-114' then ffqid = 133;
	else if cnccfdid = '2012-115' then ffqid = 16;
	else if cnccfdid = '2012-116' then ffqid = 73;
	else if cnccfdid = '2012-117' then ffqid = 99;
	else if cnccfdid = '2012-118' then ffqid = 134;
	else if cnccfdid = '2012-119' then ffqid = 163;
	else if cnccfdid = '2012-120' then ffqid = 29;
	else if cnccfdid = '2012-121' then ffqid = 160;
	else if cnccfdid = '2012-122' then ffqid = 133;
	else if cnccfdid = '2012-124' then ffqid = 115;
	else if cnccfdid = '2012-125' then ffqid = 160;
	else if cnccfdid = '2012-126' then ffqid = 76;
	else if cnccfdid = '2012-127' then ffqid = 74;
	else if cnccfdid = '2012-128' then ffqid = 82;
	else if cnccfdid = '2012-129' then ffqid = 74;
	else if cnccfdid = '2012-131' then ffqid = 74;
	else if cnccfdid = '2012-132' then ffqid = 160;
	else if cnccfdid = '2012-133' then ffqid = 29;
	else if cnccfdid = '2012-134' then ffqid = 98;
	else if cnccfdid = '2012-135' then ffqid = 103;
	else if cnccfdid = '2012-136' then ffqid = 103;
	else if cnccfdid = '2012-137' then ffqid = 135;
	else if cnccfdid = '2012-138' then ffqid = 104;
	else if cnccfdid = '2012-139' then ffqid = 160;
	else if cnccfdid = '2012-140' then ffqid = 82;
	else if cnccfdid = '2012-141' then ffqid = 66;
	else if cnccfdid = '2012-142' then ffqid = 50;
	else if cnccfdid = '2012-143' then ffqid = 160;
	else if cnccfdid = '2012-144' then ffqid = 133;
	else if cnccfdid = '2012-145' then ffqid = 76;
	else if cnccfdid = '2012-146' then ffqid = 68;
	else if cnccfdid = '2012-147' then ffqid = 134;
	else if cnccfdid = '2012-148' then ffqid = 70;
	else if cnccfdid = '2012-149' then ffqid = 99;
	else if cnccfdid = '2012-150' then ffqid = 73;
	else if cnccfdid = '2012-151' then ffqid = 71;
	else if cnccfdid = '2012-152' then ffqid = 133;
	else if cnccfdid = '2012-153' then ffqid = 29;
	else if cnccfdid = '2012-154' then ffqid = 104;
	else if cnccfdid = '2012-155' then ffqid = 85;
	else if cnccfdid = '2012-156' then ffqid = 88;
	else if cnccfdid = '2012-157' then ffqid = 137.1;
	else if cnccfdid = '2012-158' then ffqid = 98;
	else if cnccfdid = '2012-159' then ffqid = 68;
	else if cnccfdid = '2012-160' then ffqid = 160;
	else if cnccfdid = '2012-161' then ffqid = 160;
	else if cnccfdid = '2012-162' then ffqid = 68;
	else if cnccfdid = '2012-163' then ffqid = 160;
	else if cnccfdid = '2012-164' then ffqid = 160;
	else if cnccfdid = '2012-165' then ffqid = 160;
	else if cnccfdid = '2012-166' then ffqid = 52;
	else if cnccfdid = '2012-167' then ffqid = 134;
	else if cnccfdid = '2012-168' then ffqid = 94;
	else if cnccfdid = '2012-169' then ffqid = 133;
	else if cnccfdid = '2012-171' then ffqid = 68;
	else if cnccfdid = '2012-172' then ffqid = 135;
	else if cnccfdid = '2012-173' then ffqid = 160;
	else if cnccfdid = '2012-180' then ffqid = 104;
	else if cnccfdid = '2012-181' then ffqid = 98;
	else if cnccfdid = '2012-198' then ffqid = 74;
	else if cnccfdid = '2012-199' then ffqid = 160;
	else if cnccfdid = '2012-201' then ffqid = 103;
	else if cnccfdid = '2012-202' then ffqid = 104;
	else if cnccfdid = '2012-203' then ffqid = 10;
	else if cnccfdid = '2012-204' then ffqid = 160;
	else if cnccfdid = '2012-206' then ffqid = 133;
	else if cnccfdid = '2012-207' then ffqid = 84;
	else if cnccfdid = '2012-208' then ffqid = 160;
	else if cnccfdid = '2012-209' then ffqid = 160;
	else if cnccfdid = '2012-210' then ffqid = 135;
	else if cnccfdid = '2012-211' then ffqid = 160;
	else if cnccfdid = '2012-212' then ffqid = 160;
	else if cnccfdid = '2012-213' then ffqid = 160;
	else if cnccfdid = '2012-214' then ffqid = 84;
	else if cnccfdid = '2012-215' then ffqid = 98;
	else if cnccfdid = '2012-216' then ffqid = 98;
	else if cnccfdid = '2012-217' then ffqid = 160;
	else if cnccfdid = '2012-218' then ffqid = 74;
	else if cnccfdid = '2012-219' then ffqid = 160;
	else if cnccfdid = '2012-221' then ffqid = 160;
	else if cnccfdid = '2012-222' then ffqid = 134;
	else if cnccfdid = '2012-223' then ffqid = 139;
	else if cnccfdid = '2012-224' then ffqid = 124;
	else if cnccfdid = '2012-225' then ffqid = 95;
	else if cnccfdid = '2012-226' then ffqid = 74;
	else if cnccfdid = '2012-227' then ffqid = 104;
	else if cnccfdid = '2012-228' then ffqid = 104;
	else if cnccfdid = '2012-229' then ffqid = 136;
	else if cnccfdid = '2012-230' then ffqid = 134;
	else if cnccfdid = '2012-231' then ffqid = 160;
	else if cnccfdid = '2012-233' then ffqid = 7;
	else if cnccfdid = '2012-234' then ffqid = 71;
	else if cnccfdid = '2012-235' then ffqid = 71;
	else if cnccfdid = '2012-237' then ffqid = 104;
	else if cnccfdid = '2012-239' then ffqid = 87;
	else if cnccfdid = '2012-240' then ffqid = 110;
	else if cnccfdid = '2012-241' then ffqid = 134;
	else if cnccfdid = '2012-242' then ffqid = 134;
	else if cnccfdid = '2012-244' then ffqid = 87;
	else if cnccfdid = '2012-245' then ffqid = 134;
	else if cnccfdid = '2012-246' then ffqid = 9;
	else if cnccfdid = '2012-248' then ffqid = 66;
	else if cnccfdid = '2012-250' then ffqid = 115.1;
	else if cnccfdid = '2012-252' then ffqid = 68;
	else if cnccfdid = '2012-253' then ffqid = 40;
	else if cnccfdid = '2012-255' then ffqid = 74;
	else if cnccfdid = '2012-256' then ffqid = 66;
	else if cnccfdid = '2012-257' then ffqid = 115;
	else if cnccfdid = '2012-258' then ffqid = 104;
	else if cnccfdid = '2012-259' then ffqid = 104;
	else if cnccfdid = '2012-260' then ffqid = 127;
	else if cnccfdid = '2012-261' then ffqid = 40;
	else if cnccfdid = '2012-263' then ffqid = 135;
	else if cnccfdid = '2012-265' then ffqid = 160;
	else if cnccfdid = '2012-266' then ffqid = 112;
	else if cnccfdid = '2012-267' then ffqid = 133;
	else if cnccfdid = '2012-269' then ffqid = 74;
	else if cnccfdid = '2012-270' then ffqid = 66;
	else if cnccfdid = '2012-271' then ffqid = 104;
	else if cnccfdid = '2012-274' then ffqid = 104;
	else if cnccfdid = '2012-275' then ffqid = 133;
	else if cnccfdid = '2012-277' then ffqid = 8;
	else if cnccfdid = '2012-279' then ffqid = 160;
	else if cnccfdid = '2012-280' then ffqid = 7;
	else if cnccfdid = '2012-281' then ffqid = 133;
	else if cnccfdid = '2012-282' then ffqid = 71;
	else if cnccfdid = '2012-283' then ffqid = 39;
	else if cnccfdid = '2012-284' then ffqid = 160;
	else if cnccfdid = '2012-286' then ffqid = 110;
	else if cnccfdid = '2012-287' then ffqid = 16.1;
	else if cnccfdid = '2012-288' then ffqid = 83;
	else if cnccfdid = '2012-289' then ffqid = 125;
	else if cnccfdid = '2012-290' then ffqid = 5;
	else if cnccfdid = '2012-291' then ffqid = 70;
	else if cnccfdid = '2012-293' then ffqid = 153;
	else if cnccfdid = '2012-296' then ffqid = 131;
	else if cnccfdid = '2012-297' then ffqid = 110;
	else if cnccfdid = '2012-306' then ffqid = 104;
	else if cnccfdid = '2012-307' then ffqid = 134;
	else if cnccfdid = '2012-308' then ffqid = 104;
	else if cnccfdid = '2012-309' then ffqid = 70;
	else if cnccfdid = '2012-310' then ffqid = 104;
	else if cnccfdid = '2012-311' then ffqid = 94;
	else if cnccfdid = '2012-312' then ffqid = 133;
	else if cnccfdid = '2012-314' then ffqid = 70;
	else if cnccfdid = '2012-315' then ffqid = 160;
	else if cnccfdid = '2012-316' then ffqid = 126;
	else if cnccfdid = '2012-317' then ffqid = 134;
	else if cnccfdid = '2012-319' then ffqid = 29;
	else if cnccfdid = '2012-320' then ffqid = 88;
	else if cnccfdid = '2012-321' then ffqid = 66;
	else if cnccfdid = '2012-322' then ffqid = 104;
	else if cnccfdid = '2012-323' then ffqid = 68;
	else if cnccfdid = '2012-324' then ffqid = 50;
	else if cnccfdid = '2012-325' then ffqid = 160;
	else if cnccfdid = '2012-326' then ffqid = 160;
	else if cnccfdid = '2012-327' then ffqid = 28;
	else if cnccfdid = '2012-328' then ffqid = 118;
	else if cnccfdid = '2012-329' then ffqid = 133;
	else if cnccfdid = '2012-330' then ffqid = 125;
	else if cnccfdid = '2012-331' then ffqid = 135;
	else if cnccfdid = '2012-332' then ffqid = 135;
	else if cnccfdid = '2012-333' then ffqid = 104;
	else if cnccfdid = '2012-334' then ffqid = 133;
	else if cnccfdid = '2012-335' then ffqid = 82;
	else if cnccfdid = '2012-336' then ffqid = 82;
	else if cnccfdid = '2012-337' then ffqid = 160;
	else if cnccfdid = '2012-338' then ffqid = 29;
	else if cnccfdid = '2012-340' then ffqid = 101;
	else if cnccfdid = '2012-344' then ffqid = 82;
	else if cnccfdid = '2012-346' then ffqid = 70;
	else if cnccfdid = '2012-348' then ffqid = 115.1;
	else if cnccfdid = '2012-349' then ffqid = 99;
	else if cnccfdid = '2012-350' then ffqid = 99;
	else if cnccfdid = '2012-351' then ffqid = 55;
	else if cnccfdid = '2012-352' then ffqid = 160;
	else if cnccfdid = '2012-353' then ffqid = 134;
	else if cnccfdid = '2012-355' then ffqid = 133;
	else if cnccfdid = '2012-356' then ffqid = 133;
	else if cnccfdid = '2012-358' then ffqid = 134;
	else if cnccfdid = '2012-359' then ffqid = 112;
	else if cnccfdid = '2012-360' then ffqid = 160;
	else if cnccfdid = '2012-361' then ffqid = 160;
	else if cnccfdid = '2012-363' then ffqid = 94;
	else if cnccfdid = '2012-364' then ffqid = 84;
	else if cnccfdid = '2012-366' then ffqid = 115.1;
	else if cnccfdid = '2012-367' then ffqid = 49;
	else if cnccfdid = '2012-368' then ffqid = 112;
	else if cnccfdid = '2012-369' then ffqid = 95;
	else if cnccfdid = '2012-371' then ffqid = 104;
	else if cnccfdid = '2012-372' then ffqid = 88;
	else if cnccfdid = '2012-375' then ffqid = 74;
	else if cnccfdid = '2012-379' then ffqid = 66;
	else if cnccfdid = '2012-380' then ffqid = 124;
	else if cnccfdid = '2012-381' then ffqid = 66;
	else if cnccfdid = '2012-382' then ffqid = 112;
	else if cnccfdid = '2012-383' then ffqid = 111;
	else if cnccfdid = '2012-384' then ffqid = 49;
	else if cnccfdid = '2012-385' then ffqid = 67;
	else if cnccfdid = '2012-386' then ffqid = 29;
	else if cnccfdid = '2012-387' then ffqid = 133;
	else if cnccfdid = '2012-388' then ffqid = 49;
	else if cnccfdid = '2012-389' then ffqid = 76;
	else if cnccfdid = '2012-390' then ffqid = 71;
	else if cnccfdid = '2012-391' then ffqid = 104;
	else if cnccfdid = '2012-392' then ffqid = 104;
	else if cnccfdid = '2012-394' then ffqid = 101;
	else if cnccfdid = '2012-395' then ffqid = 66;
	else if cnccfdid = '2012-396' then ffqid = 81;
	else if cnccfdid = '2012-397' then ffqid = 82;
	else if cnccfdid = '2012-398' then ffqid = 160;
	else if cnccfdid = '2012-399' then ffqid = 133;
	else if cnccfdid = '2012-400' then ffqid = 99;
	else if cnccfdid = '2012-401' then ffqid = 1;
	else if cnccfdid = '2012-402' then ffqid = 82;
	else if cnccfdid = '2012-403' then ffqid = 66;
	else if cnccfdid = '2012-404' then ffqid = 9;
	else if cnccfdid = '2012-405' then ffqid = 66;
	else if cnccfdid = '2012-406' then ffqid = 33.1;
	else if cnccfdid = '2012-407' then ffqid = 80;
	else if cnccfdid = '2012-409' then ffqid = 134;
	else if cnccfdid = '2012-410' then ffqid = 163;
	else if cnccfdid = '2012-411' then ffqid = 163;
	else if cnccfdid = '2012-412' then ffqid = 160;
	else if cnccfdid = '2012-413' then ffqid = 66;
	else if cnccfdid = '2012-414' then ffqid = 8;
	else if cnccfdid = '2012-415' then ffqid = 160;
	else if cnccfdid = '2012-416' then ffqid = 112;
	else if cnccfdid = '2012-417' then ffqid = 104;
	else if cnccfdid = '2012-419' then ffqid = 133;
	else if cnccfdid = '2012-420' then ffqid = 88;
	else if cnccfdid = '2012-421' then ffqid = 135;
	else if cnccfdid = '2012-422' then ffqid = 66;
	else if cnccfdid = '2012-424' then ffqid = 88;
	else if cnccfdid = '2012-425' then ffqid = 160;
	else if cnccfdid = '2012-426' then ffqid = 66;
	else if cnccfdid = '2012-427' then ffqid = 124;
	else if cnccfdid = '2012-428' then ffqid = 95;
	else if cnccfdid = '2012-429' then ffqid = 29;
	else if cnccfdid = '2012-430' then ffqid = 124;
	else if cnccfdid = '2012-431' then ffqid = 133;
	else if cnccfdid = '2012-432' then ffqid = 82;
	else if cnccfdid = '2012-433' then ffqid = 121;
	else if cnccfdid = '2012-434' then ffqid = 133;
	else if cnccfdid = '2012-435' then ffqid = 135;
	else if cnccfdid = '2012-436' then ffqid = 135;
	else if cnccfdid = '2012-437' then ffqid = 82;
	else if cnccfdid = '2012-438' then ffqid = 160;
	else if cnccfdid = '2012-439' then ffqid = 70;
	else if cnccfdid = '2012-440' then ffqid = 85;
	else if cnccfdid = '2012-441' then ffqid = 133;
	else if cnccfdid = '2012-442' then ffqid = 133;
	else if cnccfdid = '2012-443' then ffqid = 160;
	else if cnccfdid = '2012-444' then ffqid = 133;
	else if cnccfdid = '2012-446' then ffqid = 74;
	else if cnccfdid = '2012-447' then ffqid = 103;
	else if cnccfdid = '2012-449' then ffqid = 84;
	else if cnccfdid = '2012-450' then ffqid = 160;
	else if cnccfdid = '2012-452' then ffqid = 76;
	else if cnccfdid = '2012-454' then ffqid = 99;
	else if cnccfdid = '2012-455' then ffqid = 66;
	else if cnccfdid = '2012-456' then ffqid = 99;
	else if cnccfdid = '2012-457' then ffqid = 86;
	else if cnccfdid = '2012-458' then ffqid = 27;
	else if cnccfdid = '2012-459' then ffqid = 88;
	else if cnccfdid = '2012-460' then ffqid = 117;
	else if cnccfdid = '2012-461' then ffqid = 29;
	else if cnccfdid = '2012-462' then ffqid = 118;
	else if cnccfdid = '2012-463' then ffqid = 67;
	else if cnccfdid = '2012-464' then ffqid = 74;
	else if cnccfdid = '2012-465' then ffqid = 74;
	else if cnccfdid = '2012-466' then ffqid = 71;
	else if cnccfdid = '2012-467' then ffqid = 70;
	else if cnccfdid = '2012-468' then ffqid = 91;
	else if cnccfdid = '2012-469' then ffqid = 163;
	else if cnccfdid = '2012-470' then ffqid = 7;
	else if cnccfdid = 'T2010-0094' then ffqid = 112;
	else if cnccfdid = 'T2011-002' then ffqid = 104;
	else if cnccfdid = 'T2011-003' then ffqid = 133;
	else if cnccfdid = 'T2011-004' then ffqid = 66;
	else if cnccfdid = 'T2011-005' then ffqid = 67;
	else if cnccfdid = 'T2011-006' then ffqid = 115.1;
	else if cnccfdid = 'T2011-086' then ffqid = 67;
	else if cnccfdid = 'T2011-098' then ffqid = 133;
	else if cnccfdid = 'T2011-100' then ffqid = 135;
	else if cnccfdid = 'T2011-108' then ffqid = 8;
	else if cnccfdid = 'T2012-068' then ffqid = 103;
	else if cnccfdid = 'T2012-069' then ffqid = 125;
	else if cnccfdid = 'T2012-123' then ffqid = 104;
	else if cnccfdid = 'T2012-130' then ffqid = 74;
	else if cnccfdid = 'T2012-304' then ffqid = 160;
	else if cnccfdid = 'T2012-339' then ffqid = 104;
	else if cnccfdid = 'T2012-342' then ffqid = 66;
	else if cnccfdid = 'T2012-345' then ffqid = 133;
	else if cnccfdid = 'T2012-354' then ffqid = 160;
	else if cnccfdid = 'T2012-357' then ffqid = 61.3;
	else if cnccfdid = 'T2012-362' then ffqid = 160;
	else if cnccfdid = 'T2012-365' then ffqid = 61.1;
	else if cnccfdid = 'T2012-376' then ffqid = 142;
	else if cnccfdid = 'T2012-428' then ffqid = 133;
	else if cnccfdid = 'T2012-451' then ffqid = 89;


	if ffqid = 61.2 then ffqid = 49; /*61.2 veggie soup to other veggie*/
	*if ffqid = 92.1 then ffqid = 93; /*mixed brown and white rice to white rice*/
	*if ffqid = 109.1 then ffqid = 104; /* wine to punch*/
	if ffqid = 137.1 then ffqid = 137; /*mixed nut to other nuts*/
	if ffqid = 152.1 then ffqid = 153; /*salad dressing with other vegetables*/


run;


/* add 1 serving in gram*/
data merge1_ffq;
	set merge1_ffq;

	if rfdasrv=. then do;
		if ffqid=1 then rfdasrv=245;
		if ffqid=2 then rfdasrv=244;
		if ffqid=3 then rfdasrv=244;
		if ffqid=4 then rfdasrv=240;
		if ffqid=5 then rfdasrv=6;
		if ffqid=6 then rfdasrv=6;
		if ffqid=7 then rfdasrv=145.62;
		if ffqid=8 then rfdasrv=132;
		if ffqid=9 then rfdasrv=170;
		if ffqid=10 then rfdasrv=170;
		if ffqid=11 then rfdasrv=5;
		if ffqid=12 then rfdasrv=4.65;
		if ffqid=13 then rfdasrv=4.7;
		if ffqid=14 then rfdasrv=109;
		if ffqid=15 then rfdasrv=28;
		if ffqid=16 then rfdasrv=28;
		if ffqid=16.1 then rfdasrv=28;
		if ffqid=16.2 then rfdasrv=21;
		if ffqid=16.3 then rfdasrv=28;
		if ffqid=16.4 then rfdasrv=28;
		if ffqid=17 then rfdasrv=57.76;
		if ffqid=18 then rfdasrv=59.28;
		if ffqid=19 then rfdasrv=128;
		if ffqid=20 then rfdasrv=118;
		if ffqid=21 then rfdasrv=138;
		if ffqid=22 then rfdasrv=100;
		if ffqid=23 then rfdasrv=180.96;
		if ffqid=24 then rfdasrv=217;
		if ffqid=25 then rfdasrv=131;
		if ffqid=26 then rfdasrv=186;
		if ffqid=27 then rfdasrv=186;
		if ffqid=28 then rfdasrv=128;
		if ffqid=29 then rfdasrv=188.66;
		if ffqid=30 then rfdasrv=76;
		if ffqid=31 then rfdasrv=74;
		if ffqid=32 then rfdasrv=116.5;
		if ffqid=33 then rfdasrv=38.94;
		if ffqid=34 then rfdasrv=40;
		if ffqid=35 then rfdasrv=182;
		if ffqid=36 then rfdasrv=128;
		if ffqid=37 then rfdasrv=64;
		if ffqid=38 then rfdasrv=68;
		if ffqid=39 then rfdasrv=115.47;
		if ffqid=40 then rfdasrv=94.48;
		if ffqid=41 then rfdasrv=81.25;
		if ffqid=42 then rfdasrv=78;
		if ffqid=43 then rfdasrv=62;
		if ffqid=44 then rfdasrv=70.23;
		if ffqid=45 then rfdasrv=78;
		if ffqid=46 then rfdasrv=36;
		if ffqid=47 then rfdasrv=78;
		if ffqid=48 then rfdasrv=82;
		if ffqid=49 then rfdasrv=91;
		if ffqid=50 then rfdasrv=98;
		if ffqid=51 then rfdasrv=102;
		if ffqid=52 then rfdasrv=90;
		if ffqid=53 then rfdasrv=68;
		if ffqid=54 then rfdasrv=90;
		if ffqid=55 then rfdasrv=30;
		if ffqid=56 then rfdasrv=89;
		if ffqid=57 then rfdasrv=85;
		if ffqid=58 then rfdasrv=20;
		if ffqid=59 then rfdasrv=20;
		if ffqid=60 then rfdasrv=13.97;
		if ffqid=61 then rfdasrv=110;
		if ffqid=62 then rfdasrv=50;
		if ffqid=63 then rfdasrv=50;
		if ffqid=64 then rfdasrv=46.05;
		if ffqid=65 then rfdasrv=50.72;
		if ffqid=66 then rfdasrv=85;
		if ffqid=67 then rfdasrv=85;
		if ffqid=68 then rfdasrv=85;
		if ffqid=69 then rfdasrv=16;
		if ffqid=70 then rfdasrv=56;
		if ffqid=71 then rfdasrv=54;
		if ffqid=72 then rfdasrv=85;
		if ffqid=73 then rfdasrv=85;
		if ffqid=74 then rfdasrv=84.54;
		if ffqid=75 then rfdasrv=140.78;
		if ffqid=76 then rfdasrv=140;
		if ffqid=77 then rfdasrv=99.36;
		if ffqid=78 then rfdasrv=91;
		if ffqid=79 then rfdasrv=86.7;
		if ffqid=80 then rfdasrv=113;
		if ffqid=81 then rfdasrv=112.44;
		if ffqid=82 then rfdasrv=42.69;
		if ffqid=83 then rfdasrv=231.02;
		if ffqid=84 then rfdasrv=240.6;
		if ffqid=85 then rfdasrv=25;
		if ffqid=86 then rfdasrv=32;
		if ffqid=87 then rfdasrv=29.11;
		if ffqid=88 then rfdasrv=20;
		if ffqid=89 then rfdasrv=69.61;
		if ffqid=90 then rfdasrv=89.99;
		if ffqid=91 then rfdasrv=79.36;
		if ffqid=92 then rfdasrv=195;
		if ffqid=92.1 then rfdasrv=(195+158)/2;
		if ffqid=93 then rfdasrv=158;
		if ffqid=94 then rfdasrv=140;
		if ffqid=95 then rfdasrv=54.24;
		if ffqid=96 then rfdasrv=169.83;
		if ffqid=97 then rfdasrv=177.41;
		if ffqid=98 then rfdasrv=28.28;
		if ffqid=99 then rfdasrv=173.04;
		if ffqid=100 then rfdasrv=355;
		if ffqid=101 then rfdasrv=355;
		if ffqid=102 then rfdasrv=368;
		if ffqid=103 then rfdasrv=370;
		if ffqid=104 then rfdasrv=377.71;
		if ffqid=105 then rfdasrv=356;
		if ffqid=106 then rfdasrv=354;
		if ffqid=107 then rfdasrv=147;
		if ffqid=108 then rfdasrv=147;
		if ffqid=109 then rfdasrv=42;
		if ffqid=110 then rfdasrv=237;
		if ffqid=111 then rfdasrv=237;
		if ffqid=112 then rfdasrv=237;
		if ffqid=113 then rfdasrv=239;
		if ffqid=114 then rfdasrv=237;
		if ffqid=115 then rfdasrv=480;
		if ffqid=116 then rfdasrv=44;
		if ffqid=117 then rfdasrv=41;
		if ffqid=118 then rfdasrv=57;
		if ffqid=119 then rfdasrv=28;
		if ffqid=120 then rfdasrv=8.7;
		if ffqid=121 then rfdasrv=15.98;
		if ffqid=122 then rfdasrv=20.76;
		if ffqid=123 then rfdasrv=54;
		if ffqid=124 then rfdasrv=79.97;
		if ffqid=125 then rfdasrv=125;
		if ffqid=126 then rfdasrv=20;
		if ffqid=127 then rfdasrv=16;
		if ffqid=128 then rfdasrv=26.16;
		if ffqid=129 then rfdasrv=33.01;
		if ffqid=130 then rfdasrv=71;
		if ffqid=131 then rfdasrv=71;
		if ffqid=132 then rfdasrv=82;
		if ffqid=133 then rfdasrv=37;
		if ffqid=134 then rfdasrv=65;
		if ffqid=135 then rfdasrv=50;
		if ffqid=136 then rfdasrv=43;
		if ffqid=137 then rfdasrv=28;
		if ffqid=138 then rfdasrv=28;
		if ffqid=139 then rfdasrv=28;
		if ffqid=140 then rfdasrv=5.88;
		if ffqid=141 then rfdasrv=4;
		if ffqid=142 then rfdasrv=248.71;
		if ffqid=143 then rfdasrv=15;
		if ffqid=144 then rfdasrv=1;
		if ffqid=145 then rfdasrv=1;
		if ffqid=146 then rfdasrv=13.5;
		if ffqid=147 then rfdasrv=15.31;
		if ffqid=148 then rfdasrv=14;
		if ffqid=149 then rfdasrv=22;
		if ffqid=150 then rfdasrv=25;
		if ffqid=151 then rfdasrv=23;
		if ffqid=152 then rfdasrv=22;
		if ffqid=153 then rfdasrv=22;
		if ffqid=154 then rfdasrv=100;
		if ffqid=155 then rfdasrv=100;


	end;
/*total gram of food divided by the gram per FDA serving = number of servings (food serving amount)*/

	fdsvgamt=rgramamt/rfdasrv; 

	 wk_day=.;
	 	  if cvisit=1 and seq_day=1 then wk_day=1.1;
	 else if cvisit=1 and seq_day=2 then wk_day=1.2;
	 else if cvisit=1 and seq_day=3 then wk_day=1.3;
	 else if cvisit=1 and seq_day=4 then wk_day=1.4;
	 else if cvisit=1 and seq_day=5 then wk_day=1.5;
	 else if cvisit=1 and seq_day=6 then wk_day=1.6;
	 else if cvisit=1 and seq_day=7 then wk_day=1.7;

	 else if cvisit=1 and seq_day=8 then wk_day=2.1;
	 else if cvisit=1 and seq_day=9 then wk_day=2.2;
	 else if cvisit=1 and seq_day=10 then wk_day=2.3;
	 else if cvisit=1 and seq_day=11 then wk_day=2.4;
	 else if cvisit=1 and seq_day=12 then wk_day=2.5;
	 else if cvisit=1 and seq_day=13 then wk_day=2.6;
	 else if cvisit=1 and seq_day=14 then wk_day=2.7;
	 
	 else if cvisit=2 and seq_day=1 then wk_day=2.1;
	 else if cvisit=2 and seq_day=2 then wk_day=2.2;
	 else if cvisit=2 and seq_day=3 then wk_day=2.3;
	 else if cvisit=2 and seq_day=4 then wk_day=2.4;
	 else if cvisit=2 and seq_day=5 then wk_day=2.5;
	 else if cvisit=2 and seq_day=6 then wk_day=2.6;
	 else if cvisit=2 and seq_day=7 then wk_day=2.7; 

	 if cnccfdid ne "ko999" and rfdasrv=. then delete;
	 if wk_day=. then delete;

run;

proc sort data=merge1_ffq;by id wk_day ffqid;run;
proc freq data=merge1_ffq; tables cvisit seq_day wk_day cvisit*seq_day / missing; run;

data merge1_ffq_sum;
		set merge1_ffq;
		by id wk_day ffqid;
		if first.ffqid then do;
		                    fdgrpsrg=0; /*food group serving*/
		                    fdgrpgrm=0; /*food group gram*/
						end;
		fdgrpsrg+fdsvgamt;/*calculating cumulative amount of serving*/
		fdgrpgrm+rgramamt;/*calculating cumulative amount of gramt*/
		if last.ffqid then output; /*keep the last cumulative row (each person in each day for each ffqid), output the dataset*/
		run;

data merge1_ffq_sum; 
set merge1_ffq_sum;


if ffqid=1 then ffqdg1=fdgrpgrm; /* food group in gram, rename into a new variable*/
if ffqid=2 then ffqdg2=fdgrpgrm;
if ffqid=3 then ffqdg3=fdgrpgrm;
if ffqid=4 then ffqdg4=fdgrpgrm;
if ffqid=5 then ffqdg5=fdgrpgrm;
if ffqid=6 then ffqdg6=fdgrpgrm;
if ffqid=7 then ffqdg7=fdgrpgrm;
if ffqid=8 then ffqdg8=fdgrpgrm;
if ffqid=9 then ffqdg9=fdgrpgrm;
if ffqid=10 then ffqdg10=fdgrpgrm;
if ffqid=11 then ffqdg11=fdgrpgrm;
if ffqid=12 then ffqdg12=fdgrpgrm;
if ffqid=13 then ffqdg13=fdgrpgrm;
if ffqid=14 then ffqdg14=fdgrpgrm;
if ffqid=15 then ffqdg15=fdgrpgrm;
if ffqid=16 then ffqdg16=fdgrpgrm;
if ffqid=16.1 then ffqdg16_1=fdgrpgrm;
if ffqid=16.2 then ffqdg16_2=fdgrpgrm;
if ffqid=16.3 then ffqdg16_3=fdgrpgrm;
if ffqid=16.4 then ffqdg16_4=fdgrpgrm;
if ffqid=17 then ffqdg17=fdgrpgrm;
if ffqid=18 then ffqdg18=fdgrpgrm;
if ffqid=19 then ffqdg19=fdgrpgrm;
if ffqid=20 then ffqdg20=fdgrpgrm;
if ffqid=21 then ffqdg21=fdgrpgrm;
if ffqid=22 then ffqdg22=fdgrpgrm;
if ffqid=23 then ffqdg23=fdgrpgrm;
if ffqid=24 then ffqdg24=fdgrpgrm;
if ffqid=25 then ffqdg25=fdgrpgrm;
if ffqid=26 then ffqdg26=fdgrpgrm;
if ffqid=27 then ffqdg27=fdgrpgrm;
if ffqid=28 then ffqdg28=fdgrpgrm;
if ffqid=29 then ffqdg29=fdgrpgrm;
if ffqid=30 then ffqdg30=fdgrpgrm;
if ffqid=31 then ffqdg31=fdgrpgrm;
if ffqid=32 then ffqdg32=fdgrpgrm;
if ffqid=33 then ffqdg33=fdgrpgrm;
if ffqid=34 then ffqdg34=fdgrpgrm;
if ffqid=35 then ffqdg35=fdgrpgrm;
if ffqid=36 then ffqdg36=fdgrpgrm;
if ffqid=37 then ffqdg37=fdgrpgrm;
if ffqid=38 then ffqdg38=fdgrpgrm;
if ffqid=39 then ffqdg39=fdgrpgrm;
if ffqid=40 then ffqdg40=fdgrpgrm;
if ffqid=41 then ffqdg41=fdgrpgrm;
if ffqid=42 then ffqdg42=fdgrpgrm;
if ffqid=43 then ffqdg43=fdgrpgrm;
if ffqid=44 then ffqdg44=fdgrpgrm;
if ffqid=45 then ffqdg45=fdgrpgrm;
if ffqid=46 then ffqdg46=fdgrpgrm;
if ffqid=47 then ffqdg47=fdgrpgrm;
if ffqid=48 then ffqdg48=fdgrpgrm;
if ffqid=49 then ffqdg49=fdgrpgrm;
if ffqid=50 then ffqdg50=fdgrpgrm;
if ffqid=51 then ffqdg51=fdgrpgrm;
if ffqid=52 then ffqdg52=fdgrpgrm;
if ffqid=53 then ffqdg53=fdgrpgrm;
if ffqid=54 then ffqdg54=fdgrpgrm;
if ffqid=55 then ffqdg55=fdgrpgrm;
if ffqid=56 then ffqdg56=fdgrpgrm;
if ffqid=57 then ffqdg57=fdgrpgrm;
if ffqid=58 then ffqdg58=fdgrpgrm;
if ffqid=59 then ffqdg59=fdgrpgrm;
if ffqid=60 then ffqdg60=fdgrpgrm;
if ffqid=61 then ffqdg61=fdgrpgrm;
if ffqid=62 then ffqdg62=fdgrpgrm;
if ffqid=63 then ffqdg63=fdgrpgrm;
if ffqid=64 then ffqdg64=fdgrpgrm;
if ffqid=65 then ffqdg65=fdgrpgrm;
if ffqid=66 then ffqdg66=fdgrpgrm;
if ffqid=67 then ffqdg67=fdgrpgrm;
if ffqid=68 then ffqdg68=fdgrpgrm;
if ffqid=69 then ffqdg69=fdgrpgrm;
if ffqid=70 then ffqdg70=fdgrpgrm;
if ffqid=71 then ffqdg71=fdgrpgrm;
if ffqid=72 then ffqdg72=fdgrpgrm;
if ffqid=73 then ffqdg73=fdgrpgrm;
if ffqid=74 then ffqdg74=fdgrpgrm;
if ffqid=75 then ffqdg75=fdgrpgrm;
if ffqid=76 then ffqdg76=fdgrpgrm;
if ffqid=77 then ffqdg77=fdgrpgrm;
if ffqid=78 then ffqdg78=fdgrpgrm;
if ffqid=79 then ffqdg79=fdgrpgrm;
if ffqid=80 then ffqdg80=fdgrpgrm;
if ffqid=81 then ffqdg81=fdgrpgrm;
if ffqid=82 then ffqdg82=fdgrpgrm;
if ffqid=83 then ffqdg83=fdgrpgrm;
if ffqid=84 then ffqdg84=fdgrpgrm;
if ffqid=85 then ffqdg85=fdgrpgrm;
if ffqid=86 then ffqdg86=fdgrpgrm;
if ffqid=87 then ffqdg87=fdgrpgrm;
if ffqid=88 then ffqdg88=fdgrpgrm;
if ffqid=89 then ffqdg89=fdgrpgrm;
if ffqid=90 then ffqdg90=fdgrpgrm;
if ffqid=91 then ffqdg91=fdgrpgrm;
if ffqid=92 then ffqdg92=fdgrpgrm;
if ffqid=92.1 then ffqdg92_1=fdgrpgrm;
if ffqid=93 then ffqdg93=fdgrpgrm;
if ffqid=94 then ffqdg94=fdgrpgrm;
if ffqid=95 then ffqdg95=fdgrpgrm;
if ffqid=96 then ffqdg96=fdgrpgrm;
if ffqid=97 then ffqdg97=fdgrpgrm;
if ffqid=98 then ffqdg98=fdgrpgrm;
if ffqid=99 then ffqdg99=fdgrpgrm;
if ffqid=100 then ffqdg100=fdgrpgrm;
if ffqid=101 then ffqdg101=fdgrpgrm;
if ffqid=102 then ffqdg102=fdgrpgrm;
if ffqid=103 then ffqdg103=fdgrpgrm;
if ffqid=104 then ffqdg104=fdgrpgrm;
if ffqid=105 then ffqdg105=fdgrpgrm;
if ffqid=106 then ffqdg106=fdgrpgrm;
if ffqid=107 then ffqdg107=fdgrpgrm;
if ffqid=108 then ffqdg108=fdgrpgrm;
if ffqid=109 then ffqdg109=fdgrpgrm;
if ffqid=110 then ffqdg110=fdgrpgrm;
if ffqid=111 then ffqdg111=fdgrpgrm;
if ffqid=112 then ffqdg112=fdgrpgrm;
if ffqid=113 then ffqdg113=fdgrpgrm;
if ffqid=114 then ffqdg114=fdgrpgrm;
if ffqid=115 then ffqdg115=fdgrpgrm;
if ffqid=116 then ffqdg116=fdgrpgrm;
if ffqid=117 then ffqdg117=fdgrpgrm;
if ffqid=118 then ffqdg118=fdgrpgrm;
if ffqid=119 then ffqdg119=fdgrpgrm;
if ffqid=120 then ffqdg120=fdgrpgrm;
if ffqid=121 then ffqdg121=fdgrpgrm;
if ffqid=122 then ffqdg122=fdgrpgrm;
if ffqid=123 then ffqdg123=fdgrpgrm;
if ffqid=124 then ffqdg124=fdgrpgrm;
if ffqid=125 then ffqdg125=fdgrpgrm;
if ffqid=126 then ffqdg126=fdgrpgrm;
if ffqid=127 then ffqdg127=fdgrpgrm;
if ffqid=128 then ffqdg128=fdgrpgrm;
if ffqid=129 then ffqdg129=fdgrpgrm;
if ffqid=130 then ffqdg130=fdgrpgrm;
if ffqid=131 then ffqdg131=fdgrpgrm;
if ffqid=132 then ffqdg132=fdgrpgrm;
if ffqid=133 then ffqdg133=fdgrpgrm;
if ffqid=134 then ffqdg134=fdgrpgrm;
if ffqid=135 then ffqdg135=fdgrpgrm;
if ffqid=136 then ffqdg136=fdgrpgrm;
if ffqid=137 then ffqdg137=fdgrpgrm;
if ffqid=138 then ffqdg138=fdgrpgrm;
if ffqid=139 then ffqdg139=fdgrpgrm;
if ffqid=140 then ffqdg140=fdgrpgrm;
if ffqid=141 then ffqdg141=fdgrpgrm;
if ffqid=142 then ffqdg142=fdgrpgrm;
if ffqid=143 then ffqdg143=fdgrpgrm;
if ffqid=144 then ffqdg144=fdgrpgrm;
if ffqid=145 then ffqdg145=fdgrpgrm;
if ffqid=146 then ffqdg146=fdgrpgrm;
if ffqid=147 then ffqdg147=fdgrpgrm;
if ffqid=148 then ffqdg148=fdgrpgrm;
if ffqid=149 then ffqdg149=fdgrpgrm;
if ffqid=150 then ffqdg150=fdgrpgrm;
if ffqid=151 then ffqdg151=fdgrpgrm;
if ffqid=152 then ffqdg152=fdgrpgrm;
if ffqid=153 then ffqdg153=fdgrpgrm;
if ffqid=154 then ffqdg154=fdgrpgrm;
if ffqid=155 then ffqdg155=fdgrpgrm;


if ffqid=18.1 then ffqdg18_1=fdgrpgrm;
if ffqid=33.1 then ffqdg33_1=fdgrpgrm;
if ffqid=61.1 then ffqdg61_1=fdgrpgrm;
if ffqid=61.3 then ffqdg61_3=fdgrpgrm;
if ffqid=61.4 then ffqdg61_4=fdgrpgrm;
if ffqid=63.1 then ffqdg63_1=fdgrpgrm;
if ffqid=68.1 then ffqdg68_1=fdgrpgrm;
if ffqid=76.1 then ffqdg76_1=fdgrpgrm;
if ffqid=76.2 then ffqdg76_2=fdgrpgrm;
if ffqid=81.1 then ffqdg81_1=fdgrpgrm;
if ffqid=109.1 then ffqdg109_1=fdgrpgrm;
if ffqid=115.1 then ffqdg115_1=fdgrpgrm;
if ffqid=126.1 then ffqdg126_1=fdgrpgrm;
if ffqid=137.1 then ffqdg137_1=fdgrpgrm;
if ffqid=139.1 then ffqdg139_1=fdgrpgrm;
if ffqid=156 then ffqdg156=fdgrpgrm;
if ffqid=158 then ffqdg158=fdgrpgrm;
if ffqid=160 then ffqdg160=fdgrpgrm;
if ffqid=161 then ffqdg161=fdgrpgrm;
if ffqid=162 then ffqdg162=fdgrpgrm;
if ffqid=163 then ffqdg163=fdgrpgrm;
if ffqid=175 then ffqdg175=fdgrpgrm;




if ffqid=1 then ffqfd1=fdgrpsrg; /*food group serving*/
if ffqid=2 then ffqfd2=fdgrpsrg;
if ffqid=3 then ffqfd3=fdgrpsrg;
if ffqid=4 then ffqfd4=fdgrpsrg;
if ffqid=5 then ffqfd5=fdgrpsrg;
if ffqid=6 then ffqfd6=fdgrpsrg;
if ffqid=7 then ffqfd7=fdgrpsrg;
if ffqid=8 then ffqfd8=fdgrpsrg;
if ffqid=9 then ffqfd9=fdgrpsrg;
if ffqid=10 then ffqfd10=fdgrpsrg;
if ffqid=11 then ffqfd11=fdgrpsrg;
if ffqid=12 then ffqfd12=fdgrpsrg;
if ffqid=13 then ffqfd13=fdgrpsrg;
if ffqid=14 then ffqfd14=fdgrpsrg;
if ffqid=15 then ffqfd15=fdgrpsrg;
if ffqid=16 then ffqfd16=fdgrpsrg;
if ffqid=16.1 then ffqfd16_1=fdgrpsrg;
if ffqid=16.2 then ffqfd16_2=fdgrpsrg;
if ffqid=16.3 then ffqfd16_3=fdgrpsrg;
if ffqid=16.4 then ffqfd16_4=fdgrpsrg;
if ffqid=17 then ffqfd17=fdgrpsrg;
if ffqid=18 then ffqfd18=fdgrpsrg;
if ffqid=19 then ffqfd19=fdgrpsrg;
if ffqid=20 then ffqfd20=fdgrpsrg;
if ffqid=21 then ffqfd21=fdgrpsrg;
if ffqid=22 then ffqfd22=fdgrpsrg;
if ffqid=23 then ffqfd23=fdgrpsrg;
if ffqid=24 then ffqfd24=fdgrpsrg;
if ffqid=25 then ffqfd25=fdgrpsrg;
if ffqid=26 then ffqfd26=fdgrpsrg;
if ffqid=27 then ffqfd27=fdgrpsrg;
if ffqid=28 then ffqfd28=fdgrpsrg;
if ffqid=29 then ffqfd29=fdgrpsrg;
if ffqid=30 then ffqfd30=fdgrpsrg;
if ffqid=31 then ffqfd31=fdgrpsrg;
if ffqid=32 then ffqfd32=fdgrpsrg;
if ffqid=33 then ffqfd33=fdgrpsrg;
if ffqid=34 then ffqfd34=fdgrpsrg;
if ffqid=35 then ffqfd35=fdgrpsrg;
if ffqid=36 then ffqfd36=fdgrpsrg;
if ffqid=37 then ffqfd37=fdgrpsrg;
if ffqid=38 then ffqfd38=fdgrpsrg;
if ffqid=39 then ffqfd39=fdgrpsrg;
if ffqid=40 then ffqfd40=fdgrpsrg;
if ffqid=41 then ffqfd41=fdgrpsrg;
if ffqid=42 then ffqfd42=fdgrpsrg;
if ffqid=43 then ffqfd43=fdgrpsrg;
if ffqid=44 then ffqfd44=fdgrpsrg;
if ffqid=45 then ffqfd45=fdgrpsrg;
if ffqid=46 then ffqfd46=fdgrpsrg;
if ffqid=47 then ffqfd47=fdgrpsrg;
if ffqid=48 then ffqfd48=fdgrpsrg;
if ffqid=49 then ffqfd49=fdgrpsrg;
if ffqid=50 then ffqfd50=fdgrpsrg;
if ffqid=51 then ffqfd51=fdgrpsrg;
if ffqid=52 then ffqfd52=fdgrpsrg;
if ffqid=53 then ffqfd53=fdgrpsrg;
if ffqid=54 then ffqfd54=fdgrpsrg;
if ffqid=55 then ffqfd55=fdgrpsrg;
if ffqid=56 then ffqfd56=fdgrpsrg;
if ffqid=57 then ffqfd57=fdgrpsrg;
if ffqid=58 then ffqfd58=fdgrpsrg;
if ffqid=59 then ffqfd59=fdgrpsrg;
if ffqid=60 then ffqfd60=fdgrpsrg;
if ffqid=61 then ffqfd61=fdgrpsrg;
if ffqid=62 then ffqfd62=fdgrpsrg;
if ffqid=63 then ffqfd63=fdgrpsrg;
if ffqid=64 then ffqfd64=fdgrpsrg;
if ffqid=65 then ffqfd65=fdgrpsrg;
if ffqid=66 then ffqfd66=fdgrpsrg;
if ffqid=67 then ffqfd67=fdgrpsrg;
if ffqid=68 then ffqfd68=fdgrpsrg;
if ffqid=69 then ffqfd69=fdgrpsrg;
if ffqid=70 then ffqfd70=fdgrpsrg;
if ffqid=71 then ffqfd71=fdgrpsrg;
if ffqid=72 then ffqfd72=fdgrpsrg;
if ffqid=73 then ffqfd73=fdgrpsrg;
if ffqid=74 then ffqfd74=fdgrpsrg;
if ffqid=75 then ffqfd75=fdgrpsrg;
if ffqid=76 then ffqfd76=fdgrpsrg;
if ffqid=77 then ffqfd77=fdgrpsrg;
if ffqid=78 then ffqfd78=fdgrpsrg;
if ffqid=79 then ffqfd79=fdgrpsrg;
if ffqid=80 then ffqfd80=fdgrpsrg;
if ffqid=81 then ffqfd81=fdgrpsrg;
if ffqid=82 then ffqfd82=fdgrpsrg;
if ffqid=83 then ffqfd83=fdgrpsrg;
if ffqid=84 then ffqfd84=fdgrpsrg;
if ffqid=85 then ffqfd85=fdgrpsrg;
if ffqid=86 then ffqfd86=fdgrpsrg;
if ffqid=87 then ffqfd87=fdgrpsrg;
if ffqid=88 then ffqfd88=fdgrpsrg;
if ffqid=89 then ffqfd89=fdgrpsrg;
if ffqid=90 then ffqfd90=fdgrpsrg;
if ffqid=91 then ffqfd91=fdgrpsrg;
if ffqid=92 then ffqfd92=fdgrpsrg;
if ffqid=92.1 then ffqfd92_1=fdgrpsrg;
if ffqid=93 then ffqfd93=fdgrpsrg;
if ffqid=94 then ffqfd94=fdgrpsrg;
if ffqid=95 then ffqfd95=fdgrpsrg;
if ffqid=96 then ffqfd96=fdgrpsrg;
if ffqid=97 then ffqfd97=fdgrpsrg;
if ffqid=98 then ffqfd98=fdgrpsrg;
if ffqid=99 then ffqfd99=fdgrpsrg;
if ffqid=100 then ffqfd100=fdgrpsrg;
if ffqid=101 then ffqfd101=fdgrpsrg;
if ffqid=102 then ffqfd102=fdgrpsrg;
if ffqid=103 then ffqfd103=fdgrpsrg;
if ffqid=104 then ffqfd104=fdgrpsrg;
if ffqid=105 then ffqfd105=fdgrpsrg;
if ffqid=106 then ffqfd106=fdgrpsrg;
if ffqid=107 then ffqfd107=fdgrpsrg;
if ffqid=108 then ffqfd108=fdgrpsrg;
if ffqid=109 then ffqfd109=fdgrpsrg;
if ffqid=110 then ffqfd110=fdgrpsrg;
if ffqid=111 then ffqfd111=fdgrpsrg;
if ffqid=112 then ffqfd112=fdgrpsrg;
if ffqid=113 then ffqfd113=fdgrpsrg;
if ffqid=114 then ffqfd114=fdgrpsrg;
if ffqid=115 then ffqfd115=fdgrpsrg;
if ffqid=116 then ffqfd116=fdgrpsrg;
if ffqid=117 then ffqfd117=fdgrpsrg;
if ffqid=118 then ffqfd118=fdgrpsrg;
if ffqid=119 then ffqfd119=fdgrpsrg;
if ffqid=120 then ffqfd120=fdgrpsrg;
if ffqid=121 then ffqfd121=fdgrpsrg;
if ffqid=122 then ffqfd122=fdgrpsrg;
if ffqid=123 then ffqfd123=fdgrpsrg;
if ffqid=124 then ffqfd124=fdgrpsrg;
if ffqid=125 then ffqfd125=fdgrpsrg;
if ffqid=126 then ffqfd126=fdgrpsrg;
if ffqid=127 then ffqfd127=fdgrpsrg;
if ffqid=128 then ffqfd128=fdgrpsrg;
if ffqid=129 then ffqfd129=fdgrpsrg;
if ffqid=130 then ffqfd130=fdgrpsrg;
if ffqid=131 then ffqfd131=fdgrpsrg;
if ffqid=132 then ffqfd132=fdgrpsrg;
if ffqid=133 then ffqfd133=fdgrpsrg;
if ffqid=134 then ffqfd134=fdgrpsrg;
if ffqid=135 then ffqfd135=fdgrpsrg;
if ffqid=136 then ffqfd136=fdgrpsrg;
if ffqid=137 then ffqfd137=fdgrpsrg;
if ffqid=137 then ffqfd137_1=fdgrpsrg;
if ffqid=138 then ffqfd138=fdgrpsrg;
if ffqid=139 then ffqfd139=fdgrpsrg;
if ffqid=140 then ffqfd140=fdgrpsrg;
if ffqid=141 then ffqfd141=fdgrpsrg;
if ffqid=142 then ffqfd142=fdgrpsrg;
if ffqid=143 then ffqfd143=fdgrpsrg;
if ffqid=144 then ffqfd144=fdgrpsrg;
if ffqid=145 then ffqfd145=fdgrpsrg;
if ffqid=146 then ffqfd146=fdgrpsrg;
if ffqid=147 then ffqfd147=fdgrpsrg;
if ffqid=148 then ffqfd148=fdgrpsrg;
if ffqid=149 then ffqfd149=fdgrpsrg;
if ffqid=150 then ffqfd150=fdgrpsrg;
if ffqid=151 then ffqfd151=fdgrpsrg;
if ffqid=152 then ffqfd152=fdgrpsrg;
if ffqid=152 then ffqfd152_1=fdgrpsrg;
if ffqid=153 then ffqfd153=fdgrpsrg;
if ffqid=154 then ffqfd154=fdgrpsrg;
if ffqid=155 then ffqfd155=fdgrpsrg;

if ffqid=18.1 then ffqfd18_1=fdgrpsrg;
if ffqid=33.1 then ffqfd33_1=fdgrpsrg;
if ffqid=61.1 then ffqfd61_1=fdgrpsrg;
if ffqid=61.3 then ffqfd61_3=fdgrpsrg;
if ffqid=61.4 then ffqfd61_4=fdgrpsrg;
if ffqid=63.1 then ffqfd63_1=fdgrpsrg;
if ffqid=68.1 then ffqfd68_1=fdgrpsrg;
if ffqid=76.1 then ffqfd76_1=fdgrpsrg;
if ffqid=76.2 then ffqfd76_2=fdgrpsrg;
if ffqid=81.1 then ffqfd81_1=fdgrpsrg;
if ffqid=109.1 then ffqfd109_1=fdgrpsrg;
if ffqid=115.1 then ffqfd115_1=fdgrpsrg;
if ffqid=126.1 then ffqfd126_1=fdgrpsrg;
if ffqid=137.1 then ffqfd137_1=fdgrpsrg;
if ffqid=139.1 then ffqfd139_1=fdgrpsrg;
if ffqid=156 then ffqfd156=fdgrpsrg;
if ffqid=158 then ffqfd158=fdgrpsrg;
if ffqid=160 then ffqfd160=fdgrpsrg;
if ffqid=161 then ffqfd161=fdgrpsrg;
if ffqid=162 then ffqfd162=fdgrpsrg;
if ffqid=163 then ffqfd163=fdgrpsrg;
if ffqid=175 then ffqfd175=fdgrpsrg;

drop ffqid fdgrpsrg fdsvgamt;
proc sort;by id wk_day;run;

%let all_ffq = 
			ffqdg1
			ffqdg2
			ffqdg3
			ffqdg4
			ffqdg5
			ffqdg6
			ffqdg7
			ffqdg8
			ffqdg9
			ffqdg10
			ffqdg11
			ffqdg12
			ffqdg13
			ffqdg14
			ffqdg15
			ffqdg16
			ffqdg16_1
			ffqdg16_2
			ffqdg16_3
			ffqdg16_4
			ffqdg17
			ffqdg18
			ffqdg19
			ffqdg20
			ffqdg21
			ffqdg22
			ffqdg23
			ffqdg24
			ffqdg25
			ffqdg26
			ffqdg27
			ffqdg28
			ffqdg29
			ffqdg30
			ffqdg31
			ffqdg32
			ffqdg33
			ffqdg34
			ffqdg35
			ffqdg36
			ffqdg37
			ffqdg38
			ffqdg39
			ffqdg40
			ffqdg41
			ffqdg42
			ffqdg43
			ffqdg44
			ffqdg45
			ffqdg46
			ffqdg47
			ffqdg48
			ffqdg49
			ffqdg50
			ffqdg51
			ffqdg52
			ffqdg53
			ffqdg54
			ffqdg55
			ffqdg56
			ffqdg57
			ffqdg58
			ffqdg59
			ffqdg60
			ffqdg61
			ffqdg62
			ffqdg63
			ffqdg64
			ffqdg65
			ffqdg66
			ffqdg67
			ffqdg68
			ffqdg69
			ffqdg70
			ffqdg71
			ffqdg72
			ffqdg73
			ffqdg74
			ffqdg75
			ffqdg76
			ffqdg77
			ffqdg78
			ffqdg79
			ffqdg80
			ffqdg81
			ffqdg82
			ffqdg83
			ffqdg84
			ffqdg85
			ffqdg86
			ffqdg87
			ffqdg88
			ffqdg89
			ffqdg90
			ffqdg91
			ffqdg92
			ffqdg92_1
			ffqdg93
			ffqdg94
			ffqdg95
			ffqdg96
			ffqdg97
			ffqdg98
			ffqdg99
			ffqdg100
			ffqdg101
			ffqdg102
			ffqdg103
			ffqdg104
			ffqdg105
			ffqdg106
			ffqdg107
			ffqdg108
			ffqdg109
			ffqdg110
			ffqdg111
			ffqdg112
			ffqdg113
			ffqdg114
			ffqdg115
			ffqdg116
			ffqdg117
			ffqdg118
			ffqdg119
			ffqdg120
			ffqdg121
			ffqdg122
			ffqdg123
			ffqdg124
			ffqdg125
			ffqdg126
			ffqdg127
			ffqdg128
			ffqdg129
			ffqdg130
			ffqdg131
			ffqdg132
			ffqdg133
			ffqdg134
			ffqdg135
			ffqdg136
			ffqdg137
			ffqdg138
			ffqdg139
			ffqdg140
			ffqdg141
			ffqdg142
			ffqdg143
			ffqdg144
			ffqdg145
			ffqdg146
			ffqdg147
			ffqdg148
			ffqdg149
			ffqdg150
			ffqdg151
			ffqdg152
			ffqdg153
			ffqdg154
			ffqdg155
			
			
			ffqdg18_1
			ffqdg33_1
			ffqdg61_1
			ffqdg61_3
			ffqdg61_4
			ffqdg63_1
			ffqdg68_1
			ffqdg76_1
			ffqdg76_2
			ffqdg81_1
			ffqdg109_1
			ffqdg115_1
			ffqdg126_1
			ffqdg137_1
			ffqdg139_1
			ffqdg156
			ffqdg158
			ffqdg160
			ffqdg161
			ffqdg162
			ffqdg163
			ffqdg175

			ffqfd1
			ffqfd2
			ffqfd3
			ffqfd4
			ffqfd5
			ffqfd6
			ffqfd7
			ffqfd8
			ffqfd9
			ffqfd10
			ffqfd11
			ffqfd12
			ffqfd13
			ffqfd14
			ffqfd15
			ffqfd16
			ffqfd16_1
			ffqfd16_2
			ffqfd16_3
			ffqfd16_4
			ffqfd17
			ffqfd18
			ffqfd19
			ffqfd20
			ffqfd21
			ffqfd22
			ffqfd23
			ffqfd24
			ffqfd25
			ffqfd26
			ffqfd27
			ffqfd28
			ffqfd29
			ffqfd30
			ffqfd31
			ffqfd32
			ffqfd33
			ffqfd34
			ffqfd35
			ffqfd36
			ffqfd37
			ffqfd38
			ffqfd39
			ffqfd40
			ffqfd41
			ffqfd42
			ffqfd43
			ffqfd44
			ffqfd45
			ffqfd46
			ffqfd47
			ffqfd48
			ffqfd49
			ffqfd50
			ffqfd51
			ffqfd52
			ffqfd53
			ffqfd54
			ffqfd55
			ffqfd56
			ffqfd57
			ffqfd58
			ffqfd59
			ffqfd60
			ffqfd61
			ffqfd62
			ffqfd63
			ffqfd64
			ffqfd65
			ffqfd66
			ffqfd67
			ffqfd68
			ffqfd69
			ffqfd70
			ffqfd71
			ffqfd72
			ffqfd73
			ffqfd74
			ffqfd75
			ffqfd76
			ffqfd77
			ffqfd78
			ffqfd79
			ffqfd80
			ffqfd81
			ffqfd82
			ffqfd83
			ffqfd84
			ffqfd85
			ffqfd86
			ffqfd87
			ffqfd88
			ffqfd89
			ffqfd90
			ffqfd91
			ffqfd92
			ffqfd92_1
			ffqfd93
			ffqfd94
			ffqfd95
			ffqfd96
			ffqfd97
			ffqfd98
			ffqfd99
			ffqfd100
			ffqfd101
			ffqfd102
			ffqfd103
			ffqfd104
			ffqfd105
			ffqfd106
			ffqfd107
			ffqfd108
			ffqfd109
			ffqfd110
			ffqfd111
			ffqfd112
			ffqfd113
			ffqfd114
			ffqfd115
			ffqfd116
			ffqfd117
			ffqfd118
			ffqfd119
			ffqfd120
			ffqfd121
			ffqfd122
			ffqfd123
			ffqfd124
			ffqfd125
			ffqfd126
			ffqfd127
			ffqfd128
			ffqfd129
			ffqfd130
			ffqfd131
			ffqfd132
			ffqfd133
			ffqfd134
			ffqfd135
			ffqfd136
			ffqfd137
			ffqfd138
			ffqfd139
			ffqfd140
			ffqfd141
			ffqfd142
			ffqfd143
			ffqfd144
			ffqfd145
			ffqfd146
			ffqfd147
			ffqfd148
			ffqfd149
			ffqfd150
			ffqfd151
			ffqfd152
			ffqfd153
			ffqfd154
			ffqfd155

			
			ffqfd18_1
			ffqfd33_1
			ffqfd61_1
			ffqfd61_3
			ffqfd61_4
			ffqfd63_1
			ffqfd68_1
			ffqfd76_1
			ffqfd76_2
			ffqfd81_1
			ffqfd109_1
			ffqfd115_1
			ffqfd126_1
			ffqfd137_1
			ffqfd139_1
			ffqfd156
			ffqfd158
			ffqfd160
			ffqfd161
			ffqfd162
			ffqfd163
			ffqfd175
			;

%let all_ffq_sum = /*s=sum*/
			ffqdgs1
			ffqdgs2
			ffqdgs3
			ffqdgs4
			ffqdgs5
			ffqdgs6
			ffqdgs7
			ffqdgs8
			ffqdgs9
			ffqdgs10
			ffqdgs11
			ffqdgs12
			ffqdgs13
			ffqdgs14
			ffqdgs15
			ffqdgs16
			ffqdgs16_1
			ffqdgs16_2
			ffqdgs16_3
			ffqdgs16_4
			ffqdgs17
			ffqdgs18
			ffqdgs19
			ffqdgs20
			ffqdgs21
			ffqdgs22
			ffqdgs23
			ffqdgs24
			ffqdgs25
			ffqdgs26
			ffqdgs27
			ffqdgs28
			ffqdgs29
			ffqdgs30
			ffqdgs31
			ffqdgs32
			ffqdgs33
			ffqdgs34
			ffqdgs35
			ffqdgs36
			ffqdgs37
			ffqdgs38
			ffqdgs39
			ffqdgs40
			ffqdgs41
			ffqdgs42
			ffqdgs43
			ffqdgs44
			ffqdgs45
			ffqdgs46
			ffqdgs47
			ffqdgs48
			ffqdgs49
			ffqdgs50
			ffqdgs51
			ffqdgs52
			ffqdgs53
			ffqdgs54
			ffqdgs55
			ffqdgs56
			ffqdgs57
			ffqdgs58
			ffqdgs59
			ffqdgs60
			ffqdgs61
			ffqdgs62
			ffqdgs63
			ffqdgs64
			ffqdgs65
			ffqdgs66
			ffqdgs67
			ffqdgs68
			ffqdgs69
			ffqdgs70
			ffqdgs71
			ffqdgs72
			ffqdgs73
			ffqdgs74
			ffqdgs75
			ffqdgs76
			ffqdgs77
			ffqdgs78
			ffqdgs79
			ffqdgs80
			ffqdgs81
			ffqdgs82
			ffqdgs83
			ffqdgs84
			ffqdgs85
			ffqdgs86
			ffqdgs87
			ffqdgs88
			ffqdgs89
			ffqdgs90
			ffqdgs91
			ffqdgs92
			ffqdgs92_1
			ffqdgs93
			ffqdgs94
			ffqdgs95
			ffqdgs96
			ffqdgs97
			ffqdgs98
			ffqdgs99
			ffqdgs100
			ffqdgs101
			ffqdgs102
			ffqdgs103
			ffqdgs104
			ffqdgs105
			ffqdgs106
			ffqdgs107
			ffqdgs108
			ffqdgs109
			ffqdgs110
			ffqdgs111
			ffqdgs112
			ffqdgs113
			ffqdgs114
			ffqdgs115
			ffqdgs116
			ffqdgs117
			ffqdgs118
			ffqdgs119
			ffqdgs120
			ffqdgs121
			ffqdgs122
			ffqdgs123
			ffqdgs124
			ffqdgs125
			ffqdgs126
			ffqdgs127
			ffqdgs128
			ffqdgs129
			ffqdgs130
			ffqdgs131
			ffqdgs132
			ffqdgs133
			ffqdgs134
			ffqdgs135
			ffqdgs136
			ffqdgs137
			ffqdgs138
			ffqdgs139
			ffqdgs140
			ffqdgs141
			ffqdgs142
			ffqdgs143
			ffqdgs144
			ffqdgs145
			ffqdgs146
			ffqdgs147
			ffqdgs148
			ffqdgs149
			ffqdgs150
			ffqdgs151
			ffqdgs152
			ffqdgs153
			ffqdgs154
			ffqdgs155
			
			ffqdgs18_1
			ffqdgs33_1
			ffqdgs61_1
			ffqdgs61_3
			ffqdgs61_4
			ffqdgs63_1
			ffqdgs68_1
			ffqdgs76_1
			ffqdgs76_2
			ffqdgs81_1
			ffqdgs109_1
			ffqdgs115_1
			ffqdgs126_1
			ffqdgs137_1
			ffqdgs139_1
			ffqdgs156
			ffqdgs158
			ffqdgs160
			ffqdgs161
			ffqdgs162
			ffqdgs163
			ffqdgs175

			ffqfds1
			ffqfds2
			ffqfds3
			ffqfds4
			ffqfds5
			ffqfds6
			ffqfds7
			ffqfds8
			ffqfds9
			ffqfds10
			ffqfds11
			ffqfds12
			ffqfds13
			ffqfds14
			ffqfds15
			ffqfds16
			ffqfds16_1
			ffqfds16_2
			ffqfds16_3
			ffqfds16_4
			ffqfds17
			ffqfds18
			ffqfds19
			ffqfds20
			ffqfds21
			ffqfds22
			ffqfds23
			ffqfds24
			ffqfds25
			ffqfds26
			ffqfds27
			ffqfds28
			ffqfds29
			ffqfds30
			ffqfds31
			ffqfds32
			ffqfds33
			ffqfds34
			ffqfds35
			ffqfds36
			ffqfds37
			ffqfds38
			ffqfds39
			ffqfds40
			ffqfds41
			ffqfds42
			ffqfds43
			ffqfds44
			ffqfds45
			ffqfds46
			ffqfds47
			ffqfds48
			ffqfds49
			ffqfds50
			ffqfds51
			ffqfds52
			ffqfds53
			ffqfds54
			ffqfds55
			ffqfds56
			ffqfds57
			ffqfds58
			ffqfds59
			ffqfds60
			ffqfds61
			ffqfds62
			ffqfds63
			ffqfds64
			ffqfds65
			ffqfds66
			ffqfds67
			ffqfds68
			ffqfds69
			ffqfds70
			ffqfds71
			ffqfds72
			ffqfds73
			ffqfds74
			ffqfds75
			ffqfds76
			ffqfds77
			ffqfds78
			ffqfds79
			ffqfds80
			ffqfds81
			ffqfds82
			ffqfds83
			ffqfds84
			ffqfds85
			ffqfds86
			ffqfds87
			ffqfds88
			ffqfds89
			ffqfds90
			ffqfds91
			ffqfds92
			ffqfds92_1
			ffqfds93
			ffqfds94
			ffqfds95
			ffqfds96
			ffqfds97
			ffqfds98
			ffqfds99
			ffqfds100
			ffqfds101
			ffqfds102
			ffqfds103
			ffqfds104
			ffqfds105
			ffqfds106
			ffqfds107
			ffqfds108
			ffqfds109
			ffqfds110
			ffqfds111
			ffqfds112
			ffqfds113
			ffqfds114
			ffqfds115
			ffqfds116
			ffqfds117
			ffqfds118
			ffqfds119
			ffqfds120
			ffqfds121
			ffqfds122
			ffqfds123
			ffqfds124
			ffqfds125
			ffqfds126
			ffqfds127
			ffqfds128
			ffqfds129
			ffqfds130
			ffqfds131
			ffqfds132
			ffqfds133
			ffqfds134
			ffqfds135
			ffqfds136
			ffqfds137
			ffqfds138
			ffqfds139
			ffqfds140
			ffqfds141
			ffqfds142
			ffqfds143
			ffqfds144
			ffqfds145
			ffqfds146
			ffqfds147
			ffqfds148
			ffqfds149
			ffqfds150
			ffqfds151
			ffqfds152
			ffqfds153
			ffqfds154
			ffqfds155

			ffqfds18_1
			ffqfds33_1
			ffqfds61_1
			ffqfds61_3
			ffqfds61_4
			ffqfds63_1
			ffqfds68_1
			ffqfds76_1
			ffqfds76_2
			ffqfds81_1
			ffqfds109_1
			ffqfds115_1
			ffqfds126_1
			ffqfds137_1
			ffqfds139_1
			ffqfds156
			ffqfds158
			ffqfds160
			ffqfds161
			ffqfds162
			ffqfds163
			ffqfds175 ;
			

/*Calculate sum of each food code for each person in each day (~ collapse), moving ffqid from long to wide*/
proc means data=merge1_ffq_sum noprint;

			var &all_ffq. ;

			output out=merge1_ffq_short (drop=_type_ _freq_) 
				   sum(&all_ffq.)= &all_ffq_sum.;

			by id wk_day; run;



data dr_to_ffq;
set merge1_ffq_short;


			/*Milk*/
			skim7ddrs	=	ffqfds1	;
			m1or27ddrs	=	ffqfds2	;
			whole7ddrs	=	ffqfds3	;
			soy7ddrs	=	ffqfds4	;
			/*Dairy foods*/
			cream7ddrs	=	ffqfds5	;
			cofwh7ddrs	=	ffqfds6	;
			sherb7ddrs	=	ffqfds7	;
			icecr7ddrs	=	ffqfds8	;
			plyog7ddrs	=	ffqfds9	;
			flyog7ddrs	=	ffqfds10	;
			pbu7ddrs	=	ffqfds11	;
			marg7ddrs	=	ffqfds12	;
			sbu7ddrs	=	ffqfds13	;
			cotch7ddrs	=	ffqfds14	;
			crmch7ddrs	=	ffqfds15	;
			otch7ddrs	=	ffqfds16	;
			chreg7ddrs	=	ffqfds16_1	; /*regular cheese*/
			chlit7ddrs	=	ffqfds16_2	; /*low fat cheese*/
			chnft7ddrs	=	ffqfds16_3	; /*non fat cheese*/
			chnon7ddrs	=	ffqfds16_4	; /*non-dairy cheese, substitutes like almond-based*/

			/*Fruits*/
			rais7ddrs	=	ffqfds17	;
			prune7ddrs	=	ffqfds18	;
			prunj7ddrs	=	ffqfds19	;
			ban7ddrs	=	ffqfds20	;
			cant7ddrs	=	ffqfds21	;
			avo7ddrs	=	ffqfds22	;
			appl7ddrs	=	ffqfds23	;
			aj7ddrs		=	ffqfds24	;
			oran7ddrs	=	ffqfds25	;
			ojca7ddrs	=	ffqfds26	;
			oj7ddrs		=	ffqfds27	;
			grfr7ddrs	=	ffqfds28	;
			othj7ddrs	=	ffqfds29	;
			straw7ddrs	=	ffqfds30	;
			blueb7ddrs	=	ffqfds31	;
			peach7ddrs	=	ffqfds32	;
			apric7ddrs	=	ffqfds33	;

			/*veggie*/
			tom7ddrs	=	ffqfds34	;
			toj7ddrs	=	ffqfds35	;
			tosau7ddrs	=	ffqfds36	;
			salsa7ddrs	=	ffqfds37	;
			sbean7ddrs	=	ffqfds38	;
			bean7ddrs	=	ffqfds39	;
			tofu7ddrs	=	ffqfds40	;/*tofu*/
			peas7ddrs	=	ffqfds41	;
			brocc7ddrs	=	ffqfds42	;
			cauli7ddrs	=	ffqfds43	;
			cabb7ddrs	=	ffqfds44	;
			bruss7ddrs	=	ffqfds45	;
			rcar7ddrs	=	ffqfds46	;
			ccar7ddrs	=	ffqfds47	;
			corn7ddrs	=	ffqfds48	;
			mixv7ddrs	=	ffqfds49	;
			yam7ddrs	=	ffqfds50	;
			osqua7ddrs	=	ffqfds51	;
			eggpl7ddrs	=	ffqfds52	;
			kale7ddrs	=	ffqfds53	;
			cspin7ddrs	=	ffqfds54	;
			rspin7ddrs	=	ffqfds55	;
			ilett7ddrs	=	ffqfds56	;
			rlett7ddrs	=	ffqfds57	;
			cel7ddrs	=	ffqfds58	;
			grpep7ddrs	=	ffqfds59	;
			oniog7ddrs	=	ffqfds60	;
			oniov7ddrs	=	ffqfds61	;

			/*Egg*/
			eggom7ddrs	=	ffqfds62	;
			egg7ddrs	=	ffqfds63	;
			/*Hot dog*/
			dog7ddrs	=	ffqfds64	;
			ctdog7ddrs	=	ffqfds65	;
			/*chicken*/
			chksa7ddrs	=	ffqfds66	;
			chwi7ddrs	=	ffqfds67	;
			chwo7ddrs	=	ffqfds68	;
			/*red/processed Meat*/
			bacon7ddrs	=	ffqfds69	;
			pmsan7ddrs	=	ffqfds70	;
			procm7ddrs	=	ffqfds71	;
			hambl7ddrs	=	ffqfds72	;
			hamb7ddrs	=	ffqfds73	;
			bmix7ddrs	=	ffqfds74	;
			pmain7ddrs	=	ffqfds75	;
			bmain7ddrs	=	ffqfds76	;
			/*Fish*/
			ctuna7ddrs	=	ffqfds77	;
			bfsh7ddrs	=	ffqfds78	;
			shrim7ddrs	=	ffqfds79	;
			dkfsh7ddrs	=	ffqfds80	;
			ofish7ddrs	=	ffqfds81	;
			/*whole grains*/
			cer7ddrs	=	ffqfds82	;
			oat7ddrs	=	ffqfds83	;
			ckcer7ddrs	=	ffqfds84	;
			whbr7ddrs	=	ffqfds85	;
			ryebr7ddrs	=	ffqfds86	;
			dkbr7ddrs	=	ffqfds87	;
			crack7ddrs	=	ffqfds88	;
			/*Muffin*/
			engl7ddrs	=	ffqfds89	;
			muff7ddrs	=	ffqfds90	;
			pcake7ddrs	=	ffqfds91	;
			/*Grains, more*/
			brice7ddrs	=	ffqfds92	;
			wbrice7ddrs	=	ffqfds92_1	;
			wrice7ddrs	=	ffqfds93	;
			pasta7ddrs	=	ffqfds94	;
			tort7ddrs	=	ffqfds95	;
			/*potato*/
			fries7ddrs	=	ffqfds96	;
			pot7ddrs	=	ffqfds97	;
			pchip7ddrs	=	ffqfds98	;
			/*Pizza*/
			pizza7ddrs	=	ffqfds99	;

			/*beverages*/
			lccaf7ddrs	=	ffqfds100	;
			lcnoc7ddrs	=	ffqfds101	;
			cola7ddrs	=	ffqfds102	;
			otsug7ddrs	=	ffqfds103	;
			punch7ddrs	=	ffqfds104	;
			beer7ddrs	=	ffqfds105	;
			lbeer7ddrs	=	ffqfds106	;
			rwine7ddrs	=	ffqfds107	;
			wwine7ddrs	=	ffqfds108	;
			liq7ddrs	=	ffqfds109	;
			h2o7ddrs	=	ffqfds110	;
			dtea7ddrs	=	ffqfds111	;
			tea7ddrs	=	ffqfds112	;
			decaf7ddrs	=	ffqfds113	;
			coff7ddrs	=	ffqfds114	;
			coffdr7ddrs	=	ffqfds115	;
			mchoc7ddrs	=	ffqfds116	;
			dchoc7ddrs	=	ffqfds117	;

			cdyw7ddrs	=	ffqfds118	;
			cdywo7ddrs	=	ffqfds119	;
			coknf7ddrs	=	ffqfds120	;
			cokr7ddrs	=	ffqfds121	;
			cokh7ddrs	=	ffqfds122	;
			donut7ddrs	=	ffqfds123	;
			cakh7ddrs	=	ffqfds124	;
			pieh7ddrs	=	ffqfds125	;
			jam7ddrs	=	ffqfds126	;
			pbut7ddrs	=	ffqfds127	;
			ffpop7ddrs	=	ffqfds128	;
			popc7ddrs	=	ffqfds129	;
			srolf7ddrs	=	ffqfds130	;/*Sweetroll fat free*/
			srolr7ddrs	=	ffqfds131	;/*Sweetroll premade*/
			srolh7ddrs	=	ffqfds132	;/*Sweetroll home made*/
			brbar7ddrs	=	ffqfds133	;
			enbar7ddrs	=	ffqfds134	;
			lcbar7ddrs	=	ffqfds135	;
			pretz7ddrs	=	ffqfds136	;
			pnut7ddrs	=	ffqfds137	;
			*pwnut7ddrs	=	ffqfds137_1	;
			wnut7ddrs	=	ffqfds138	;
			onut7ddrs	=	ffqfds139	;
			oatbr7ddrs	=	ffqfds140	;
			bran7ddrs	=	ffqfds141	;
			chowd7ddrs	=	ffqfds142	;
			ketch7ddrs	=	ffqfds143	;
			splnd7ddrs	=	ffqfds144	;
			otswt7ddrs	=	ffqfds145	;
			ooil7ddrs	=	ffqfds146	;
			lmayo7ddrs	=	ffqfds147	;
			mayo7ddrs	=	ffqfds148	;
			dress7ddrs	=	ffqfds149	; /*dressing regular*/
			dnfat7ddrs	=	ffqfds150	; /*dressing nonfat*/
			dlfat7ddrs	=	ffqfds151	; /*dressing light*/
			doliv7ddrs	=	ffqfds152	; /*dressing olive oil*/
			doveg7ddrs	=	ffqfds153	; /*dressing other veg oils*/
			livb7ddrs	=	ffqfds154	;
			livc7ddrs	=	ffqfds155	;

			prfru7ddrs = ffqfds18_1  ; /*processed fruit (such as apple sauce, canned fruits...)*/
			ofrut7ddrs = ffqfds33_1  ; /*other fruits*/
			pickl7ddrs = ffqfds61_1  ; /*pickled vegetables*/
			ovege7ddrs = ffqfds61_3  ; /*other veg*/
			mushr7ddrs = ffqfds61_4  ; /*mushroom*/
			oeggs7ddrs = ffqfds63_1  ; /*other eggs: e.g., egg white only*/
			opoul7ddrs = ffqfds68_1  ; /*other poultry*/
			broth7ddrs = ffqfds76_1  ; /*broth*/
			oredm7ddrs = ffqfds76_2  ; /*other red meat, such as venison or deer...*/
			oseaf7ddrs = ffqfds81_1  ; /*other sea foods, such as caviar*/
			cockt7ddrs = ffqfds109_1 ; /*cocktails*/
			almil7ddrs = ffqfds115_1 ; /*almond milk*/
			puddi7ddrs = ffqfds126_1 ; /*other sweets including pudding*/
			mixnt7ddrs = ffqfds137_1 ; /*mixed nuts*/
			seeds7ddrs = ffqfds139_1 ; /*other seeds*/
			lards7ddrs = ffqfds156  ; /*lard*/
			vegef7ddrs = ffqfds158  ; /*vegetable oil, margarine for cooking or baking*/
			ingra7ddrs = ffqfds160  ; /*ingredients such as salt*/
			inglc7ddrs = ffqfds161  ; /*specifically low calorie ingredients, such as artificial sweetener*/
			whgrn7ddrs = ffqfds162  ; /*wholegrain as ingredients, such as rye flour*/
			rfgrn7ddrs = ffqfds163  ; /*refined grain as ingredients, such as white flour*/
			ingrb7ddrs = ffqfds175  ; /*also ingredients...they were not used at the end*/



			/*Gram per day*/
			skim7ddrg	=	ffqdgs1	;
			m1or27ddrg	=	ffqdgs2	;
			whole7ddrg	=	ffqdgs3	;
			soy7ddrg	=	ffqdgs4	;
			cream7ddrg	=	ffqdgs5	;
			cofwh7ddrg	=	ffqdgs6	;
			sherb7ddrg	=	ffqdgs7	;
			icecr7ddrg	=	ffqdgs8	;
			plyog7ddrg	=	ffqdgs9	;	/*plain yogurt*/
			flyog7ddrg	=	ffqdgs10	; /*other yogurt*/
			pbu7ddrg	=	ffqdgs11	;
			marg7ddrg	=	ffqdgs12	;
			sbu7ddrg	=	ffqdgs13	; /*salted butter*/
			cotch7ddrg	=	ffqdgs14	;
			crmch7ddrg	=	ffqdgs15	;
			otch7ddrg	=	ffqdgs16	; 
			chreg7ddrg	=	ffqdgs16_1	; /*regular cheese*/
			chlit7ddrg	=	ffqdgs16_2	; /*light cheese*/
			chnft7ddrg	=	ffqdgs16_3	; /*non fat cheese*/
			chnon7ddrg	=	ffqdgs16_4	;
			
			rais7ddrg	=	ffqdgs17	;
			prune7ddrg	=	ffqdgs18	;
			prunj7ddrg	=	ffqdgs19	;
			ban7ddrg	=	ffqdgs20	;
			cant7ddrg	=	ffqdgs21	;
			avo7ddrg	=	ffqdgs22	;
			appl7ddrg	=	ffqdgs23	;
			aj7ddrg		=	ffqdgs24	;
			oran7ddrg	=	ffqdgs25	;
			ojca7ddrg	=	ffqdgs26	;
			oj7ddrg		=	ffqdgs27	;
			grfr7ddrg	=	ffqdgs28	;
			othj7ddrg	=	ffqdgs29	;
			straw7ddrg	=	ffqdgs30	;
			blueb7ddrg	=	ffqdgs31	;
			peach7ddrg	=	ffqdgs32	;
			apric7ddrg	=	ffqdgs33	;
			tom7ddrg	=	ffqdgs34	;
			toj7ddrg	=	ffqdgs35	;
			tosau7ddrg	=	ffqdgs36	;
			salsa7ddrg	=	ffqdgs37	;
			sbean7ddrg	=	ffqdgs38	;
			bean7ddrg	=	ffqdgs39	;
			tofu7ddrg	=	ffqdgs40	;
			peas7ddrg	=	ffqdgs41	;
			brocc7ddrg	=	ffqdgs42	;
			cauli7ddrg	=	ffqdgs43	;
			cabb7ddrg	=	ffqdgs44	;
			bruss7ddrg	=	ffqdgs45	;
			rcar7ddrg	=	ffqdgs46	;
			ccar7ddrg	=	ffqdgs47	;
			corn7ddrg	=	ffqdgs48	;
			mixv7ddrg	=	ffqdgs49	;
			yam7ddrg	=	ffqdgs50	;
			osqua7ddrg	=	ffqdgs51	;
			eggpl7ddrg	=	ffqdgs52	;
			kale7ddrg	=	ffqdgs53	;
			cspin7ddrg	=	ffqdgs54	;
			rspin7ddrg	=	ffqdgs55	;
			ilett7ddrg	=	ffqdgs56	;
			rlett7ddrg	=	ffqdgs57	;
			cel7ddrg	=	ffqdgs58	;
			grpep7ddrg	=	ffqdgs59	;
			oniog7ddrg	=	ffqdgs60	;
			oniov7ddrg	=	ffqdgs61	;
			eggom7ddrg	=	ffqdgs62	;
			egg7ddrg	=	ffqdgs63	;
			dog7ddrg	=	ffqdgs64	;
			ctdog7ddrg	=	ffqdgs65	;
			chksa7ddrg	=	ffqdgs66	;
			chwi7ddrg	=	ffqdgs67	;
			chwo7ddrg	=	ffqdgs68	;
			bacon7ddrg	=	ffqdgs69	;
			pmsan7ddrg	=	ffqdgs70	;
			procm7ddrg	=	ffqdgs71	;
			hambl7ddrg	=	ffqdgs72	;
			hamb7ddrg	=	ffqdgs73	;
			bmix7ddrg	=	ffqdgs74	;
			pmain7ddrg	=	ffqdgs75	;
			bmain7ddrg	=	ffqdgs76	;
			ctuna7ddrg	=	ffqdgs77	;
			bfsh7ddrg	=	ffqdgs78	;
			shrim7ddrg	=	ffqdgs79	;
			dkfsh7ddrg	=	ffqdgs80	;
			ofish7ddrg	=	ffqdgs81	;
			cer7ddrg	=	ffqdgs82	;
			oat7ddrg	=	ffqdgs83	;
			ckcer7ddrg	=	ffqdgs84	;
			whbr7ddrg	=	ffqdgs85	;
			ryebr7ddrg	=	ffqdgs86	;
			dkbr7ddrg	=	ffqdgs87	;
			crack7ddrg	=	ffqdgs88	;
			engl7ddrg	=	ffqdgs89	;
			muff7ddrg	=	ffqdgs90	;
			pcake7ddrg	=	ffqdgs91	;
			brice7ddrg	=	ffqdgs92	;
			wbrice7ddrg	=	ffqdgs92_1	;
			wrice7ddrg	=	ffqdgs93	;
			pasta7ddrg	=	ffqdgs94	;
			tort7ddrg	=	ffqdgs95	;
			fries7ddrg	=	ffqdgs96	;
			pot7ddrg	=	ffqdgs97	;
			pchip7ddrg	=	ffqdgs98	;
			pizza7ddrg	=	ffqdgs99	;
			lccaf7ddrg	=	ffqdgs100	;
			lcnoc7ddrg	=	ffqdgs101	;
			cola7ddrg	=	ffqdgs102	;
			otsug7ddrg	=	ffqdgs103	;
			punch7ddrg	=	ffqdgs104	;
			beer7ddrg	=	ffqdgs105	;
			lbeer7ddrg	=	ffqdgs106	;
			rwine7ddrg	=	ffqdgs107	;
			wwine7ddrg	=	ffqdgs108	;
			liq7ddrg	=	ffqdgs109	;
			h2o7ddrg	=	ffqdgs110	;
			dtea7ddrg	=	ffqdgs111	;
			tea7ddrg	=	ffqdgs112	;
			decaf7ddrg	=	ffqdgs113	;
			coff7ddrg	=	ffqdgs114	;
			coffdr7ddrg	=	ffqdgs115	;
			mchoc7ddrg	=	ffqdgs116	;
			dchoc7ddrg	=	ffqdgs117	;
			cdyw7ddrg	=	ffqdgs118	;
			cdywo7ddrg	=	ffqdgs119	;
			coknf7ddrg	=	ffqdgs120	;
			cokr7ddrg	=	ffqdgs121	;
			cokh7ddrg	=	ffqdgs122	;
			donut7ddrg	=	ffqdgs123	;
			cakh7ddrg	=	ffqdgs124	;
			pieh7ddrg	=	ffqdgs125	;
			jam7ddrg	=	ffqdgs126	;
			pbut7ddrg	=	ffqdgs127	;
			ffpop7ddrg	=	ffqdgs128	;
			popc7ddrg	=	ffqdgs129	;
			srolf7ddrg	=	ffqdgs130	;
			srolr7ddrg	=	ffqdgs131	;
			srolh7ddrg	=	ffqdgs132	;
			brbar7ddrg	=	ffqdgs133	;
			enbar7ddrg	=	ffqdgs134	;
			lcbar7ddrg	=	ffqdgs135	;
			pretz7ddrg	=	ffqdgs136	;
			pnut7ddrg	=	ffqdgs137	;
			*pwnut7ddrg	=	ffqdgs137_1	;
			wnut7ddrg	=	ffqdgs138	;
			onut7ddrg	=	ffqdgs139	;
			oatbr7ddrg	=	ffqdgs140	;
			bran7ddrg	=	ffqdgs141	;
			chowd7ddrg	=	ffqdgs142	;
			ketch7ddrg	=	ffqdgs143	;
			splnd7ddrg	=	ffqdgs144	;
			otswt7ddrg	=	ffqdgs145	;
			ooil7ddrg	=	ffqdgs146	;
			lmayo7ddrg	=	ffqdgs147	;
			mayo7ddrg	=	ffqdgs148	;
			dress7ddrg	=	ffqdgs149	;
			dnfat7ddrg	=	ffqdgs150	;
			dlfat7ddrg	=	ffqdgs151	;
			doliv7ddrg	=	ffqdgs152	;
			doveg7ddrg	=	ffqdgs153	;
			livb7ddrg	=	ffqdgs154	;
			livc7ddrg	=	ffqdgs155	;
			
			prfru7ddrg	=	ffqdgs18_1  ;
			ofrut7ddrg	=	ffqdgs33_1  ;
			pickl7ddrg	=	ffqdgs61_1  ;
			ovege7ddrg	=	ffqdgs61_3  ;
			mushr7ddrg	=	ffqdgs61_4  ;
			oeggs7ddrg	=	ffqdgs63_1  ;
			opoul7ddrg	=	ffqdgs68_1  ;
			broth7ddrg	=	ffqdgs76_1  ;
			oredm7ddrg	=	ffqdgs76_2  ;
			oseaf7ddrg	=	ffqdgs81_1  ;
			cockt7ddrg	=	ffqdgs109_1 ;
			almil7ddrg	=	ffqdgs115_1 ;
			puddi7ddrg	=	ffqdgs126_1 ;
			mixnt7ddrg	=	ffqdgs137_1 ;
			seeds7ddrg	=	ffqdgs139_1 ;
			lards7ddrg	=	ffqdgs156  ;
			vegef7ddrg	=	ffqdgs158  ;
			ingra7ddrg	=	ffqdgs160  ;
			inglc7ddrg	=	ffqdgs161  ;
			whgrn7ddrg	=	ffqdgs162  ;
			rfgrn7ddrg	=	ffqdgs163  ;
			ingrb7ddrg	=	ffqdgs175  ;


			afat7ddrg=sum (0, ffqdgs2*0.0149999996647239, /*milk (reduced/whole)*/
								ffqdgs3*0.0320000015199184,
								ffqdgs5*0.196400001645088, /*cream*/
								ffqdgs7*0.0136666670441628, /*sherbert or yogurt*/
								ffqdgs8*0.0320000015199184, /*ice-cream*/
								ffqdgs9*0.0149999996647239, /*yogurt*/
								ffqdgs10*0.00650000013411045,
								ffqdgs11*0.409999996423721,
								ffqdgs14*0.0186666660010815,
								ffqdgs15*0.193333327770233,
								ffqdgs16*0.202999994158745,
								ffqdgs16_1*0.289000004529953,
								ffqdgs16_2*0.114500001072884,
								ffqdgs16_3*0.00999999977648258,
								/*ffqdgs61_2*0.0160000007599592,*/ /*gravy, sorted to 49: other veg*/
								ffqdgs62*0.0860000029206276,
								ffqdgs63*0.0474999994039536,
								ffqdgs64*0.277999997138977,
								ffqdgs65*0.10249999910593,
								ffqdgs66*0.00600000005215406,
								ffqdgs67*0.0877500027418137,
								ffqdgs68*0.0716666653752327,
								ffqdgs69*0.706499993801117,
								ffqdgs70*0.24600000679493,
								ffqdgs71*0.216999992728233,
								ffqdgs72*0.150000005960464,
								ffqdgs73*0.125750005245209,
								ffqdgs74*0.0515000000596046,
								ffqdgs75*0.129999995231628,
								ffqdgs76*0.141749992966652,
								ffqdgs76_2*0.0256666671484709,
								ffqdgs77*0.0379999987781048,
								ffqdgs79*0.0140000004321337,
								ffqdgs80*0.0689999982714653,
								ffqdgs81*0.0211428571492434,
								ffqdgs81_1*0.0149999996647239,
								ffqdgs85*0.00800000037997961,
								ffqdgs87*0.00800000037997961,
								ffqdgs88*0.00600000005215406,
								ffqdgs91*0.0154999997466803,
								ffqdgs94*0.0270000007003546,
								ffqdgs97*0.00749999983236194,
								ffqdgs99*0.063000001013279,
								ffqdgs104*0.00499999988824129,
								ffqdgs115*0.0219999998807907,
								ffqdgs116*0.028999999165535,
								ffqdgs117*0.0149999996647239,
								ffqdgs122*0.00800000037997961,
								ffqdgs131*0.0179999992251396,
								ffqdgs135*0.0189999993890524,
								ffqdgs142*0.00833333376795053,
								ffqdgs148*0.0189999993890524,
								ffqdgs151*0.00700000021606684,
								ffqdgs154*0.0469999983906746,
								ffqdgs155*0.0649999976158142,
								ffqdgs156*0.999000012874603,
								ffqdgs160*0.0166666675359011,
								ffqdgs163*0.00566666666418314 	);



			 dfat7ddrg=sum (0, ffqdgs2*0.0149999996647239,
								ffqdgs3*0.0320000015199184,
								ffqdgs5*0.196400001645088,
								ffqdgs7*0.0120000001043081,
								ffqdgs8*0.031199999153614,
								ffqdgs9*0.0149999996647239,
								ffqdgs10*0.00650000013411045,
								ffqdgs11*0.409999996423721,
								ffqdgs14*0.0186666660010815,
								ffqdgs15*0.193333327770233,
								ffqdgs16*0.200000002980232,
								ffqdgs16_1*0.289000004529953,
								ffqdgs16_2*0.114500001072884,
								ffqdgs16_3*0.00999999977648258,
								/*ffqdgs61_2*0.00600000005215406,*/
								ffqdgs73*0.0199999995529652,
								ffqdgs74*0.0219999998807907,
								ffqdgs85*0.00800000037997961,
								ffqdgs87*0.00185714289546013,
								ffqdgs88*0.00600000005215406,
								ffqdgs91*0.00800000037997961,
								ffqdgs94*0.0270000007003546,
								ffqdgs97*0.00749999983236194,
								ffqdgs99*0.063000001013279,
								ffqdgs104*0.00499999988824129,
								ffqdgs115*0.0219999998807907,
								ffqdgs116*0.028999999165535,
								ffqdgs117*0.0149999996647239,
								ffqdgs131*0.00300000002607703,
								ffqdgs135*0.0189999993890524,
								ffqdgs142*0.00800000037997961,
								ffqdgs151*0.00300000002607703,
								ffqdgs160*0.0133333336561918,
								ffqdgs163*0.00566666666418314	);




			dprot7ddrg=sum (0, ffqdgs1*0.034000001847744,
								ffqdgs2*0.033500000834465,
								ffqdgs3*0.0320000015199184,
								ffqdgs5*0.0201999992132187,
								ffqdgs7*0.0203333329409361,
								ffqdgs8*0.0313999988138676,
								ffqdgs9*0.0520000010728836,
								ffqdgs10*0.0439999997615814,
								ffqdgs11*0.0209999997168779,
								ffqdgs14*0.112666666507721,
								ffqdgs15*0.102333329617977,
								ffqdgs16*0.0020000000949949,
								ffqdgs16_1*0.21733333170414,
								ffqdgs16_2*0.243499994277954,
								ffqdgs16_3*0.210999995470047,
								/*ffqdgs61_2*0.00100000004749745,*/
								ffqdgs65*0.00350000010803342,
								ffqdgs73*0.0109999999403954,
								ffqdgs74*0.0230000000447035,
								ffqdgs85*0.0020000000949949,
								ffqdgs87*0.00228571426123381,
								ffqdgs88*0.00516666658222675,
								ffqdgs89*0.0007999999797903,
								ffqdgs91*0.0120000001043081,
								ffqdgs94*0.0115000000223517,
								ffqdgs97*0.00300000002607703,
								ffqdgs98*0.0020000000949949,
								ffqdgs99*0.0860000029206276,
								ffqdgs104*0.00824999995529652,
								ffqdgs115*0.0225000008940697,
								ffqdgs116*0.0395000018179417,
								ffqdgs117*0.0160000007599592,
								ffqdgs121*0.0007999999797903,
								ffqdgs125*0.000500000023748726,
								ffqdgs129*0.00100000004749745,
								ffqdgs131*0.0020000000949949,
								ffqdgs133*0.00300000002607703,
								ffqdgs134*0.00300000002607703,
								ffqdgs135*0.034000001847744,
								ffqdgs142*0.00733333313837647,
								ffqdgs151*0.0020000000949949,
								ffqdgs160*0.117833331227303,
								ffqdgs163*0.00966666638851166 );

			 jcesug7ddrg=sum (0,ffqdgs7*0.00100000004749745,
								ffqdgs8*0.000199999994947575,
								ffqdgs19*0.164000004529953,
								ffqdgs24*0.096000000834465,
								ffqdgs26*0.0829999968409538,
								ffqdgs27*0.0839999988675117,
								ffqdgs28*0.0740000009536743,
								ffqdgs29*0.0423749983310699,
								ffqdgs32*0.0480000004172325,
								ffqdgs35*0.0320000015199184,
								ffqdgs41*0.00300000002607703,
								ffqdgs47*0.0410000011324883,
								ffqdgs58*0.0149999996647239,
								ffqdgs104*0.00724999979138374,
								ffqdgs108*0.00600000005215406,
								ffqdgs151*0.00100000004749745,
								ffqdgs153*0.000250000011874363 );


			array allvar {*} 
			/*serving*/
			prfru7ddrs ofrut7ddrs pickl7ddrs ovege7ddrs mushr7ddrs oeggs7ddrs opoul7ddrs broth7ddrs oredm7ddrs oseaf7ddrs cockt7ddrs almil7ddrs puddi7ddrs mixnt7ddrs seeds7ddrs lards7ddrs vegef7ddrs ingra7ddrs inglc7ddrs whgrn7ddrs rfgrn7ddrs ingrb7ddrs
			tort7ddrs oatbr7ddrs bran7ddrs popc7ddrs ffpop7ddrs 
			skim7ddrs m1or27ddrs whole7ddrs soy7ddrs cream7ddrs cofwh7ddrs sherb7ddrs icecr7ddrs plyog7ddrs flyog7ddrs     
			pbu7ddrs marg7ddrs sbu7ddrs cotch7ddrs crmch7ddrs otch7ddrs chreg7ddrs chlit7ddrs chnft7ddrs chnon7ddrs rais7ddrs prune7ddrs 
			prunj7ddrs ban7ddrs cant7ddrs avo7ddrs appl7ddrs aj7ddrs oran7ddrs ojca7ddrs oj7ddrs grfr7ddrs othj7ddrs straw7ddrs          
			blueb7ddrs peach7ddrs apric7ddrs tom7ddrs toj7ddrs tosau7ddrs salsa7ddrs sbean7ddrs bean7ddrs tofu7ddrs peas7ddrs brocc7ddrs 
			cauli7ddrs cabb7ddrs bruss7ddrs rcar7ddrs ccar7ddrs corn7ddrs mixv7ddrs yam7ddrs osqua7ddrs eggpl7ddrs kale7ddrs cspin7ddrs  
			rspin7ddrs ilett7ddrs rlett7ddrs cel7ddrs grpep7ddrs oniog7ddrs oniov7ddrs eggom7ddrs egg7ddrs dog7ddrs ctdog7ddrs chksa7ddrs
			chwi7ddrs chwo7ddrs bacon7ddrs pmsan7ddrs procm7ddrs hambl7ddrs hamb7ddrs bmix7ddrs pmain7ddrs bmain7ddrs ctuna7ddrs         
			bfsh7ddrs shrim7ddrs dkfsh7ddrs ofish7ddrs 
			cer7ddrs oat7ddrs ckcer7ddrs whbr7ddrs ryebr7ddrs dkbr7ddrs crack7ddrs brice7ddrs wbrice7ddrs wrice7ddrs
			engl7ddrs muff7ddrs pcake7ddrs  pasta7ddrs tort7ddrs fries7ddrs pot7ddrs pchip7ddrs pizza7ddrs        
			lccaf7ddrs lcnoc7ddrs cola7ddrs otsug7ddrs punch7ddrs beer7ddrs lbeer7ddrs rwine7ddrs wwine7ddrs liq7ddrs h2o7ddrs dtea7ddrs 
			tea7ddrs decaf7ddrs coff7ddrs coffdr7ddrs mchoc7ddrs dchoc7ddrs cdyw7ddrs cdywo7ddrs coknf7ddrs cokr7ddrs cokh7ddrs          
			donut7ddrs cakh7ddrs pieh7ddrs jam7ddrs pbut7ddrs ffpop7ddrs popc7ddrs srolf7ddrs srolr7ddrs srolh7ddrs brbar7ddrs enbar7ddrs lcbar7ddrs
			pretz7ddrs pnut7ddrs wnut7ddrs onut7ddrs oatbr7ddrs bran7ddrs chowd7ddrs ketch7ddrs splnd7ddrs otswt7ddrs         
			ooil7ddrs lmayo7ddrs mayo7ddrs dress7ddrs dnfat7ddrs dlfat7ddrs doliv7ddrs doveg7ddrs livb7ddrs livc7ddrs


			/*gram*/
			prfru7ddrg ofrut7ddrg pickl7ddrg ovege7ddrg mushr7ddrg oeggs7ddrg opoul7ddrg broth7ddrg oredm7ddrg oseaf7ddrg cockt7ddrg almil7ddrg puddi7ddrg mixnt7ddrg seeds7ddrg lards7ddrg vegef7ddrg ingra7ddrg inglc7ddrg whgrn7ddrg rfgrn7ddrg ingrb7ddrg
			tort7ddrg oatbr7ddrg bran7ddrg popc7ddrg ffpop7ddrg 
			skim7ddrg m1or27ddrg whole7ddrg soy7ddrg cream7ddrg cofwh7ddrg sherb7ddrg icecr7ddrg plyog7ddrg flyog7ddrg     
			pbu7ddrg marg7ddrg sbu7ddrg cotch7ddrg crmch7ddrg otch7ddrg chreg7ddrg chlit7ddrg chnft7ddrg chnon7ddrg rais7ddrg prune7ddrg 
			prunj7ddrg ban7ddrg cant7ddrg avo7ddrg appl7ddrg aj7ddrg oran7ddrg ojca7ddrg oj7ddrg grfr7ddrg othj7ddrg straw7ddrg          
			blueb7ddrg peach7ddrg apric7ddrg tom7ddrg toj7ddrg tosau7ddrg salsa7ddrg sbean7ddrg bean7ddrg tofu7ddrg peas7ddrg brocc7ddrg 
			cauli7ddrg cabb7ddrg bruss7ddrg rcar7ddrg ccar7ddrg corn7ddrg mixv7ddrg yam7ddrg osqua7ddrg eggpl7ddrg kale7ddrg cspin7ddrg  
			rspin7ddrg ilett7ddrg rlett7ddrg cel7ddrg grpep7ddrg oniog7ddrg oniov7ddrg eggom7ddrg egg7ddrg dog7ddrg ctdog7ddrg chksa7ddrg
			chwi7ddrg chwo7ddrg bacon7ddrg pmsan7ddrg procm7ddrg hambl7ddrg hamb7ddrg bmix7ddrg pmain7ddrg bmain7ddrg ctuna7ddrg         
			bfsh7ddrg shrim7ddrg dkfsh7ddrg ofish7ddrg 
			cer7ddrg oat7ddrg ckcer7ddrg whbr7ddrg ryebr7ddrg dkbr7ddrg crack7ddrg  brice7ddrg wbrice7ddrg  wrice7ddrg
			engl7ddrg muff7ddrg pcake7ddrg  pasta7ddrg tort7ddrg fries7ddrg pot7ddrg pchip7ddrg pizza7ddrg        
			lccaf7ddrg lcnoc7ddrg cola7ddrg otsug7ddrg punch7ddrg beer7ddrg lbeer7ddrg rwine7ddrg wwine7ddrg liq7ddrg h2o7ddrg dtea7ddrg 
			tea7ddrg decaf7ddrg coff7ddrg coffdr7ddrg mchoc7ddrg dchoc7ddrg cdyw7ddrg cdywo7ddrg coknf7ddrg cokr7ddrg cokh7ddrg          
			donut7ddrg cakh7ddrg pieh7ddrg jam7ddrg pbut7ddrg ffpop7ddrg popc7ddrg srolf7ddrg srolr7ddrg srolh7ddrg brbar7ddrg enbar7ddrg lcbar7ddrg
			pretz7ddrg pnut7ddrg wnut7ddrg onut7ddrg oatbr7ddrg bran7ddrg chowd7ddrg ketch7ddrg splnd7ddrg otswt7ddrg         
			ooil7ddrg lmayo7ddrg mayo7ddrg dress7ddrg dnfat7ddrg dlfat7ddrg doliv7ddrg doveg7ddrg livb7ddrg livc7ddrg

			dprot7ddrg dfat7ddrg afat7ddrg jcesug7ddrg;

			do i=1 to dim(allvar);
			    if allvar{i}=. then allvar{i}=0;
			end;


 /*******************************************************************************/
/********** Food groups needed for PHDI ******************************************/			 

			 wholegrn7ddrg	= sum(0, cer7ddrg, ckcer7ddrg,oat7ddrg,
									 ryebr7ddrg, dkbr7ddrg,tort7ddrg,
									 oatbr7ddrg,bran7ddrg,popc7ddrg,
									 ffpop7ddrg,brice7ddrg,wbrice7ddrg/2 /*mixed brown and white*/,
									 whgrn7ddrg /*other whole grain as flour*/	);

			 stch7ddrg		= sum(0, fries7ddrg,pot7ddrg,pchip7ddrg);
			
		     vegt7ddrg		= sum(0,tom7ddrg,toj7ddrg,tosau7ddrg,salsa7ddrg,
									sbean7ddrg, peas7ddrg, brocc7ddrg,cauli7ddrg,cabb7ddrg,bruss7ddrg,
									rcar7ddrg,ccar7ddrg,corn7ddrg,mixv7ddrg,
									yam7ddrg, osqua7ddrg,eggpl7ddrg,kale7ddrg, 
									cspin7ddrg,rspin7ddrg,ilett7ddrg,rlett7ddrg,
									cel7ddrg, grpep7ddrg,/*oniog7ddrg,*/oniov7ddrg, 
									pickl7ddrg, ovege7ddrg, mushr7ddrg);

			 fruit7ddrg		= sum(0,rais7ddrg, prune7ddrg,ban7ddrg,cant7ddrg,avo7ddrg,appl7ddrg,
									 oran7ddrg,grfr7ddrg, straw7ddrg,blueb7ddrg,peach7ddrg,apric7ddrg,
									 prfru7ddrg,ofrut7ddrg); 

			 
			 rpmeat7ddrg	= sum(0,dog7ddrg,ctdog7ddrg,bacon7ddrg,pmsan7ddrg,procm7ddrg,
									hambl7ddrg,hamb7ddrg,
									bmix7ddrg, pmain7ddrg,bmain7ddrg,
									oredm7ddrg);

			 plt7ddrg		= sum(0,chksa7ddrg,chwi7ddrg,chwo7ddrg, opoul7ddrg);

			 egg7ddrg		= sum(0,eggom7ddrg,egg7ddrg,oeggs7ddrg);

			 fish7ddrg		= sum(0,ctuna7ddrg,bfsh7ddrg,shrim7ddrg,dkfsh7ddrg,ofish7ddrg, oseaf7ddrg);  

			 nonsoylegume7ddrg=sum(0,bean7ddrg);

			 soyfood7ddrg	= sum(0,soy7ddrg, tofu7ddrg);

			 nuts7ddrg		= sum(0, pbut7ddrg, pnut7ddrg, /*pwnut7ddrg,*/ wnut7ddrg,onut7ddrg,mixnt7ddrg, seeds7ddrg); 
						 
/*******************************************************************************/
/****** food groups for PDI, uPDI and hPDI  **************************************/

			 wholegrn7ddrs	= sum(0, cer7ddrs, ckcer7ddrs,oat7ddrs,
									 ryebr7ddrs, dkbr7ddrs,tort7ddrs,
									 oatbr7ddrs,bran7ddrs,popc7ddrs,
									 ffpop7ddrs,brice7ddrs,wbrice7ddrs/2 /*mixed brown and white*/,
									 whgrn7ddrs /*other whole grain as flour*/	);

		     refinegrn7ddrs = sum(0, whbr7ddrs, pasta7ddrs, wrice7ddrs, wbrice7ddrs/2, 
									crack7ddrs, engl7ddrs, muff7ddrs, pcake7ddrs, pretz7ddrs,rfgrn7ddrs); 

			 vegt7ddrs		= sum(0,tom7ddrs,toj7ddrs,tosau7ddrs,salsa7ddrs,
									sbean7ddrs, peas7ddrs, brocc7ddrs,cauli7ddrs,cabb7ddrs,bruss7ddrs,
									rcar7ddrs,ccar7ddrs,corn7ddrs,mixv7ddrs,
									yam7ddrs, osqua7ddrs,eggpl7ddrs,kale7ddrs, 
									cspin7ddrs,rspin7ddrs,ilett7ddrs,rlett7ddrs,
									cel7ddrs, grpep7ddrs,/*oniog7ddrs,*/oniov7ddrs, 
									pickl7ddrs, ovege7ddrs, mushr7ddrs);

 			 lfveg7ddrs    	= sum(0,cspin7ddrs, rspin7ddrs, ilett7ddrs, rlett7ddrs);
		     cruveg7ddrs   	= sum(0,brocc7ddrs, cauli7ddrs, bruss7ddrs, kale7ddrs,cabb7ddrs );

			 fruit7ddrs		= sum(0,rais7ddrs, prune7ddrs,ban7ddrs,cant7ddrs,avo7ddrs,appl7ddrs,
									oran7ddrs, grfr7ddrs,straw7ddrs,blueb7ddrs,peach7ddrs,apric7ddrs,
									prfru7ddrs, ofrut7ddrs); 


			 fruitj7ddrs	= sum(0,prunj7ddrs,aj7ddrs,ojca7ddrs,oj7ddrs,grfr7ddrs,othj7ddrs); 

		     legume7ddrs	= sum(0,soy7ddrs, sbean7ddrs, bean7ddrs, peas7ddrs, tofu7ddrs);

			 pot7ddrs		= sum(0,fries7ddrs,pot7ddrs,pchip7ddrs);  

			

			 newotch7ddrs	= sum(0,otch7ddrs, chreg7ddrs, chlit7ddrs, chnft7ddrs);
			 newdress7ddrs	= sum(0,dress7ddrs, dnfat7ddrs, dlfat7ddrs, doliv7ddrs, doveg7ddrs);

		 	 dairy7ddrs		= sum(0,skim7ddrs,m1or27ddrs,whole7ddrs,
									cream7ddrs,sherb7ddrs,icecr7ddrs,
									plyog7ddrs,flyog7ddrs,
									pbu7ddrs,sbu7ddrs,cotch7ddrs,crmch7ddrs,newotch7ddrs);

		 	 fish7ddrs		= sum(0,ctuna7ddrs,bfsh7ddrs,shrim7ddrs,dkfsh7ddrs,ofish7ddrs);  

			 meat7ddrs   	= sum(0,dog7ddrs,ctdog7ddrs,chksa7ddrs,chwi7ddrs,chwo7ddrs,
									bacon7ddrs,pmsan7ddrs,procm7ddrs,
									hambl7ddrs,hamb7ddrs,
									bmix7ddrs,pmain7ddrs,bmain7ddrs,
									livb7ddrs,livc7ddrs,
		                     		opoul7ddrs,oredm7ddrs);

			 redproc7ddrs 	= sum(0,procm7ddrs, bacon7ddrs, dog7ddrs, pmsan7ddrs, hambl7ddrs,hamb7ddrs, 
									bmix7ddrs, bmain7ddrs, pmain7ddrs, oredm7ddrs);

			 poult7ddrs    	= sum(0,chwi7ddrs, chwo7ddrs,ctdog7ddrs,chksa7ddrs, opoul7ddrs);
			 egg7ddrs		= sum(0,eggom7ddrs,egg7ddrs,oeggs7ddrs);

			 but7ddrs       = sum(0,pbu7ddrs,sbu7ddrs);

			 nuts7ddrs		= sum(0, pbut7ddrs, pnut7ddrs,wnut7ddrs,onut7ddrs,mixnt7ddrs, seeds7ddrs); 

			 sweet7ddrs		= sum(0,mchoc7ddrs,dchoc7ddrs,
									cdyw7ddrs,cdywo7ddrs, 
									coknf7ddrs,cokr7ddrs,cokh7ddrs,
									donut7ddrs,cakh7ddrs,pieh7ddrs,jam7ddrs,
									srolf7ddrs, srolr7ddrs,srolh7ddrs, puddi7ddrs);

			 ssb7ddrs		=sum(0,cola7ddrs,otsug7ddrs,punch7ddrs); 

			 cofftea7ddrs	=sum(0,dtea7ddrs,tea7ddrs,decaf7ddrs,coff7ddrs,coffdr7ddrs); 

		    
			 miscmeat7ddrs	= sum(0,pizza7ddrs,chowd7ddrs,lmayo7ddrs,mayo7ddrs);

			 vegoil7ddrs	= sum(0, ooil7ddrs,doliv7ddrs,doveg7ddrs,vegef7ddrs/2);  

/*******************************************************************************/
/************** Other food groups needed for AHEI ******************************/
		     
		     nutleg7ddrs 	=legume7ddrs+nuts7ddrs;

		     ssbfrt7ddrs	= ssb7ddrs + fruitj7ddrs;

		     alc7ddrs		= sum(0,beer7ddrs,lbeer7ddrs,rwine7ddrs,wwine7ddrs,liq7ddrs, cockt7ddrs) ;



		   
		     /****** Other food groups needed for aMed ******/
		     fruit_j7ddrs	= fruit7ddrs+fruitj7ddrs;


		     /****** Other food groups needed for DASH ******/
			 highdai7ddrs  	= sum(0,whole7ddrs, 
									cream7ddrs, icecr7ddrs, crmch7ddrs, 
									otch7ddrs,cotch7ddrs,chreg7ddrs);

			 lfdairy7ddrs	= sum(0,skim7ddrs,m1or27ddrs,
									plyog7ddrs,flyog7ddrs,
									chlit7ddrs,chnft7ddrs,sherb7ddrs);

			 yogurt7ddrs  = sum(0,plyog7ddrs,flyog7ddrs);

			   	drop i &all_ffq_sum. ; 
				if .<wk_day<2 then cvisit=1;
				if 2<=wk_day<3 then cvisit=2;
				run;
				proc sort;by id wk_day;run;


data dr_nts_days;
set wlvs.dr_nts_longform;

if cvisit="EXT" or cvisit=0 then delete;

	wk_day=.;
	 if cvisit=1 and seq_day=1 then wk_day=1.1;
	 else if cvisit=1 and seq_day=2 then wk_day=1.2;
	 else if cvisit=1 and seq_day=3 then wk_day=1.3;
	 else if cvisit=1 and seq_day=4 then wk_day=1.4;
	 else if cvisit=1 and seq_day=5 then wk_day=1.5;
	 else if cvisit=1 and seq_day=6 then wk_day=1.6;
	 else if cvisit=1 and seq_day=7 then wk_day=1.7;
	 else if cvisit=2 and seq_day=1 then wk_day=2.1;
	 else if cvisit=2 and seq_day=2 then wk_day=2.2;
	 else if cvisit=2 and seq_day=3 then wk_day=2.3;
	 else if cvisit=2 and seq_day=4 then wk_day=2.4;
	 else if cvisit=2 and seq_day=5 then wk_day=2.5;
	 else if cvisit=2 and seq_day=6 then wk_day=2.6;
	 else if cvisit=2 and seq_day=7 then wk_day=2.7; 

keep id wk_day
	     calor_fs_dr        /* energy, kcal, food + supplement                */
	     fat_fs_dr          /* total fat, g                                   */
	     poly_fs_dr         /* total PUFA, g                                  */
	     f205_fs_dr         /* EPA 20:5, g     } summed to epadha AFTER mean  */
	     f226_fs_dr         /* DHA 22:6, g     }  (the original %nutrients    */
	                        /*                     comment mislabelled f205   */
	                        /*                     as DPA 22:5; the code was  */
	                        /*                     right, EPA+DHA is correct  */
	                        /*                     for AHEI. p22_5_fs_dr #377 */
	                        /*                     is the real DPA, unused.)  */
	     trn07_fo_dr        /* total trans fat, g, from food                  */
	     alco_fo_dr         /* alcohol, g, from food                          */
	     sodium_fs_dr       /* sodium, mg                                     */
	     monfat_fs_dr       /* MUFA, g         } msratio built AFTER mean      */
	     satfat_fs_dr       /* SFA, g          }                              */
	     aofib_fs_dr        /* total fiber, g                                 */
	     ifib_fs_dr         /* insoluble fiber, g                             */
	     wsdf_fo_dr         /* soluble fiber, food     } summed AFTER mean     */
	     wsdf_so_dr         /* soluble fiber, supp     }                      */
	     aprot_fo_dr        /* animal protein, g                              */
	     addsug_fo_dr       /* added sugar, g, from food                      */
	     ;
run;
proc sort data=dr_nts_days; by id wk_day; run;
proc sort data=dr_to_ffq;   by id wk_day; run;

data dr_days;
	merge dr_to_ffq(in=a) dr_nts_days(in=b);
	by id wk_day;
	if a and b;

	/* numeric week indicator.  Named "week", NOT cvisit: cvisit is character
	   in dr_nts_longform and reusing the name would clash on type.          */
	     if . < wk_day < 2 then week = 1;
	else if 2 <= wk_day < 3 then week = 2;
run;

proc freq data=dr_days; tables week / missing; run;
proc means data=dr_days n nmiss min max maxdec=1;
	var calor_fs_dr wholegrn7ddrg vegt7ddrg fish7ddrg;
run;

%let drvars =

	/* --- PHDI component intakes, GRAMS (15) --------------------------- */
	wholegrn7ddrg          /* whole grains -- calorie-adjusted AFTER averaging */
	stch7ddrg              /* starchy vegetables                               */
	vegt7ddrg              /* non-starchy vegetables                           */
	fruit7ddrg             /* whole fruit                                      */
	dprot7ddrg             /* dairy protein -> phd_dai = x*100/3.28             */
	rpmeat7ddrg            /* red + processed meat                             */
	plt7ddrg               /* poultry                                          */
	egg7ddrg               /* eggs                                             */
	fish7ddrg              /* fish                                             */
	nuts7ddrg              /* nuts                                             */
	nonsoylegume7ddrg      /* non-soy legumes  (max 5 pts)                     */
	soyfood7ddrg           /* soy foods        (max 5 pts)                     */
	afat7ddrg              /* animal fat  -> vfat = fat_fs_dr - afat7ddrg      */
	dfat7ddrg              /* dairy fat   -> numerator of phd_sat              */
	jcesug7ddrg            /* juice sugar -> numerator of phd_addsu            */

	/* --- food groups, FFQ SERVINGS (24) ------------------------------- */
	alc7ddrs               /* AHEI alcohol                                     */
	but7ddrs               /* PDI                                              */
	cofftea7ddrs           /* PDI                                              */
	dairy7ddrs             /* PDI                                              */
	egg7ddrs               /* PDI                                              */
	fish7ddrs              /* aMed, PDI                                        */
	fruit7ddrs             /* AHEI, PDI, DASH                                  */
	fruit_j7ddrs           /* aMed (fruit incl. juice)                         */
	fruitj7ddrs            /* PDI (juice alone)                                */
	legume7ddrs            /* aMed, PDI                                        */
	lfdairy7ddrs           /* DASH                                             */
	meat7ddrs              /* PDI                                              */
	miscmeat7ddrs          /* PDI                                              */
	nutleg7ddrs            /* AHEI, DASH                                       */
	nuts7ddrs              /* aMed, PDI                                        */
	pot7ddrs               /* PDI                                              */
	redproc7ddrs           /* AHEI, aMed, DASH                                 */
	refinegrn7ddrs         /* PDI                                              */
	ssb7ddrs               /* PDI, DASH                                        */
	ssbfrt7ddrs            /* AHEI                                             */
	sweet7ddrs             /* PDI                                              */
	vegoil7ddrs            /* PDI                                              */
	vegt7ddrs              /* AHEI, aMed, PDI, DASH                            */
	wholegrn7ddrs          /* aMed, PDI, DASH                                  */

	/* --- nutrients, RAW COMPONENTS ONLY (16) -------------------------- */
	calor_fs_dr  fat_fs_dr    poly_fs_dr   f205_fs_dr   f226_fs_dr
	trn07_fo_dr  alco_fo_dr   sodium_fs_dr monfat_fs_dr satfat_fs_dr
	aofib_fs_dr  ifib_fs_dr   wsdf_fo_dr   wsdf_so_dr   aprot_fo_dr
	addsug_fo_dr
;

data dr_days;
	set dr_days;

	array _fg {*} &drvars.;
	n_clipped = 0;
	do _i = 1 to dim(_fg);
		if _fg{_i} ne . and _fg{_i} < 0 then do;
			n_clipped = n_clipped + 1;
			_fg{_i}   = 0;
		end;
	end;
	drop _i;
run;

/* 14-day mean: ONE row per person.  This is the validation reference. */
proc means data=dr_days noprint nway;
	class id;
	var &drvars.;
	output out=ddr_mean14(drop=_type_ _freq_) mean= n(calor_fs_dr)=ndays;
run;

/* 7-day means: TWO rows per person (week=1, week=2). */
proc means data=dr_days noprint nway;
	class id week;
	var &drvars.;
	output out=ddr_meanwk(drop=_type_ _freq_) mean= n(calor_fs_dr)=ndays;
run;

proc sort data=ddr_mean14; by id;      run;
proc sort data=ddr_meanwk; by id week; run;


title "WLVS ddr_mean14: one row per person -- check N and ndays";
proc means data=ddr_mean14 n nmiss mean std min max maxdec=2;
	var ndays &drvars.;
run;
proc freq data=ddr_mean14; tables ndays; run;

title "WLVS ddr_meanwk: two rows per person";
proc freq data=ddr_meanwk; tables week*ndays / norow nocol nopercent; run;
title;

data _chk; merge dr_to_ffq(in=a) dr_nts_days(in=b); by id wk_day;
  if not (a and b); onlyfood=(a and not b); onlynts=(b and not a); run;
proc freq data=_chk; tables onlyfood*onlynts id; run;

proc print data=ddr_mean14; where egg7ddrg < 0; var id egg7ddrg egg7ddrs; run;