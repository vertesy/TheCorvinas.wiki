## MapAndGo2 is here, and it's awesome!

You find it: `/hpc/hub_oudenaarden/MapAndGo2/MapAndGo2.py`

It is a 1-click conversion from raw sequencing data to count tables

### Usage

- Just copy all your `.fastq` files into a new folder
- Execute `/hpc/hub_oudenaarden/MapAndGo2/MapAndGo2.py` with your settings
    - To learn about settings, type: `/hpc/hub_oudenaarden/MapAndGo2/MapAndGo2.py -help`
    - An example: `/hpc/hub_oudenaarden/MapAndGo2/MapAndGo2.py -ref=mouse`


### Features & Improvements

- Now it handles both CELseq1 and CELseq2 libraries
- CellID number, cell barcode (cbc) and UMI are in each *read's name* in a separate field: easy statistics by `grep`-ing on your .fastq files for a certain cell, UMI, etc.

#### More mappability

- 20% more unique transcripts (obviously less if oversequenced)
    - 17% by using BWA mem (by Anna)
    - 3% from rescuing 1-mismatch barcodes: only for BC-s that are  at least 3 Hamming away  (P.Lijnzaad, implemented by Anna)
- Additional 20% more unique transcripts, if you add the mitochondrial transcriptome (not just genome) (by Abel)
    - Added to mouse and human transcriptomes, and used by default. Find them under `/hpc/hub_oudenaarden/gene_models/human_gene_models/hg19_mito` and `/hpc/hub_oudenaarden/gene_models/mouse_gene_models/mm10_eGFP_mito`
    - Any ref can be specified by adding the `-ref=path/to/ref.fa`. 
          -Remember that the reference should be indexed by typing `bwa index path/to/ref.fa`
    - The human and mouse mitochondrial transcriptomes can be used separately too, they are under 
`/hpc/hub_oudenaarden/gene_models/human_gene_models/Homo_sapiens.GRCh38.all.MITO.fa` and `/hpc/hub_oudenaarden/gene_models/mouse_gene_models/Mus_musculus.GRCm38.ALL.MITO.fa`

#### Faster

- The whole pipeline *takes less than half the time.*
- Mapping speed takes 7 minute for an average celSEQ library

#### Other improvements

- 45% smaller coutt (= .TranscriptCount.tsv now) table in file size (reading in R takes less time and memory) due to rounding `:-)`
- No `.sai` files generated
- More robust execution & less parameters to specify
- Everything is in clean, concise python scripts
- bwa-0.7.10 used by default. Find it under: `/hpc/hub_oudenaarden/bin/software/bwa-0.7.10/`


## Steps it automates

1. Unzipping up everything
- Concatenation of lanes
- Extracting read and UMI info from R1.fastq and adding it into R2.fastq
- Removal of cells with invalid CBC-s (cell barcodes) or UMI-s with `N`-s
- Single end mapping
- Conversion to count tables (usual UMI correction, etc)
- Zipping up everything



## Known issues

[See unresolved issues](https://github.com/vertesy/TheCorvinas/milestone/4)

## Credits

See the header of individual scripts, but the 2 core scripts were written by Anna Alemany, and Thom de Hoog wrote the original mapping automator script. Thanks to Philipp, Thanasis, Mauro and Lennart for ideas.

### Thanks and Enjoy!

...& let me know if it does not work for you.
