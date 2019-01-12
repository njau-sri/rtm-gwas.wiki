# Download Tutorial Data

_RTM-GWAS_Tutorial_Data.zip_

https://sourceforge.net/projects/rtm-gwas/files/tutorial/

[![Download Tutorial Data](https://a.fsdn.com/con/app/sf-download-button)](https://sourceforge.net/projects/rtm-gwas/files/tutorial/)

# Using Command-Line User Interface

### 1. Controlling the number of threads

    export OMP_NUM_THREADS=4

### 2. Constructing SNPLDB marker

    rtm-gwas-snpldb --openmp --vcf snp.vcf

### 3. Computing eigenvectors of GSC matrix

    rtm-gwas-gsc --vcf rtm-gwas-snpldb.out.vcf

### 4. Performing association analysis

    rtm-gwas-assoc --openmp --vcf rtm-gwas-snpldb.out.vcf --pheno pheno.txt --covar rtm-gwas-gsc.out.evec

# Using Graphical User Interface

Launch `rtm-gwas-gui`

### 1. Constructing SNPLDB marker

In menu **Analysis**, click **SNPLDB** item

In **VCF** field, click **Browse...** button to choose `SNP` genotype data file in VCF format 

Click **OK** to start computing

### 2. Computing eigenvectors of GSC matrix

In menu **Analysis**, click **GSC** item

In **VCF** field, click **Browse...** button to choose `SNPLDB` genotype data file in VCF format 

Click **OK** to start computing

### 3. Performing association analysis

In menu **Analysis**, click **Association** item

In **VCF** field, click **Browse...** button to choose `SNPLDB` genotype data file in VCF format

In **Phenotype** field, click **Browse...** button to choose phenotype data file

In **Covariate** field, click **Browse...** button to choose covariate data file

Click **OK** to start computing
