# Data preparation

* Download and extract `sample_data.tar.gz` to get the genotype and phenotype data file
* The genotype data file `geno.vcf` is in VCF format
* The phenotype data file is `pheno.txt`

# SNPLDB marker construction

* In `Analysis` menu, click `SNPLDB` item
* Specify HapMap file format, click `Browse...` button to choose `geno.vcf`
* Click `OK` to start computing
* The output SNPLDB marker genotype data will be saved to user home folder by default

# The SNPLDB GSC matrix

* In `Analysis` menu, click `GSC` item
* Specify VCF file format, click `Browse...` button to choose `snpldb.out.vcf`
* Click `OK` to start computing
* The output GSC matrix and eigenvector file will be saved to user home folder by default

# Association analysis

* In `Analysis` menu, click `Association` item
* Specify VCF file format, click `Browse...` button to choose `snpldb.out.vcf`
* Specify phenotype file, `pheno.txt`
* Specify covariate file as the eigenvector file, `gsc.out.evec`
* Click `OK` to start computing
* The output QTL detection and model fit file will be save to user home folder by default
