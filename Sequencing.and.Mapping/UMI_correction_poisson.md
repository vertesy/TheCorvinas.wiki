## Poisson Correction of UMI observation

### The Number of UMI-s is not linearly correlated with the reads. 
`Why?`

Imagine:

- Sampling marbles from a box
- marbles are of 256 colors
- In **sampling with repacement**, what is the chance that you see
	- 20 different UMI in 20 reads?
	- 200 different UMI in 200 reads?
	
- It is going to be less: you will start pulling the same color more than once...
	
### Asking the reverse question to extrapolate the number of original mRNA molecules from the number of UMI:

- You could ask the reverse question: I see 20 different UMI in 25 reads, how many UMI were there in the box?

>>> This is what we do in when we convert reads to transcript-counts.

Read more about the [mapping process](https://github.com/vertesy/TheCorvinas/wiki/MapAndGo-Mark-II).