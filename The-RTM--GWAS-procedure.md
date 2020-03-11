### The RTM-GWAS procedure is characterized with the following key points:

* SNPLDB genome markers with multiple alleles

* two-stage association analyses, i.e., association analysis under single-locus model for pre-selection of markers and stepwise regression analysis under multi-locus model for genome-wide QTL-allele detection

* population structure correction using GSC matrix calculated from  ultiallelic markers

* normal built-in experiment-wise significance criterion, and the total genotype contribution of detected loci were limited to trait heritability

### The computation consists of three steps:

1) Construct SNPLDBs from genome-wide SNPs

2) Compute eigenvectors of SNPLDB GSC matrix

3) Perform association analysis using multi-locus multi-allele model

## Step 1: Construct SNPLDBs from genome-wide SNPs

intro

### Graphical User Interface

![snpldb.png](img/snpldb.png)

| Label | Command | Description |
|-|-|-|
| VCF | --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| Gene | --gene | **[experimental]** if gene region is considered as a genomic block, use this option to specify gene coordinate information |
| Block | --block | if genomic block is predefined, use this option to specify the block information |
| RILs | --fam | if the population is RIL or NAM, use this option to specify the sample sizes in RIL/NAM, n1,n2,n3,... |
||||
| Min. minor haplotype frequency | --maf | specify the minimum minor haplotype frequency <br> default: **0.01** |
| Max. length of blocks | --maxlen | specify maximum length of blocks <br> default: **100000** |
| Lower limit CI for strong LD | --llim | lower limit CI threshold for strong LD <br> range: [0,100], default: **70** |
| Upper limit CI for strong LD | --ulim | upper limit CI threshold for string LD <br> range: [0,100], default: **98** |
| Upper limit CI for strong recombination | --recomb | upper limit CI threshold for strong recombination <br> range: [0,100], default: **90** |
| Min. fraction of informative strong LD | --inform | minimum fraction of informative strong LD <br> range: [0,1], default: **0.95** |
| OpenMP multithreading | --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to <br> control the number of threads |
| | --out | output file prefix (for command line) <br> default: **snpldb.out** |

### Command Line Example

```shell
rtm-gwas-snpldb --openmp --vcf snp.vcf --maxlen 100000 --maf 0.01
```

## Step 2: Compute eigenvectors of SNPLDB GSC matrix

intro

### Graphical User Interface

![gsc.png](img/gsc.png)

| Label | Command | Description |
|-|-|-|
| VCF | --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| GRM | --grm | specify the existing genetic relationship matrix file |
||||
| Number of eigenvectors | --top | specify the number of eigenvectors in output <br> default: **10** |
| OpenMP multithreading | --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to control the number of threads |
| | --out | output file prefix (only for command line) <br> default: **gsc.out** |

### Command Line Example

```shell
rtm-gwas-gsc --openmp --vcf snpldb.vcf
```

## Step 3: Perform association analysis using multi-locus multi-allele model

intro

### Graphical User Interface

![assoc.png](img/assoc.png)

| Label | Command | Description |
|-|-|-|
| VCF | --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| Phenotype | --pheno | specify phenotype data file <br> **REQUIRED** |
| Covariate | --covar | specify covariate data file for population structure bias correction <br> e.g. the eigenvectors of SNPLDB GSC |
||||
| Significance level | --alpha | significance level for association test <br> default: **0.05** |
| Pre-selection threshold | --preselect | specify the threshold in pre-selection for markers <br> default: **0.05** |
| Max. model R-square | --rsq | specify the maximum model r-square for multi-locus model <br> default: **0.95** |
| Multiple testing correction | --mtc | specify method for multiple testing correction (BON, FDR) <br> normally not required for RTM-GWAS, default: **NONE** |
| OpenMP multithreading | --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to <br> control the number of threads |
| Genotype-enviroment interaction | --no-gxe | ignore GxE interaction effect <br> modeled by default in multi-locus model |
| | --out | output file prefix (for command line) <br> default: **assoc.out** |

### Command Line Example

```shell
rtm-gwas-assoc --openmp --vcf snpldb.vcf --pheno pheno.txt --covar gsc.evec --alpha 0.01
```
