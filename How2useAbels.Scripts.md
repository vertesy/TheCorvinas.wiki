## How to use (any) R script or function from Abel?

### Analyses typically rely on a set of function libraries

#### Required 
- Install [MarkdownReports](https://vertesy.github.io/MarkdownReports/) (see instructions on the page)
- Save and Source [CodeAndRoll](/Users/abelvertesy/Google_Drive/Avano/TomoHeart/Analysis/03.Diff.Exp
) 
	- [Description here](https://github.com/vertesy/TheCorvinas/blob/master/R/CodeAndRoll.md)

#### Possibly Required 

- Save and Source [DatabaseLinkeR]() 
	- [Description here](https://github.com/vertesy/TheCorvinas/blob/master/R/DatabaseLinkeR.md)
- Save and Source [RNA_seq_specific_functions](https://github.com/vertesy/TheCorvinas/blob/master/R/RNA_seq_specific_functions.r) 
	-  No description.

### Analyses are typically structured as

- Frame script: setup, data loading, metadata,  etc. It sources each of the following:
	- Quality Control, filtering 
	- Key components  (e.g clustering)
	- Optional components

Always run the frame script before using other scripts.
