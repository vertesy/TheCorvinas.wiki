# Mapping sequencing data: working with UNIX on UMC's HPC server

[TOC]



## Terminal

### Setting up the login via SSH



1. Terminal
2. Make directory  `/Users/[your_user_name]/.ssh/`
3. Copy the private key to it `cp id_rsa_hpc /Users/[your_user_name]/.ssh/  `
4. Add to `config`  the lines below.
   1. Open `config`  by `vi /Users/[your_user_name]/.ssh/config`, paste and save&exit vi: `esc+:+x`

```
Host UMC
     HostName hpcs03.op.umcutrecht.nl
     User rkorswagen
     LocalForward 10022 localhost:22
     ProxyCommand ssh -i ~/.ssh/id_rsa_hpc -l rkorswagen hpcgw.op.umcutrecht.nl nc %h %p 2>/dev/null

```



### Logging in to UMC's HPC server 

```
ssh UMC
# say yes and type password
# navigate and work on HPC using the bash commands
```



### Using Unix by BASH Commands

An excellent tutorial: http://korflab.ucdavis.edu/Unix_and_Perl/unix_and_perl_v3.1.1.html (first part is unix)

#### Basic Commands

| Command | Meaning                             | Usage                                           |
| ------- | ----------------------------------- | ----------------------------------------------- |
| cd      | change directory                    | cd /hpc/hub_oudenaarden/Korswagen/              |
| pwd     | path of working (current) directory | pwd                                             |
| cp      | copy                                | cp   /path/to/file.txt   path/to/new/location/  |
| mv      | move                                | mv   /path/to/file.txt    path/to/new/location/ |
| ls      | list files                          | `ls` or e.g.: ls -lh                            |
| grep    | search for a string in a file       | grep "Hello" YourLetter.txt                     |



#### Special Characters

| Character | Meaning                                                      | Usage                                                        |
| --------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| `-`       | provide options for a command                                | cp -r [copy recursively]                                     |
| `>`       | overwrite                                                    | OutputOfaCommand > File.txt                                  |
| `>>`      | append after last line                                       | OutputOfaCommand >> File.txt                                 |
| `|`       | pipe the output of command1 to command2                      | Command1 \|  AnotherCommand <br />ls \| grep *.txt <br />[list all files \| search for .txt extension] |
| `.`       | name prefix for invisible files and folders. See them by `ls -a`. |                                                              |



#### File permissions: read, write, execute

| **User** | **ls output** |
| -------- | ------------- |
| Owner    | -rwx------    |
| Group    | ----rwx---    |
| Other    | -------rwx    |

- see permissions:`ls -lh`
- change permissions:`chmod 777`
  - http://permissions-calculator.org/





## Working on the HPC

- After logging in to UMC's HPC server (see above), you can create folders, files, etc and map your data.

### Folders on the HPC

1. **Hub** (Data): `/hpc/hub_oudenaarden/Korswagen/`
   1. Cannot be written by other AvanO members, except `SEQ`
2. Home (Scripts):  `/home/hub_oudenaarden/rkorswagen`
   - Cannot be **seen** by other AvanO members

### Computing on HPC

1. When you login to HPC you are on the "submission node"  (submission computer). 
2. Heavy calculations, like mapping are done on "compute nodes"
3. To compute nodes you have to "submit jobs" via the queue system. 

#### Working with the queue system

You cannot just run commands on the compute nodes*, there are many jobs, and they are scheduled by the queue system. Use these commands to manage your jobs

| Command | Meaning                                     | Usage             |
| ------- | ------------------------------------------- | ----------------- |
| `qsub`  | submit a job                                | `qsub YourJob.sh` |
| `qstat` | Check if your job runs, what is the `JOBID` | `qstat`           |
| `qdel`  | delete a job                                | `qdel JOBID`      |

*You can but thats another time. Command: `qlogin ...`

## Mapping

### Main steps in mapping



There are a lot of steps to do mapping, but these are automated for you by our script `MapAndGo4.py`. These are:

1. Prepare: unzip input files, merge the 4 lanes, check barcodes & clean up, create output directories
2. Submit a mapping job: align the `.fastq` file to the `reference.fa`.
3. Count reads per cell, collapse UMI's calculate transcripts.
4. Zip up big files `.fastq` and `.sam`
5. Download


### Use `MapAndGo4.py` to  submit mapping jobs (steps 1-4)

- Script location `/hpc/hub_oudenaarden/MapAndGo2/MapAndGo4.py`
- Read about [MapAndGo online.](https://github.com/vertesy/TheCorvinas/wiki/MapAndGo-Mark-II) 



Example:

```
# Copy your experiment
cp /hpc/hub_oudenaarden/Korswagen/SEQ/yourExperiment*.fastq.gz  /hpc/hub_oudenaarden/Korswagen/YourMappingFolder 


# Go to your experiment
cd /hpc/hub_oudenaarden/Korswagen/YourMappingFolder  

# Check MapAndGo4 usage
/hpc/hub_oudenaarden/MapAndGo2/MapAndGo4.py -help

# Run MapAndGo4 to create a job-submission file 
/hpc/hub_oudenaarden/MapAndGo2/MapAndGo4.py -ref=elegans -qsub=no -unzip=yes -zip=yes -email=xxx@hubrech.eu -CelSeqPrimerVersion=2 

# Open and check the job-submission file 
less /hpc/hub_oudenaarden/Korswagen/YourMappingFolder/bash_files/yourfile.sh 

# Submit the job-submission file 
qsub /hpc/hub_oudenaarden/Korswagen/YourMappingFolder/bash_files/yourfile.sh 

```



### Download the results by rsync

1. Fire up terminal on your local computer
2. type: `rsync -avzP  UMC:/home/hub_oudenaarden/Korswagen/YourFolder/count_files`



## How to prepare mapping if you use a new reference? 

In case you:

- Use a new species, or
- You added sth to a previous reference (GFP-sequence)



### Preparing a reference

Location of reference sequences  (gene models):`/hpc/hub_oudenaarden/gene_models/`

1. You need a ***mapping reference***, in .fasta / .fa format.
      - Here I will call it `reference.fa`
2. You need to ***index*** it with the following command: `path/to/bwa -index path/to/your/reference.fa` or `bwa -index path/to/your/reference.fa`
3. This will generate a lot of files next to `reference.fa` that BWA will use
4. Once `reference.fa` is indexed, start mapping  with BWA. [See below](https://github.com/vertesy/TheCorvinas/wiki/How-to-map%3F-What-to-map-against%3F#an-example-bash-script-that-you-can-submit-for-mapping)

### What to map against?

1. You can map against the full genome. Do this if you think the (3') transcript or gene annotation is not so good.
- List of transcripts that you got from somewhere.
     - If it contains multiple isoforms / gene variants / haplotype you ***should not map uniquely***. You achieve this by setting `-uniq=0` in `do_mappings_strand.pl`.
- Generate the transcriptome as described in: [Reference_Generation](https://github.com/vertesy/TheCorvinas/wiki/Reference_Generation)
      - Scripts are under: `https://github.com/vertesy/TheCorvinas/tree/master/Mapping/Reference_Generation`



## File formats in mapping 

| Format          | Content                                                      | Source                                    |
| --------------- | ------------------------------------------------------------ | ----------------------------------------- |
| `.fasta or .fa` | Reference sequence (Consensus sequence without quality scores) | Genome database                           |
| `.fastq or .fq` | Fasta + Quality scores                                       | Sequencing machine                        |
| `.sam`          | = "sequence alignment map" : Mapped reads                    | BWA or other alignment / mapping software |
| `.tsv`          | = "tab separated values" for count tables                    |                                           |
|                 |                                                              |                                           |
|                 |                                                              |                                           |



### 1. The fasta format is an iteration of a header line `>name` and the actual sequence `ATT....`



```
>NameOfGene1
AaTGACAGATAAaTGACAGATAAaTGACAGATAAaTGACAGATA
>NameOfGene2
AaTGACAGATAAaTGACAGATAAaTGACAGATAAaTGACAGATA
```

Lower or upper case does not matter.

### 2. The fastQ format is a quality scored fasta file designed for NextGen sequencing

It repeats 4 lines

-  Read name `@NS500413:207:HFKKKBGXY...`
- Sequence `TATTTATTTAAAAAAGAATAAAAAAAATAAAATG`
- `+`
- Quality scores per base:  `EEEEEEEAA6AEE///E/<//A6/6/////`

See:

```
@NS500413:207:HFKKKBGXY:1:11101:13873:1063 1:N:0:CGATGT
GAATCNCGACGGTTTTTTTTTTTTTTTTTTTTTAATAAAAAAATTTATTTTTTTTATTTAAAAAATAAAAAAAAA
+
AAAAA#AEEEEEEAEEEEEEEEEEEEEEEEEAEEA<//<///<<6/6/<//66/66/66<66<<<A6666/<666
```



### 3. The sam format = fastq + mapping positions & mapping quality

...