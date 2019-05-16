The RTM-GWAS procedure basicly has three steps

## Step 1: Construct SNPLDBs from genome-wide SNPs

### Introduction

intro

### Graphical User Interface

![SNPLDB](images/snpldb.png)

| Label | Command | Description |
|-|-|-|
| VCF | --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| Gene | --gene | if gene region is considered as a genomic block, use this option to specify gene coordinate information |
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
| | --out | output file prefix (for command line) <br> default: **rtm-gwas-snpldb.out** |

### Command Line Example

```shell
rtm-gwas-snpldb --openmp --vcf snp.vcf --maxlen 100000 --maf 0.01
```


## Step 2: Compute eigenvectors of SNPLDB GSC matrix



## Step 3: Perform association analysis using multi-locus multi-allele model

