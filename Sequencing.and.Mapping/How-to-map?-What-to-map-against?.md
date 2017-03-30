## How to map? 

1. You need a ***mapping reference***, in .fasta / .fa format.
      - Here I will call it `reference.fa`
- You need to ***index*** it with the following command: `path/to/bwa -index path/to/your/reference.fa` or `bwa -index path/to/your/reference.fa`
     - This will generate a lot of files next to `reference.fa` that BWA will use
- Once `reference.fa` is indexed, start mapping  with BWA. [See below](https://github.com/vertesy/TheCorvinas/wiki/How-to-map%3F-What-to-map-against%3F#an-example-bash-script-that-you-can-submit-for-mapping)


#### The fasta format is an iteration of a header line `>name` and the actual sequence `ATT....`

```
>NameOfGene1
AaTGACAGATAAaTGACAGATAAaTGACAGATAAaTGACAGATA
>NameOfGene2
AaTGACAGATAAaTGACAGATAAaTGACAGATAAaTGACAGATA
```
Lower or upper case does not matter.

## What to map against?

1. You can map against the full genome. Do this if you think the (3') transcript or gene annotation is not so good.
- List of transcripts that you got from somewhere.
     - If it contains multiple isoforms / gene variants / haplotype you ***should not map uniquely***. You achieve this by setting `-uniq=0` in `do_mappings_strand.pl`.
- Generate the transcriptome as described in: [Reference_Generation](https://github.com/vertesy/TheCorvinas/wiki/Reference_Generation)
      - Scripts are under: `https://github.com/vertesy/TheCorvinas/tree/master/Mapping/Reference_Generation`
 


## An Example bash script that you can submit for mapping

### Create MapThese.sh with the following content: 

In the terminal you submit like this: `qsub  path/to/MapThese.sh`

```
#! /bin/bash
#$ -cwd 
#$ -V 
#$ -l h_rt=12:00:00
#$ -l h_vmem=5G
#$ -M your.name@hubrecht.eu 
#$ -m beas 
#$ -pe threaded 8
 
gunzip /hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/e2_08-07.16.L00*_R*_*.fastq.gz
 
cat /hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/e2_08-07.16.L00*_R1* > /hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/cat_files/e2_08-07.16._R1_cat.fastq
 
cat /hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/e2_08-07.16.L00*_R2* > /hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/cat_files/e2_08-07.16._R2_cat.fastq
 
do_mappings_strand.pl -r=/hpc/hub_oudenaarden/gene_models/cel_gene_models/Aggregate_1003_genes_sorted_oriented_ERCC92.fa -f1=/hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/cat_files/e2_08-07.16._R1_cat.fastq -f2=/hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/cat_files/e2_08-07.16._R2_cat.fastq -out=e2_08-07.16. -outdir=/hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/map_files -t=8 -uniq=1 -i=0 -cel=1 -fstr=1 -bar=/hpc/hub_oudenaarden/data/cel-seq_barcodes.csv -rb > e2_08-07.16..commands.txt 2> e2_08-07.16.logs_and_errors.txt
 
extract_counts_rb.pl -in=/hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/map_files/e2_08-07.16..cout.csv -outc=/hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/count_files/e2_08-07.16.coutc.tsv -outb=/hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/count_files/e2_08-07.16.coutb.tsv -outt=/hpc/hub_oudenaarden/Abel/CeleTomo/elegans/e2_08/count_files/e2_08-07.16.coutt.tsv
```