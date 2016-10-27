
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



## Correct for under counted UMIs

 ```
     Top Counts
GGGG    225
GGGT     66
TGGG     59
TTTG     53
TTGG     47
GGTG     44
```
##### Random expectation would be (1/256) * 3471 = 13.5 counts per UMI (in this SAM file).


#### GGGG UMI occurence is 16.6 fold above random expectation

```
225 /(3471) / (1/256) = 16.6
66 /(3471) / (1/256) = 4.9
53 /(3471) / (1/256) = 3.9
```
Random expectation would be (1/256) = 0.39%.
`GGGG` is 225 /(3471) =  6.48% frequent.

#### This means we are missing 6.48 - 0.39  = 6.09% of our transcript counts!

Or by 8.74 % ...
`100 * ((225 /3471 + 66 /3471+ 53 /3471) - (3 * 1/256) )  = 8.74 %`

I suggest we correct for it by randomly converting a base at least in the `GGGG` (& maybe in `TGGG` and `GGGT`) to an H, marking a non-G in the [extended IUPAC alphabet](http://www.bioinformatics.org/sms/iupac.html).

By this:
- We are over-counting in these 3 cases but that over-counting is still magnitudes below under-counting in all other cases. (any base in any UMI is still preferentially sequenced as a G)
- A technicality, but it could yield more than 256 UMIs in highly expressed genes. Our pipeline counts for 256 in this case.

Our pipeline will count this
