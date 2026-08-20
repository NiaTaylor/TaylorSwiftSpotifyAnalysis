/* Adapted from FinalProjectTaylorSwift.sas (NiaTaylor/TaylorSwiftSpotifyAnalysis).
   Original used: libname class "/home/u63866402/Stat Methods II";
                  proc import datafile=".../taylor_swift_spotify.xlsx" out=taylor dbms=xlsx replace;
   That PROC IMPORT step is replaced below by an inline DATA step built from the
   repo's own taylor_swift_spotify.csv (62 rows spanning 9 albums, including full
   Midnights and Speak Now sets) so the bundle needs no local filesystem access.
   The four PROC UNIVARIATE histogram steps that follow are unchanged.
*/

data taylor;
	infile datalines dlm='|' dsd;
	length album $60;
	input album $ tempo valence danceability popularity;
	datalines;
Midnights|97.05|0.0955|0.735|76
Midnights|108.058|0.0384|0.655|71
Midnights|96.888|0.49|0.633|84
Midnights|110.021|0.153|0.663|68
Midnights|120.032|0.395|0.696|76
Midnights|137.651|0.203|0.604|75
Midnights|108.874|0.105|0.654|65
Midnights|79.964|0.168|0.872|73
Midnights|163.994|0.443|0.687|76
Midnights|110.018|0.132|0.48|69
Midnights|90.008|0.121|0.64|79
Midnights|176.48|0.407|0.336|67
Midnights|125.96|0.137|0.66|71
Speak Now|121.05|0.692|0.696|41
Speak Now|114.985|0.376|0.608|52
Speak Now|141.929|0.296|0.517|61
Speak Now|118.962|0.742|0.708|50
Speak Now|119.375|0.126|0.583|45
Speak Now|164.004|0.808|0.57|51
Speak Now|139.92|0.84|0.575|47
Speak Now|124.899|0.547|0.715|47
Speak Now|81.975|0.228|0.535|70
Speak Now|145.882|0.652|0.519|53
Speak Now|133.989|0.186|0.553|38
Speak Now|162.02|0.361|0.434|46
Speak Now|84.358|0.208|0.359|48
Speak Now|203.959|0.146|0.412|51
Red (Taylor's Version)|129.958|0.328|0.594|64
Red (Taylor's Version)|125.047|0.408|0.516|72
Red (Taylor's Version)|109.984|0.299|0.645|64
Red (Taylor's Version)|154.008|0.767|0.584|74
Red (Taylor's Version)|185.972|0.132|0.44|70
Fearless (Taylor's Version)|100.118|0.43|0.569|77
Fearless (Taylor's Version)|95.466|0.289|0.559|65
Fearless (Taylor's Version)|119.054|0.415|0.627|77
Fearless (Taylor's Version)|115.99|0.797|0.788|64
Fearless (Taylor's Version)|185.262|0.366|0.423|66
evermore|81.112|0.529|0.392|76
evermore|171.319|0.32|0.462|75
evermore|112.05|0.353|0.512|66
evermore|145.916|0.348|0.575|64
evermore|74.952|0.221|0.316|71
folklore|139.884|0.172|0.777|72
folklore|130.033|0.551|0.613|83
folklore|147.922|0.706|0.686|68
folklore|75.602|0.152|0.298|76
folklore|129.86|0.112|0.469|77
Lover|92.875|0.541|0.664|70
Lover|169.994|0.564|0.552|92
Lover|68.534|0.453|0.359|85
Lover|110.048|0.633|0.777|80
Lover|124.344|0.166|0.292|74
reputation|160.015|0.417|0.613|80
reputation|159.073|0.151|0.649|73
reputation|82.989|0.305|0.696|74
reputation|135.917|0.193|0.615|83
reputation|95.045|0.0499|0.75|80
1989|117.023|0.615|0.793|58
1989|96.009|0.583|0.752|59
1989|95.021|0.456|0.598|55
1989|91.993|0.342|0.552|45
1989|96.969|0.472|0.602|52
;
run;

*histograms for qualitative data;
title 'Histogram for Tempo';
proc univariate data=taylor noprint;
   histogram tempo ;
run;

title 'Histogram for Valence';
proc univariate data=taylor noprint;
   histogram valence ;
run;

title 'Histogram for Danceability';
proc univariate data=taylor noprint;
   histogram danceability ;
run;

title 'Histogram for Popularity';
proc univariate data=taylor noprint;
   histogram popularity ;
run;
