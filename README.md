Pipeline for analysis of calcium imaging from Zeiss timelapse (.czi) 
<br> <br>
#1 Use calcium_frequency_export.ijm.ijm to obtain relation of fluorescence intensity as a function of time. 
<br>
#2 Use https://github.com/tensionhead/pyBOAT (guide how to do it here: https://github.com/tensionhead/pyBOAT/blob/master/doc/guide.md) to obtain Y_avWalvelet for each of the analyzed images <br> 
#3 Use xzy.py to analyze Y_avWalvets simulatanously and generate ready plots 
