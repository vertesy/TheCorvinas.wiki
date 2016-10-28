## MapAndGo2 is here, and it's awesome!

1 click mapping

- Now it handles both CELseq1 and CELseq2 libraries
- CellID number, cell barcode (cbc) and UMI are in each read's name in a separate field: easy statistics

As compared to previous, we got

- Everything is in clean, concise python scripts
- 20% more unique transcripts (obviously less if oversequenced)
- mapping speed takes 7 minute for an average celSEQ library
- The whole pipeline takes around 15 min
- 48% smaller coutt (= TranscriptCount) table in file size (reading in R takes less time and memory)
- no `.sai` files generated
- More robust execution & less parameters to specify
