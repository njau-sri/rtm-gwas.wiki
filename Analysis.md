# SNPLDB construction

### Graphical User Interface

* Click `SNPLDB...` item in `Analysis` menu
* Specify genotype data file in `Data` section, and the predefined block file if available
* Adjust parameters in `Options` section
* Click `OK` button

### Command Line
```
usage: snpldb [options]
  --batch  <20000>          number of SNPs in a batch
  --blk  <>                 predefined block file
  --inform  <0.95>          minimum fraction of informative strong LD
  --llim  <70>              lower limit CI for strong LD
  --maf  <0.01>             minimum minor haplotype frequency
  --maxlen  <200000>        maximum length of blocks
  --out  <snpldb.out>       output file
  --recomb  <90>            upper limit CI for strong recombination
  --ulim  <98>              upper limit CI for string LD
  --vcf  <>                 VCF file
```

# Eigenvectors of SNPLDB GSC matrix

### Graphical User Interface

* Click `Eigen GSC...` item in `Analysis` menu
* Specify genotype data file in `Data` section
* Adjust the number of eigenvectors in `Options` section
* Click `OK` button

### Command Line

```
usage: gsc [options]
  --out  <gsc.out>          output file
  --top  <10>               number of eigenvectors
  --vcf  <>                 VCF file
```

# Association analysis

### Graphical User Interface

* Click `Association...` item in `Analysis` menu
* Specify genotype/phenotype/covairate data file in `Data` section, kinship is also required for LMM
* Adjust parameters in `Options` section, those parameters are only for the RTM-GWAS method
* Click `OK` button

### Command Line
```
usage: assoc [options]
  --alpha  <0.05>           significance level
  --covar  <>               covariate file
  --mtc  <>                 multiple testing correction, BON/FDR
  --out  <assoc.out>        output file
  --pheno  <>               phenotype file
  --preselect  <0.05>       pre-selection threshold
  --rsq  <0.99>             maximum model r-square
  --sstype  <1>             sum of squares type
  --vcf  <>                 VCF file
  --no-gxe                  ignore GxE interaction effect
```
