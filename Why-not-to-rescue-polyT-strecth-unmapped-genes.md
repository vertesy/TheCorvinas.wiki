
The UMI distribution in the poly T stretch containing unmapped reads is very weird, and non uniform, unlike mapped reads

>> of course what actually matters, is how is this distribution in the rescued-polyT-trimmed reads, I did not do this.

### UMI distribution in Mapped reads
The code only works on custom .sam files!

`grep  "TTTTTTTTTTTTT"  VER1420-01_AHCLC2AFXX_S1_cbc.sam | awk '{if ($2==4) print $0}' | cut -f1 | sed 's/:/\t/g' | cut -f9 | sort | uniq -c | sort -nr > UMI_distr_in_unmapped_reads_w_13ormore_Ts.tsv`

    225 GGGG
     66 GGGT
     59 TGGG
     53 TTTG
     47 TTGG
     44 GGTG
     40 TTTT
     40 GTGG
     36 TTGT
     36 CGGG
     35 TGTG
     34 GGTT
     33 GTGT
     32 GGGA
     30 AAAG
     29 TGGT
     27 TATT
     27 GTTT
     27 GCGG
 etc.

### UMI distribution in Unmapped reads

`grep  "TTTTTTTTTTTTT"  VER1420-01_AHCLC2AFXX_S1_cbc.sam | awk '{if ($2==4) print $0}' | cut -f1 | sed 's/:/\t/g' | cut -f9 | sort | uniq -c | sort -nr > UMI_distr_in_unmapped_reads_w_13ormore_Ts.tsv`

    15058 AAAA
    993 GGGG
    277 TGGG
    275 GGGT
    224 TTTG
    202 CAAA
    199 TTTT
    193 GGTG
    190 GTGG
    165 GTTT
    161 GGTT
    160 TGTG
    155 GGGA
    146 TTGG
    144 TTGT
 etc.

