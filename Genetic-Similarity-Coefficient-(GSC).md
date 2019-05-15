# Genetic Similarity Coefficient (GSC)

![GSC](images/gsc.png)

### Command Line Options

    usage: rtm-gwas-gsc [options]

| Option | Description |
|-|-|
| --out | output file prefix <br> default: **rtm-gwas-gsc.out** |
| --vcf | SNP genotype data file in VCF format (.vcf) <br> **REQUIRED** |
| --top | specify the number of eigenvectors in output <br> default: **10** |
| --openmp | enable OpenMP multithreading, use OMP_NUM_THREADS to <br> control the number of threads |
| --grm | specify the existing genetic relationship matrix file |
