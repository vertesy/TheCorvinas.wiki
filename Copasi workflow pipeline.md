# Copasi workflow / pipeline

### Steps

1. `ppw` navigates to `/hpc/hub_oudenaarden/Abel/ppw/`
- `newfolder s7`:
	- creates folder `s7` (s7 is an example model version)
	- creates and opens model `s7.cps` file in Sublime
- `1copa`: opens in Sublime `/home/hub_oudenaarden/avertesy/bin/COPASI/Scripts/01.submitter.sh`.
	- Change `NrOfFits`, `version`, `time` and `memory` parameters.
- `01_submitter.sh` an alias for `01.submitter.sh`:
 	- Submits the pre specified jobs to the server.
- `2copa`: opens `/home/hub_oudenaarden/avertesy/bin/COPASI/Scripts/02_output_merger.sh`
- `02_output_merger.sh`:
	- Change `NrOfFits` and `model`
- `getmodel`: Unzip and open a certain model file (typically the best fit, found in `FitResults.tsv`)



### Optional steps

- `fixdatareference`: Parameter estimation sometimes has incorrect reference. Replaces `NewData_` with `../../NewData/NewData_`.
