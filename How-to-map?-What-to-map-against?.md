## How to map? 

1. You need a ***mapping reference***, in .fasta / .fa format.
      - Here I will call it `reference.fa`
- You need to ***index*** it with the following command: `path/to/bwa -index path/to/your/reference.fa` or `bwa -index path/to/your/reference.fa`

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
     - If it contains multiple isoforms / gene variants / haplotype you ***should not map uniquely***
- Generate the transcriptome as described in: (Reference_Generation)[https://github.com/vertesy/TheCorvinas/wiki/Reference_Generation]
      - Scripts are under: `https://github.com/vertesy/TheCorvinas/tree/master/Mapping/Reference_Generation`
 