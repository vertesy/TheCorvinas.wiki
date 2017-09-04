# Single-nucleotide polymorphism

The [human genome](https://en.wikipedia.org/wiki/Human_genome) is 6469.66 Mb total (diploid).



#### 1-3 kb per SNP (in the population)

| Chromosome | Length(bp) | Total SNPs | kb per SNP | Total SNPs (*TSC) | kb per SNP |
| ---------- | ---------- | ---------- | ---------- | ----------------- | ---------- |
| RefSeq     | 15696674   | 14534      | 1.08       |                   |            |
| Totals     | 2710164000 | 1419190    | 1.91       | 887450            | 3.05       |

[Source:Wikipedia](https://en.wikipedia.org/wiki/Single-nucleotide_polymorphism#Databases); *International HapMap Project



SNPs basically fall into Intergenic regions, Intron and UTRs



```mermaid

graph TD
     id2(" ")
     SNPs == 61% ==> Intergenic
     SNPs --32%--> Introns
     SNPs -. 5.65% .-> UTRs
     SNPs -. 1.35% .-> All.other
```





| Variant Type           | Total No. of Variants | % Total | Average No. of Variants in individual genomes | % Total |
| ---------------------- | --------------------- | ------- | ---------------------------------------- | ------- |
| SNP                    | 10871465              | 100%    | 3307678                                  | 100%    |
| Intergenic             | 6674155               | 61%     | 2054900                                  | 62%     |
| Intragenic             | 4197310               | 39%     | 1252778                                  | 38%     |
| Intron                 | 3473672               | 32%     | 1043427                                  | 32%     |
| UTR                    | 614753                | 5.65%   | 18126700.00%                             | 5.48%   |
| Splicing acceptor site | 6644                  | 0.06%   | 189800.00%                               | 0.06%   |
| Splicing donor site    | 1547                  | 0.01%   | 39800.00%                                | 0.01%   |
| Coding domain          | 79762                 | 0.73%   | 1879600.00%                              | 0.57%   |
| Synonymous             | 36538                 | 0.34%   | 961200.00%                               | 0.29%   |
| Non-synonymous         | 43224                 | 0.40%   | 918400.00%                               | 0.28%   |
| Missense               | 42549                 | 0.39%   | 908200.00%                               | 0.27%   |
| Indels                 | 2815215               | 25.90%  | 42108800.00%                             | 12.73%  |
| Block substitutions    | 394517                | 3.63%   | 7139800.00%                              | 2.16%   |



# Single-nucleotide variation 

> 

## Per individual (1000 genomes project)

**Source: [A map of human genome variation from population-scale sequencing](https://www.nature.com/nature/journal/v467/n7319/full/nature09534.html#supplementary-information)**



#### 20 000 coding, of that 10 000 non-synonymous variants per individual

in the LC   and HCT projects, broken down by population. (suppl). Numbers shown are interquartile range (rounded to nearest whole number) for the LC project and minimum to maximum in the HCT project. 

 

| Pop     | Project | synonymous    | non-synonymous | splice-disrupting | stop codon-introducing | small frameshift  insertion/deletion | gene-disrupting large deletion |
| ------- | ------- | ------------- | -------------- | ----------------- | ---------------------- | ------------------------------------ | ------------------------------ |
| CEU     | LC      | 10,533-10,652 | 9,690-9,776    | 74-78             | 34-38                  | 217-223                              | 34-37                          |
| CHB+JPT | LC      | 10,357-10,471 | 9,932-10,115   | 102-108           | 53-58                  | 226-230                              | 33-37                          |
| YRI     | LC      | 12,334-12,591 | 11,048-11,422  | 93-100            | 41-47                  | 247-255                              | 32-35                          |
| CEU     | HCT     | 9,193-9,414   | 8,299-11,122   | 55-69             | 21-35                  | 192-211                              | 36-49                          |
| YRI     | HCT     | 11,508-12,500 | 10,349-11,122  | 78-84             | 35-37                  | 254-280                              | 33-40z                         |



#### 300 Knon functional mutations

| average p.p | Type of SNV                              |
| ----------- | ---------------------------------------- |
| 250-300     | loss-of-function variants in annotated genes |
| 5-100       | previously implicated in inherited disorders |



#### Out of 3 million mutation sites (SNP sites) per individual

> So the 20K is spread over 3M sites.



|                                          | CEU       | YRI       | CHB1JPT   | Total     |
| ---------------------------------------- | --------- | --------- | --------- | --------- |
| Mean variant SNP sites per individual  (Low Cov) | 2,918,623 | 3,335,795 | 2,810,573 | 3,019,909 |
| Mean variant SNP sites per individual  (TRIO) | 2,741,276 | 3,261,036 | NA        | 3,001,156 |
| Mean variant indel sites per individual  | 354,767   | 383,200   | 347,400   | 361,669   |



### SNV-s per Individual (Telentia 2016)

> For 10,545 genomes, the ECR included over 150 million SNVs at 146 million unique chromosomal positions.

150 000 000 / 10545 = 14224.75 → Makes no sense per person. Cannot find the data per person...



| Ancestry  | novel variants |
| --------- | -------------- |
| average   | 8579           |
| Europeans | 7215           |
| African   | 13539          |

> This reflects the current understanding of Africa as the most genetically diverse region in the world (5).



###### Population frequency of novel variants

> While 79.5% (57 of 72 million) of unique variants (AC=1) have not been reported in the past, only 0.99% (60,158 of 9.8 million) of common variants (allele frequency greater that 1%) are not represented in dbSNP and 1000 Genomes Project. This corresponds to a negligible average of 5.7 “novel” common variants per individual in the study.



From [Telentia 2016: Deep sequencing of 10,000 human genomes](http://www.pnas.org/content/113/42/11901.abstract)



## Relative SNV frequencies

1000 genomes project : 10^-8^ mutation per base →  6469660000*10e-8 = 646 novel per individual from the previous generations  



##### Moderate variation per sequence type

Region annotation by GENCODE v23 

THE NUMBERS ARE FOR 10000 DONORS!

![](https://snag.gy/JP0lkb.jpg)





###### Table S5: Overall summary of SNVs in the various genomic elements and regions.

Count= total number of the element. Length= overall sum of the ECR sizes of the elements. SNVs Total= sum of mapped SNVs in ECR. SNVs Mean= SNVs Total/Length

> The ECR encompasses 84% of the human genome, and includes 91.5% of the human exome sequence (GENCODE; 96 Mb)

> 



| Element              | Count  | Length  | SNVs Total | SNVs Mean |
| -------------------- | ------ | ------- | ---------- | --------- |
| protCod (AE)         | 200494 | ~3.3e~7 | ~1.81e~6   | 5.40%     |
| protCod (CI)         | 21442  | ~1.1e~8 | ~6.03e~6   | 5.44%     |
| Enhancer             | 119624 | ~6.5e~7 | ~3.53e~6   | 5.45%     |
| protCod (CE)         | 27699  | ~8.8e~6 | ~4.88e~5   | 5.53%     |
| protCod (AI)         | 146788 | ~6.3e~8 | ~3.49e~7   | 5.55%     |
| Promoter Flanking    | 78183  | ~1.5e~8 | ~8.16e~6   | 5.59%     |
| intronic lncRNA (AI) | 53     | ~4.5e~5 | ~2.50e~4   | 5.60%     |
| lincRNA (AI)         | 4126   | ~4.1e~7 | ~2.29e~6   | 5.61%     |
| CTCF                 | 101615 | ~5.5e~7 | ~3.07e~6   | 5.64%     |
| intronic lncRNA (CI) | 590    | ~3.0e~6 | ~1.69e~5   | 5.68%     |
| lincRNA (CI)         | 8881   | ~9.9e~7 | ~5.63e~6   | 5.69%     |
| oriC                 | 11517  | ~9.4e~6 | ~5.40e~5   | 5.73%     |
| intergenic           | 30414  | ~1.1e~9 | ~6.56e~7   | 5.74%     |
| intronic lncRNA (CE) | 1399   | ~7.1e~5 | ~4.11e~4   | 5.80%     |
| miRNA                | 3283   | ~3.0e~5 | ~1.72e~4   | 5.81%     |
| Open Chromatin       | 61911  | ~3.1e~7 | ~1.81e~6   | 5.87%     |
| TFBS                 | 21804  | ~1.1e~7 | ~6.64e~5   | 5.94%     |
| lincRNA (CE)         | 14557  | ~5.3e~6 | ~3.14e~5   | 5.98%     |
| intronic lncRNA (AE) | 112    | ~2.2e~4 | ~1.30e~3   | 5.98%     |
| lincRNA (AE)         | 8107   | ~1.7e~6 | ~1.04e~5   | 6.01%     |
| snoRNA               | 868    | ~9.9e~4 | ~6.04e~3   | 6.10%     |
| Promoter             | 12621  | ~2.4e~7 | ~1.53e~6   | 6.27%     |

From [Telentia 2016: Deep sequencing of 10,000 human genomes](http://www.pnas.org/content/113/42/11901.abstract)







##### More variation per chromosome then per region (function)

|            | SNV/kb |
| ---------- | ------ |
| Average    | 56.59  |
| Min*(Chr1) | 55.12  |
| Max(Chr16) | 61.26  |
| ChrX       | 35.6   |
| ChrY       | 12.7   |



> For 10,545 genomes, the ECR included over 150 million SNVs
> at 146 million unique chromosomal positions. The mean SNV
> density in the ECR is 56.59 per 1 kb of sequence. However, there
> are differences across chromosomes: Chr1 is the least variable
> (55.12 SNVs per kb) and Chr16 the most variable (61.26 SNVs
> per kb) of the autosomal chromosomes. SNV density on ChrX is
> 35.60 SNVs per kb, but this estimate only considers female genomes
> (n = 6,320). A lower mutation rate of variation on the X
> chromosome than on autosomes is thought to reflect purifying
> selection of deleterious recessive mutations on hemizygous
> chromosomes (12). Diversity is further reduced by the effective
> population size of the X chromosome, because males only carry
> one copy (13). The SNV density on ChrY is 12.70 SNVs per kb,
> also consistent with previous research (14);

## References



1. Shen, H. *et al.* Comprehensive Characterization of Human Genome Variation by High Coverage Whole-Genome Sequencing of Forty Four Caucasians. *PLoS One* **8,** (2013).


2. Durbin, R. M. *et al.* A map of human genome variation from population-scale sequencing. *Nature* **467,** 1061–1073 (2010).
3. Telenti, A. *et al.* Deep Sequencing of 10 , 000 Human Genomes a a. *PNAS* (2016). doi:10.1101/061663