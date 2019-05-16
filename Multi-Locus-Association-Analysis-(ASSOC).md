# Introduction

intro

## Graphical User Interface

![ASSOC](images/assoc.png)

| Label | Command | Description |
|-|-|-|
| VCF | --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| Phenotype | --pheno | specify phenotype data file <br> **REQUIRED** |
| Covariate | --covar | specify covariate data file for population structure bias correction <br> e.g. the eigenvectors of SNPLDB GSC |
||||
| Significance level | --alpha | significance level for association test <br> default: **0.05** |
| Pre-selection threshold | --preselect | specify the threshold in pre-selection for markers <br> default: **0.05** |
| Max. model R-square | --rsq | specify the maximum model r-square for multi-locus model <br> default: **0.95** |
| Multiple testing correction | --mtc | specify method for multiple testing correction (BON, FDR, HOLM) <br> normally not required for RTM-GWAS, default: **NONE** |
| OpenMP multithreading | --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to <br> control the number of threads |
| Genotype-enviroment interaction | --no-gxe | ignore GxE interaction effect <br> modeled by default in multi-locus model |
| | --out | output file prefix (for command line) <br> default: **rtm-gwas-assoc.out** |

## Command Line Example

```shell
rtm-gwas-assoc --openmp --vcf snpldb.vcf --pheno pheno.txt --covar gsc.evec --alpha 0.01
```
