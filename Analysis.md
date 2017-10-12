# SNPLDB construction

### Graphical User Interface

* Click `SNPLDB...` item in `Analysis` menu
* Specify genotype data file in `Data` section, and the predefined block file if available
* Adjust parameters in `Options` section
* Click `OK` button

### Command Line
```
usage: snpldb [options]
  --batch  <20000>          number of SNPs in a batch
  --blk  <>                 predefined block file
  --inform  <0.95>          minimum fraction of informative strong LD
  --llim  <70>              lower limit CI for strong LD
  --maf  <0.01>             minimum minor haplotype frequency
  --maxlen  <200000>        maximum length of blocks
  --out  <snpldb.out>       output file
  --recomb  <90>            upper limit CI for strong recombination
  --ulim  <98>              upper limit CI for string LD
  --vcf  <>                 VCF file
```

# Eigenvectors of SNPLDB GSC matrix

### Graphical User Interface

* Click `Eigen GSC...` item in `Analysis` menu
* Specify genotype data file in `Data` section
* Adjust the number of eigenvectors in `Options` section
* Click `OK` button

### Command Line

```
usage: gsc [options]
  --out  <gsc.out>          output file
  --top  <10>               number of eigenvectors
  --vcf  <>                 VCF file
```

# Association analysis

### Graphical User Interface

* Click `Association...` item in `Analysis` menu
* Specify genotype/phenotype/covairate data file in `Data` section, kinship is also required for LMM
* Adjust parameters in `Options` section, those parameters are only for the RTM-GWAS method
* Click `OK` button

### Command Line

    rtm-gwas assoc [options]

    Options

    --vcf/--hmp/--ped    <>
          Specify VCF/HapMap filename and PED/MAP filename prefix

    --pheno    <>
          Specify phenotype data filename

    --covar    <>
          Specify covariate data filename, e.g. eigenvectors of SNPLDB GSC matrix

    --kin    <>
          Specify kinship data filename for the LMM method

    --out    <appassoc>
          Output filename prefix

    --method    <RTM>
          Specify association analysis method, RTM/LM/LMM

    --maxqtl    <>
          Maximum number of QTLs for the RTM method

    --maxrsq    <0.99>
          Maximum model R-Square for the RTM method

    --alpha    <0.05>
          Significance level for the RTM method

    --preselect    <0.05>
          Threshold value for the pre-selection stage of the RTM method

    --multtest    <>
          Multiple testing correction, BON/FDR

    --sstype    <1>
          Sum of squares type for the RTM method

    --no-gxe
          Ignore GxE interaction effect


