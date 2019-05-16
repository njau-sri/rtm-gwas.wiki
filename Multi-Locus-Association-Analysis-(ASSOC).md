## Graphical User Interface

![ASSOC](images/assoc.png)

| Label | Command | | Label | Command |
|-|-|-|-|-|
| VCF | --vcf | | Significance level | --alpha | 
| Phenotype | --pehno | | Pre-selection threshold | --preselect |
| Covariate | --covar | | Max. model R-square | --rsq |
| | | | Multiple testing correction | --mtc |
| | | | OpenMP multithreading | --openmp |
| | | | Genotype-enviroment interaction | --no-gxe |

Please check the following for detail.

## Command Line Options

| Option | Description |
|-|-|
| --out | output file prefix <br> default: **rtm-gwas-assoc.out** |
| --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| --pheno | specify phenotype data file <br> **REQUIRED** |
| --covar | specify covariate data file for population structure bias correction <br> e.g. the eigenvectors of SNPLDB GSC |
| --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to <br> control the number of threads |
| --alpha | significance level for association test <br> default: **0.05** |
| --rsq | specify the maximum model r-square for multi-locus model <br> default: **0.95** |
| --no-gxe | ignore GxE interaction effect <br> modeled by default in multi-locus model |
| --preselect | specify the threshold in pre-selection for markers <br> default: **0.05** |
| --mtc | specify method for multiple testing correction (BON, FDR, HOLM) <br> normally not required for RTM-GWAS, default: **NONE** |

### Command Line Example
```
rtm-gwas-assoc --openmp --vcf snpldb.vcf --pheno pheno.txt --covar gsc.evec --alpha 0.01
```