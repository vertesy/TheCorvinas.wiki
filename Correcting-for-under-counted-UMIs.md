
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

