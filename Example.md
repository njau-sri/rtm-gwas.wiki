# Data preparation

* Download `sample_data.zip`, unzip to get the genotype and phenotype data file
* Genotype data file in HapMap format, `sample_genotype.hmp.txt`
* Phenotype data file, `sample_phenotype.txt`

# SNPLDB marker construction

* In `Analysis` menu, click `SNPLDB...` item
* Specify HapMap file format, click `Browse...` button to choose `sample_genotype.hmp.txt`
* Click `OK` to start computing
* The output SNPLDB marker genotype data will be save to user home folder by default

# Eigenanalysis of the SNPLDB GSC matrix

* In `Analysis` menu, click `Eigen GSC...` item
* Specify VCF file format, click `Browse...` button to choose `appldb_*.vcf`
* Click `OK` to start computing
* The output GSC matrix and eigenvector file will be save to user home folder by default

# Association mapping using RTM-GWAS

* In `Analysis` menu, click `Association...` item
* Specify VCF file format, click `Browse...` button to choose `appldb_*.vcf`
* Specify phentype file, `sample_phenotype.txt`
* Specify covariate file as the eigenvector file, `appgsc_*.evec.txt`
* Specify multiple testing correction method to `BON`, although unnecessary
* Click `OK` to start computing
* The output QTL detection and model fit file will be save to user home folder by default
