# SNP Linkage Disequilibrium Block (SNPLDB)

### Command Line Options

    usage: rtm-gwas-snpldb [options]

| Option | Description |
|-|-|
| --out &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | output file prefix, defaults to **rtm-gwas-snpldb.out** |
| --vcf | **REQUIRED**, SNP genotype data file in VCF format (.vcf) |
| --maxlen | specify maximum length of blocks, defaults to **100000** |
| --maf | specify the minimum minor haplotype frequency, defaults to **0.01** |
| --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to control the number of threads |
| --block | if genomic block is predefined, use this option to specify the block information |
| --gene | if gene region is considered as a genomic block, use this option to specify gene coordinate information |
| --fam | if the population is RIL or NAM, use this option to specify the sample sizes in RIL/NAM, n1,n2,n3,... |
| --llim | lower limit CI threshold for strong LD, range [0,100], defaults to **70** |
| --ulim | upper limit CI threshold for string LD, range [0,100], defaults to **98** |
| --recomb | upper limit CI threshold for strong recombination, range [0,100], defaults to **90** |
| --inform | minimum fraction of informative strong LD, range [0,1], defaults to **0.95** |

