
## Downloading sequencing data from nextcloud.com by Utrecht Sequencing Facility 


1. Click the link in the email (a new window opens)
2. Copy the direct link
3. Open terminal and go to the directory where you want to download the file
4. run: `wget <link you just copied>`
5. run: `mv download download.tar.gz`
6. run: `tar –xvzf download.tar.gz`
7. cd  all the way in till you reach a directory called AVOxxx
8. You will see all files are in separate folders. Run the following on the command prompt `find . -mindepth 2 -type f -print -exec mv {} . \;`

## Issue: Adobe Illustrator cannot open R's output characters


"... I ran into this problem as well. On Mac OS X 10.8.2, simply copying AdobePiStd.otf from 
`/Library/Application Support/Adobe/PDFL/10.9/Fonts/AdobePiStd.otf`
to 
`/Library/Fonts/`
resolved the issue for all subsequent PDFs."

[source](http://stackoverflow.com/a/14966246)

#### Actually worked on OS X 10.11.4

`cp /Applications/Adobe\ InDesign\ CC\ 2015/Resources/pdfl/Resource/Fonts/AdobePiStd.otf /Library/Fonts/`


## Links
- [A screen ruler](http://www.piliapp.com/actual-size/cm-ruler/)


#### How to Embed:
`<EMBED 
SRC="tables/HPC_umc.md"
...>`

<EMBED 
SRC="./tables/HPC_umc.md"
...>



<br><br><br><br><br><br>
## SeqData: How to find your sequencing data in the weird named folders?

`ls -lhtr foldertrunk?suffix`  
? is for wildcard



