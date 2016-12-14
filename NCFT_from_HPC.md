## Copying a folder from HPC to a remote FTP server

For some reason, we couldn't make the standard `ftp` command  to work, so we used `ncftp`.

#### On HPC, type:
`ncftp`  

#### Once running, type`open -u USERNAME HOST_ADDRESS`:
`open -u abel 129.125.161.83`  

#### Navigate to the directory of interest, then execute `put -R localdir`:
`put -R /hpc/hub_oudenaarden/Abel/CeleTomo/elegans/`

Yay!