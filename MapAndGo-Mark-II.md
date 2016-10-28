## MapAndGo2 is here, and it's awesome!

### 1 click Mapping from raw fastq to count tables:

- Now it handles both CELseq1 and CELseq2 libraries
- CellID number, cell barcode (cbc) and UMI are in each read's name in a separate field: easy statistics

### As compared to previous, we got

- Everything is in clean, concise python scripts
- 20% more unique transcripts (obviously less if oversequenced)
    - 17% from using BWA mem
    - 3% from rescuing 1-mismatch barcodes (only for BC-s that are 2 Hamming away)
- Additional 27% if you add the mitochondrial transcriptome.
- mapping speed takes 7 minute for an average celSEQ library
- The whole pipeline takes around 15 min
- 48% smaller coutt (= TranscriptCount) table in file size (reading in R takes less time and memory)
- no `.sai` files generated
- More robust execution & less parameters to specify
