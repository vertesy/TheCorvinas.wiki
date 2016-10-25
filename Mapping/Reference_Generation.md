# How to create the mapping reference transcriptome?


> The actual code referred here is in large part Dominic Grün's work. 

### You find the code here: `https://github.com/vertesy/TheCorvinas/tree/master/Mapping/Reference_Generation`

## Overview

1. Download the genome of your interest from UCSC.
2. Reformat it to 1-line-per-chromosome.
3. Remove junk chromosomes *(in hg38 there are 455! chromosomes)*.
-	Download from raw transcript positions from: http://genome.ucsc.edu/cgi-bin/hgTables
-	**Transform** ucsc it into **gtf format** with ucsc2gtf.pl
-	**Merge of all exons in all isofroms** merge_isoforms_gtf.pl
-	**Extract sequences** from the reformatted, cleaned genome with gtf2fa.pl
-	**Add SpikeIn sequences** from ERCC92.fa
-	Mask poly-A stretches by poly-N-s, so that they are counted as mismatch. (Optional, for CELseq only)
-	(...Make an index with BWA, map, etc)



## Some notes on each step

See script `Reference_generation_from_genome_to_Transcripts.pipeline.sh` how to use each script.

This tutorial is for hg38.

### 1. Download the genome

- Go to http://genome-euro.ucsc.edu/cgi-bin/hgGateway
- Search for species and choose
- find the `bigZip` folder that contains an hg38.fa.gz file with the full genome


### 2. & 3. Clean up and reformat the genome

- Change `InputDir` and  `inGenomeName` to your reference genome's location and name in `00.genome_fa_reformatter_1chr_per_line.py`
2. Run the script in bash

### 4. Download from raw transcript positions

- save gene annotation as `01.hg38.RefSeq.ucsc`
- see image below for details

![image](Mapping/Settings.png)
![image](Settings.png)


### 5. Transform .ucsc it into .gtf format with

- gtf 1 line per exon, multiple isoforms for the same gene follow each other: each marked by 'transcript' in col3
 
### 6. Merge Exons

-	Output: similar to a .gtf, but only one ‘block’ of exons for each gene

### 7. Extract sequences
Look up the sequence between start and end position and put them into an `.fa` file that contains full length sequences for each transcript:

>\>GENEID  
atgagagagGAGGAGGGGAAGSG...

### 8. Add ERCC SpikeIns

`cat hg19_RefSeq_genes.fa ERCC92.fa > hg19_RefSeq_genes_ERCC92.fa`

### 10.Mask poly-A stretches by poly-N-s

Optional.


