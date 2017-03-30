# TPM and RPKM

As explained in Ref #3, TPM is only different in that it 1st normalizes for transcript length, then it normalizes with the sum of transcript counts. (instead of the sum of read counts.)



## TPM

$$TPM_i = {ReadCount_i \over Length_i} * {10^6 \over TotalTranscripts_e}$$

<!--![equation](http://www.sciweavers.org/tex2img.php?eq=TPM_i = {10^3 * ReadCount_i \over Length_i} * {10^6 \over TotalTranscripts_e}&fc=Black&im=jpg&fs=12&ff=arev&edit=)
-->
- *i: For each gene **i***
- *s: For each sample **s***
- ***TotalTranscripts** stands for read counts normalized for transcript length.* 
<br><br>


$$TotalTranscripts_e = { \sum\_{i=1}^{all\ transcripts} {ReadCount_i \over Length_i} }$$

<!--![equation](http://www.sciweavers.org/tex2img.php?eq=TotalTranscripts_e = { \sum\_{i=1}^{all\ transcripts} {10^3 * ReadCount_i \over Length_i}&bc=White&fc=Black&im=jpg&fs=12&ff=arev&edit=)
-->

## RPKM

$$FPKM_i = {10^3 * ReadCount_i \over Length_i} * {10^6 \over {TotalReads_e}}$$

<!--![equation](http://www.sciweavers.org/tex2img.php?eq=FPKM_i = {10^3 * ReadCount_i \over Length_i} * {10^6 \over {TotalReads_e}}&bc=White&fc=Black&im=jpg&fs=12&ff=arev&edit=)
-->     
     
## Question: how does RSEM know the transcript length?

- It estimates it for each sample separately: problematic for SC-data!!

## RSEM's FPKM-TPM relation

$$FPKM_i = {10^3 \over l_{bar} * TPM_i}$$

$$  l_{bar} = {\sum_i TPM_i \over 10^6 * EffectiveLength_i} $$


[Source: Dewey Lab](http://deweylab.biostat.wisc.edu/rsem/rsem-calculate-expression.html)



#### Sources 

1. [The Farrago](https://haroldpimentel.wordpress.com/2014/05/08/what-the-fpkm-a-review-rna-seq-expression-units/)
- [Nextgenetics](blog.nextgenetics.net/?e=total number of tags)
- [Incorrect Gist](https://gist.github.com/johnstantongeddes/6925426)
- [Explanation on rna-seqblog](http://www.rna-seqblog.com/rpkm-fpkm-and-tpm-clearly-explained/)
- [Lior Parchers talk](https://youtu.be/5NiFibnbE8o?t=1833)
	- [Lior Parchers blog](https://liorpachter.wordpress.com/2014/04/30/estimating-number-of-transcripts-from-rna-seq-measurements-and-why-i-believe-in-paywall/)



#### Note

Math display is parsed real time, putting the equation between: 

    ![equation](http://www.sciweavers.org/tex2img.php?eq=
     &bc=White&fc=Black&im=jpg&fs=12&ff=arev&edit=)
