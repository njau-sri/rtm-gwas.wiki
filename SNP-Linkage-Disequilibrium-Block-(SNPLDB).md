# SNP Linkage Disequilibrium Block (SNPLDB)

![SNPLDB](images/snpldb.png)

### Command Line Options

    usage: rtm-gwas-snpldb [options]

| Option | Description |
|-|-|
| --out | output file prefix <br> default: **rtm-gwas-snpldb.out** |
| --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| --maxlen | specify maximum length of blocks <br> default: **100000** |
| --maf | specify the minimum minor haplotype frequency <br> default: **0.01** |
| --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to <br> control the number of threads |
| --block | if genomic block is predefined, use this option to specify the <br> block information |
| --gene | if gene region is considered as a genomic block, use this <br> option to specify gene coordinate information |
| --fam | if the population is RIL or NAM, use this option to specify the <br> sample sizes in RIL/NAM, n1,n2,n3,... |
| --llim | lower limit CI threshold for strong LD <br> range: [0,100], default: **70** |
| --ulim | upper limit CI threshold for string LD <br> range: [0,100], default: **98** |
| --recomb | upper limit CI threshold for strong recombination <br> range: [0,100], default: **90** |
| --inform | minimum fraction of informative strong LD <br> range: [0,1], default: **0.95** |

