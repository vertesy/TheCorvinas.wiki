## How to map SMARTseq (or any 1-file-per-cell) fastq datasets with MapAndGo2 ?

### Merge files with ConcatEmulator.py

- Merges all individual `.fastq` files, and 
- to each read-name line it adds a fake CELseq tag: `XXXXYYYY:XXXX:001`, where 001-999 is 
- CellID number, cell barcode (cbc) and UMI are in each read's name in a separate field: easy statistics

##### Usage

- Change `InputDir` in the file to your folder with all `.fastq` files.
- Output will be under `InputDir/map_files/` and
- it will contain a single, merged `.cbc.fastq` file and a filename-to-CellID index file: `Concatenated.CBC.fastq`.

### Map with BWA mem

-  Customise a former bash file for this purpose

### Get read counts by Tablator.SMARTseq2.py

-  Replace `Tablator.py` with `Tablator.SMARTseq2.py`


### Limitations

- It can only handle 1000 cells in one library
