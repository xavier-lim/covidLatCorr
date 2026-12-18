/*INTRODUCTION*/

/*To test the hypothesis that countries further from the equator (i.e. more likely to be cold) are 
more likely to contract COVID-19, I plan to perform a correlation analysis to analyze the relationship
between a country’s latitude and their number of COVID-19 cases and deaths*/

/*After determining each country's current total number of COVID-19 cases and deaths (as of June 5), I 
will calculate each country's distance from the equator by taking the absolue value of their latitude. 
Next, I will merge the data frames to show a country's COVID-19 cases and deaths next to their absolute
latitude. I will also create macro functions to remove outliers and set which countries will be labelled 
on graphs. Finally, I will carry out the correlation analysis.*/


/*DATA CLEANING & FEATURE ENGINEERING*/

/*COVID-19 Statistics*/
/* Import Excel File with Each Country's Population and Number of COVID-19 Deaths and Cases per Day*/
/* sample of owid-covid-data.csv: two days for 31 countries (columns the script uses) */
data covid;
	infile datalines dsd truncover;
	length location $ 30;
	input location $ date :yymmdd10. total_cases total_deaths total_cases_per_million total_deaths_per_million;
	format date yymmdd10.;
	datalines;
Afghanistan,2020-06-04,17267,294,443.559,7.552
Afghanistan,2020-06-05,18054,300,463.775,7.706
Albania,2020-06-04,1184,33,411.425,11.467
Albania,2020-06-05,1197,33,415.943,11.467
Algeria,2020-06-04,9626,667,219.516,15.211
Algeria,2020-06-05,9831,681,224.191,15.53
Argentina,2020-06-04,19255,583,426.035,12.899
Argentina,2020-06-05,19255,588,426.035,13.01
Australia,2020-06-04,7229,102,283.492,4
Australia,2020-06-05,7240,102,283.923,4
Belgium,2020-06-04,58685,9522,5063.585,821.598
Belgium,2020-06-05,58767,9548,5070.66,823.841
Brazil,2020-06-04,584016,32548,2747.542,153.124
Brazil,2020-06-05,614941,34021,2893.031,160.054
Canada,2020-06-04,93074,7498,2466.049,198.664
Canada,2020-06-05,93715,7637,2483.032,202.347
Chile,2020-06-04,113628,1275,5944.066,66.697
Chile,2020-06-05,118292,1356,6188.047,70.935
China,2020-06-04,84160,4638,58.472,3.222
China,2020-06-05,84171,4638,58.48,3.222
Colombia,2020-06-04,33354,1045,655.505,20.537
Colombia,2020-06-05,35120,1087,690.212,21.363
Ecuador,2020-06-04,40966,3486,2321.933,197.585
Ecuador,2020-06-05,40966,3486,2321.933,197.585
Egypt,2020-06-04,28615,1088,279.622,10.632
Egypt,2020-06-05,29767,1126,290.88,11.003
France,2020-06-04,151677,29021,2323.714,444.606
France,2020-06-05,152444,29065,2335.465,445.28
Germany,2020-06-04,182764,8581,2181.373,102.418
Germany,2020-06-05,183271,8613,2187.424,102.8
India,2020-06-04,216919,6075,157.187,4.402
India,2020-06-05,226770,6348,164.326,4.6
Indonesia,2020-06-04,28233,1698,103.22,6.208
Indonesia,2020-06-05,28818,1721,105.358,6.292
Italy,2020-06-04,233836,33601,3867.498,555.739
Italy,2020-06-05,234013,33689,3870.425,557.195
Kenya,2020-06-04,2216,74,41.212,1.376
Kenya,2020-06-05,2340,78,43.518,1.451
Mexico,2020-06-04,101238,11728,785.2,90.962
Mexico,2020-06-05,105680,12545,819.652,97.299
New Zealand,2020-06-04,1154,22,239.308,4.562
New Zealand,2020-06-05,1154,22,239.308,4.562
Nigeria,2020-06-04,11166,315,54.167,1.528
Nigeria,2020-06-05,11516,323,55.865,1.567
Norway,2020-06-04,8446,237,1557.946,43.717
Norway,2020-06-05,8477,238,1563.664,43.901
Peru,2020-06-04,178914,4894,5426.266,148.43
Peru,2020-06-05,183198,5031,5556.195,152.585
San Marino,2020-06-04,687,42,20242.796,1237.551
San Marino,2020-06-05,687,42,20242.796,1237.551
Singapore,2020-06-04,36405,24,6222.712,4.102
Singapore,2020-06-05,36922,24,6311.083,4.102
South Africa,2020-06-04,37525,792,632.707,13.354
South Africa,2020-06-05,40792,848,687.791,14.298
Spain,2020-06-04,240660,27940,5147.281,597.586
Sweden,2020-06-04,40803,4542,4040.193,449.735
Sweden,2020-06-05,41883,4562,4147.131,451.716
United Kingdom,2020-06-04,279856,39728,4122.44,585.216
United Kingdom,2020-06-05,281661,39904,4149.029,587.809
United States,2020-06-04,1851520,107175,5593.671,323.789
United States,2020-06-05,1872660,108211,5657.538,326.919
;
run;


/* Determine Each Country's Current Total Number of COVID-19 Cases & Deaths*/
data current_totals;
	set covid;
	if date="05JUN2020"d;
	keep location total_cases total_deaths total_cases_per_million total_deaths_per_million;

/* Sort by Country to Perform Correlation Analysis Later On*/
proc sort data=current_totals out=country_totals; 
  by location;
  
proc print data=country_totals(obs=10);
  
  
  
/*Latitude by Country*/  
/* Import Excel File with Each Country's Latitude*/
/* sample of latitude_data.xlsx, plus two places with no COVID rows */
data latitude;
	infile datalines dsd truncover;
	length location $ 30;
	input location $ latitude;
	datalines;
Afghanistan,33.93911
Albania,41.153332
Algeria,28.033886
Argentina,-38.416097
Australia,-25.274398
Belgium,50.503887
Brazil,-14.235004
Canada,56.130366
Chile,-35.675147
China,35.86166
Colombia,4.570868
Ecuador,-1.831239
Egypt,26.820553
France,46.227638
Germany,51.165691
India,20.593684
Indonesia,-0.789275
Italy,41.87194
Kenya,-0.023559
Mexico,23.634501
New Zealand,-40.900557
Nigeria,9.081999
Norway,60.472024
Peru,-9.189967
Singapore,1.352083
South Africa,-30.559482
Spain,40.463667
Sweden,60.128161
United Kingdom,55.378051
United States,37.09024
San Marino,43.94236
Antarctica,-75.250973
Aruba,12.52111
;
run;

proc print data=latitude(obs=10);

/* Calculate Absolute Value of Each Country's Latitude To Get Their Distance From The Equator*/
data absLatitude;
	set latitude;
	AbsoluteLatitude=abs(Latitude);

/* Sort by Country to Perform Correlation Analysis Later On*/
proc sort data=absLatitude out=absoluteLatitude; 
  	by location;
  
proc print data=absoluteLatitude(obs=10);



/*COVID-19 Statistics and Absolute Latitude by Country*/
/* Merge Each Country's Absolute Latitude and Total COVID-19 Cases and Deaths*/
data covidAll;
   MERGE absoluteLatitude country_totals;
   BY location;
   
proc print data=covidAll(obs=10);
   
/* Remove Countries Without a Registered Latitude and/or Any COVID Cases*/
data covidFinal;
	set covidAll;	
	if latitude = ' ' or total_cases = ' ' then delete;
	
proc print data=covidFinal(obs=10);
	





/*MACRO FUNCTIONS*/

/* Macro Function to Set Cutoff Value to be Labelled on Graph*/
	/*The function below takes in a variable of interest, a cutoff 
	  value for the variable of interest, and the data set the variable 
	  belongs to. It returns an updated data set with only countries above 
	  the cutoff value for the specified variable.*/
%macro label_cutoff(cutoff_variable=, cutoff_value=, dataSet=);
data labels;
	set &dataSet;
	Label = location;
	if &cutoff_variable < &cutoff_value then
		Label = " ";
put Label;
%mend;


/* Macro Function to Remove Outlier Countries from Data Set*/
	/*The function below takes in the name of a country to be excluded 
	  from a data set and the name of the data set. It will return an 
	  updated data set without the selected country. */
%macro remove_country(country_to_remove=, dataSet=);
data covidWithout;
	set &dataSet;
	if location ~= &country_to_remove;
put covidWithout;
%mend;






/*CORRELATION ANALYSIS*/

/*Correlation Between Absolute Latitude and Variables of Interest*/
proc corr data=covidFinal;
	var absoluteLatitude;
	with total_cases total_deaths total_cases_per_million total_deaths_per_million;


/*Scatterplot Showing Relationship Between Absolute Latitude and Total Cases*/
%label_cutoff(cutoff_variable=total_cases, cutoff_value=50000, dataSet=covidFinal);
proc sgplot;
title "Correlation Between Absolute Latitude and Total Cases";
	scatter x=AbsoluteLatitude y=total_cases / datalabel=Label;
	reg x=AbsoluteLatitude y=total_cases;
	yaxis min=0 max=2000000;
	
	
/*Scatterplot Showing Relationship Between Absolute Latitude and Total Deaths*/
%label_cutoff(cutoff_variable=total_deaths, cutoff_value=5000, dataSet=covidFinal);
proc sgplot;
title "Correlation Between Absolute Latitude and Total Deaths";
	scatter x=AbsoluteLatitude y=total_deaths / datalabel=Label;
	reg x=AbsoluteLatitude y=total_deaths;
	yaxis min=0 max=150000;
	

/*Scatterplot Showing Relationship Between Absolute Latitude and Cases Per Million*/
%label_cutoff(cutoff_variable=total_cases_per_million, cutoff_value=3000, dataSet=covidFinal);
proc sgplot;
title "Correlation Between Absolute Latitude and Total Cases Per Million";
	scatter x=AbsoluteLatitude y=total_cases_per_million / datalabel=Label;
	reg x=AbsoluteLatitude y=total_cases_per_million;
	yaxis min=0 max=30000;
	
	
/*Scatterplot Showing Relationship Between Absolute Latitude and Deaths Per Million*/
%label_cutoff(cutoff_variable=total_deaths_per_million, cutoff_value=150, dataSet=covidFinal);
proc sgplot;
title "Correlation Between Absolute Latitude and Total Deaths Per Million";
	scatter x=AbsoluteLatitude y=total_deaths_per_million / datalabel=Label;
	reg x=AbsoluteLatitude y=total_deaths_per_million;
	yaxis min=0 max=1500;
	
/*Remove San Marino*/
%remove_country(country_to_remove="San Marino", dataSet=covidFinal);
proc corr;
	VAR AbsoluteLatitude total_deaths_per_million;
	
%label_cutoff(cutoff_variable=total_deaths_per_million, cutoff_value=150, dataSet=covidWithout);   
proc sgplot;
title "Correlation Between Absolute Latitude and Total Deaths Per Million (Excluding San Marino)";
	scatter x=AbsoluteLatitude y=total_deaths_per_million / datalabel=Label;
	reg x=AbsoluteLatitude y=total_deaths_per_million;
	yaxis min=0 max=1500;
		
		
