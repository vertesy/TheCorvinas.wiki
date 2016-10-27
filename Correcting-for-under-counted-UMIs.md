
## Correct for under counted UMIs


`cat VER1420-01_AHCLC2AFXX_S1_cbc.sam | awk '{if ($2==4) print $0}' | cut -f1 | sed 's/:/\t/g' | cut -f9 | sort | uniq -c  > UMI_distr_in_unmapped_reads.tsv`
`cat VER1420-01_AHCLC2AFXX_S1_cbc.sam | awk '{if ($2==0) print $0}' | cut -f1 | sed 's/:/\t/g' | cut -f9 | sort | uniq -c  > UMI_distr_in_mapped_reads.tsv`

 ```
     Top Counts
GGGG 380372
GGGT 116479
TGGG 104936
TTTG  81639
GGTG  77310
GTGG  70521
GGGA  67552
TTTT  67255
TTGG  64466
AAAA  63145
GGTT  62203
TTGT  61161
```
#### The fraction of 'GGGG', 'GGGT', 'TGGG', 'GGTG', 'GTGG' UMIs above random is 9.71 %