#  Cell and UMI counts using Alevin  & Cell-ranger
		Modified: 13/11/2019 | 15:06 | by: Vertesy


## Motivation
In our latest experiment, we got a somewhat surprising result. While most reads (88.7%) maps confidently to the genome, less than half of those are mapping confidently to the transcriptome

<img src="Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/image-20191113155739339.png" alt="image-20191113155739339" style="zoom:50%;" />

We have wondered whether this is due to genes that are multi-mappers (mapping to multiple transcripts), and because **Alevin** is designed to deal with this issue I did a side-by-side comparison to **Cell Ranger** on two data sets.

### TLDR

*I got less UMI, but more cells with Alevin, but overall I see no advantage to switch to Alevin. I am not claiming that either of the methods is more correct, and I did not investigate the differences further on. Nevertheless Alevin does not (seem to) improve **my** sc-RNAseq data sufficiently to consider switching.*




## Material, Library Prep & Sequencing
Chromium v3 scRNA from human brain organoids, duplicate, sequenced on NovaSeq SP1, [100 cycles](https://kb.10xgenomics.com/hc/en-us/articles/360004845392-Can-I-use-the-100-cycle-S1-NovaSeq-kit-for-Single-Cell-3-and-5-assays-).

## How to compare?
1. Report-level, on UMI's in identified cells
2. Seurat-level, on the filtered singe-cell object [more stringent]

As we use Seurat, 2. it is more meaningful

## Alignment with default parameters

1. Cellranger: standard paramters, hg38
2. Alevin: aligned as in this [gist](https://gist.github.com/k3yavi/c501705ed2d29b12b0d10cf78b3ed001#file-alevin-default-ipynb). 

### Import into R
1. Cellranger: imported per Seurat tutorial
2. Alevin: imported to R in this [tutorial](https://combine-lab.github.io/alevin-tutorial/2018/running-alevin/)



## Comparison of output reports

[Large .html files, **you need to download and reopen them**]

#### Cell Ranger

[Cellranger.Reports.101146](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/Reports/Cellranger.Reports.101146.html)
[Cellranger.Reports.101147](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/Reports/Cellranger.Reports.101147.html)

#### Alevin
[alevinReport.101146](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/Reports/alevinReport.101146.html)
[alevinReport.101147](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/Reports/alevinReport.101147.html)

**Note that they have different cell cutoffs, that affects the average gene/UMI counts.** 
E.g.: in alevinReport.101147 there are much less cells than in the corresponding cell ranger report, thus the higher UMI/gene count (in that smaller subset of samples) is –as expected– higher.

## Comparison of Seurat objects
####  Filtering in Seurat
[From a previous mapping, not 1:1 correspondence to alevinReports]

| | Value  |
| ---| --- |
| min.cells 	| 10  |
| min.features 	| 200  |

![NrCellsInitial.barplot](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/NrCellsInitial.barplot.png)

ps.: After a more stringent filtering (min 1000 UMI) than below, I even get less cells in Alevin. 



![NrUMIinCellsInitial.barplot](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/NrUMIinCellsInitial.barplot.png)




### 4 % more cells with Alevin 

(min UMI >200)

![Increase.in.Cell.Count.barplot](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/Increase.in.Cell.Count.barplot.png)



### 3.5 % more cells with Alevin (min UMI >1000)



 ![Increase.in.Cell.Count.min1000.barplot.pdf](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/Increase.in.Cell.Count.min1000.barplot.png) 



### 6% less UMIs with Alevin

![Increase.in.UMI.Count.in.cells.barplot](Sequencing.and.Mapping/Alevin.vs.Cellranger.assets/Increase.in.UMI.Count.in.cells.barplot.png)


***

## Some values from the report level comparison
 
- 5-8% more genes with Alevin
- 5-8% more genes with Alevin


