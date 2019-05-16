# Introduction

intro

## Graphical User Interface

![GSC](images/gsc.png)

| Label | Command | Description |
|-|-|-|
| VCF | --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| GRM | --grm | specify the existing genetic relationship matrix file |
||||
| Number of eigenvectors | --top | specify the number of eigenvectors in output <br> default: **10** |
| OpenMP multithreading | --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to <br> control the number of threads |
| | --out | output file prefix (only for command line) <br> default: **rtm-gwas-gsc.out** |

### Command Line Example

```shell
rtm-gwas-gsc --openmp --vcf snpldb.vcf
```

