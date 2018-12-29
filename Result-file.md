# RTM-GWAS-ASSOC

### assoc.out.loc

A list of detected loci (marker names) for each trait.

| >Trait-1 |
|-|
| LDB_1_1000 |
| LDB_2_2000 |
| >Trait-2 |
| LDB_3_3000 |
| LDB_4_4000 |

### assoc.out.aov1 (.aov3)

Type I (III) ANOVA table of the final multi-locus model.

| >Trait-1 | | | | | |
|-|-|-|-|-|-|
| Source | DF | SS | MS | F | p |
| ... |

**R2 calculation**

R2_i = SSQ_i / SST

SST = SSQ_1 + SSQ_2 + ... + SSQ_n + SSE

SSQ_i, the sum of squares of i-th locus

SST, the total sum of squares

SSE, the sum of squares of error

### assoc.out.est

Model effect estimates (including allele effect).

| >Trait-1 | |
|-|-|
| Parameter | Estimate |
| ... |

### assoc.out.ps

p-value of each marker at the forward selection procedure.

| Locus | Chromosome | Position | ft |
|-|-|-|-|
| ... |
