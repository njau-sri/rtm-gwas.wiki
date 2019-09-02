# Genotype

Genotype data must be in the [Variant Call Format (VCF)](https://samtools.github.io/hts-specs/) format.

Note: conversion between genotype formats can be done with gconv (https://github.com/njau-sri/gconv).

# Phenotype

The phenotype data file is a white-space (SPACE/TAB) delimited file. The first row contains the column names, and each additional row contains all observation data associated with a single individual. The first column describes individual identifiers, while the following columns describe the phenotype data for a single trait. Missing data are represented by `"?"`, `"NA"` or `"."`. For example:

| Indiv | T1 | T2 |
|-|-|-|
| N1 | 28.8 | 25.9 |
| N2 | 17.8 | 17.6 |
| N3 | 16.2 | 16.5 |
| N4 | 14.7 | 14.1 |

Phenotype data from multiple environments and replicates is also supported, and columns representing the environment and replication should be named as `_ENV_` and `_BLK_`.

| Indiv | `_ENV_` | `_BLK_` | T1 | T2 |
|-|-|-|-|-|
| N1 | 2019 | 1 | 27.9 | 24.5 |
| N1 | 2019 | 2 | 26.5 | 25.0 |
| N1 | 2020 | 1 | 29.7 | 25.6 |
| N1 | 2020 | 2 | 28.5 | 24.8 |
| N2 | 2019 | 1 | 28.2 | 25.7 |
| N2 | 2019 | 2 | 29.3 | 23.5 |
| N2 | 2020 | 1 | 27.8 | 25.0 |
| N2 | 2020 | 2 | 27.6 | 25.4 |

# Covariate

The covariate data file uses exactly the same format as phenotype data.

# Genetic relationship matrix (GRM)

Genetic relationship matrix is a N\*N symmetric matrix and stored in N\*(N+1) table format, where the first column contains individual labels. Missing data is not allowed.

| N1 | 1 | 0.607 | 0.653 | 0.579 |
|-|-|-|-|-|
| N2 | 0.607 | 1 | 0.572 | 0.710 |
| N3 | 0.653 | 0.572 | 1 | 0.584 |
| N4 | 0.579 | 0.710 | 0.584 | 1 |

# Predefined genomic block file

The predefined block file contains three columns, while each row defines a genomic block by specifying the chromosome, start and stop position.

NOTE: overlapping block is not allowed!

| 1 | 284861 | 284867 |
|-|-|-|
| 1 | 510168 | 510203 |
| 2 | 157842 | 158440 |
| 2 | 273228 | 274160 |

# Gene coordinate file

SNPLDB may be constructed based on gene coordinates (unpublished), each row contains gene name, chromosome, start and stop position.

NOTE: overlapping gene is not allowed!

| Glyma.01G000100 | 1 | 27355 | 28320 |
|-|-|-|-|
| Glyma.01G000200 | 1 | 58975 | 67527 |
| Glyma.01G000300 | 1 | 67770 | 69968 |
| Glyma.01G000500 | 1 | 90289 | 91197 |
