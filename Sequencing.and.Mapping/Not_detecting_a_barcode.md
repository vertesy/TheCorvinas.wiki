
## What is the chance that 2 cells come from the same lineage, even if they don't have the exact same set barcodes, due to non-detection of barcodes?


### The chance of non-detection depends on the original molecule count and the efficiency of the RNA-seq method.

$$p_N= {(1 - E_{det})^{RC}}$$ 


| Notation 	| Interpretation |
|---|---|
| p<sub>N</sub> 	| probability of non-detection |
| E<sub>det</sub> 	| Detection Efficiency of mRNA molecules |
| RC 	| Original read counts for the given molecule |

#### How you get the numbers:

- p<sub>N</sub> you want to know  
- E<sub>det</sub> you can estimate from Spike-Ins
- RC you can estimate from expression of the same barcode in other cells (just take average expression from cells normalised to have 1e6 transcripts)

#### Limitations

- If you calculate this for all cells with all barcodes, you will end up losing a lot of cells → Multiple Testing problem.
- I would only test it for
	- cells that have at least 1 barcode in common, 
	- for every barcode that is seen in one, but not in the other.



