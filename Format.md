# Genotype data

Genotype data must be in [VCF](https://vcftools.github.io/specs.html) file.

# Phenotype data

The phenotype data file is a white-space (SPACE/TAB) delimited file. The first row contains the column names, and each additional row contains all observation data associated with a single individual. The first column describes individual identifiers, while the following columns describe the phenotype data for a single trait. Missing data are represented by `"?"`, `"NA"` or `"."`. Phenotype data from  multiple environments and replicates is also supported, and columns representing the environment and replication should be named as `_ENV_` and `_BLK_`. For example:

| Indiv | T1 | T2 |
|-------|------|------|
| N1 | 28.8 | 25.9 |
| N2 | 17.8 | 17.6 |
| N3 | 16.2 | 16.5 |
| N4 | 14.7 | 14.1 |

# Covariate data

The covairate data file uses exactly the same format as phenotype data.

# Block definition

The predefined block file contains three columns, while each row defines a genomic block by specifying the chromosome, start and stop position.

|  |  |  |
|------|--------|--------|
| chr1 | 284861 | 284867 |
| chr1 | 510168 | 510203 |
| chr2 | 157842 | 158440 |
| chr2 | 273228 | 274160 |