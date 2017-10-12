# SNPLDB construction

### Graphical User Interface

* Click `SNPLDB...` item in `Analysis` menu
* Specify genotype data file in `Data` section, and the predefined block file if available
* Adjust parameters in `Options` section
* Click `OK` button

### Command Line

    rtm-gwas ldb [options]

    Options

    --vcf/--hmp/--ped    <>
          Specify VCF/HapMap filename and PED/MAP filename prefix

    --out    <appldb>
          Output VCF filename prefix

    --mhf    <0.01>
          Minimum minor haplotype frequency for LD block

    --maxlen    <200000>
          Maximum length of LD block

    --low/--high    <0.7> <0.98>
          Low and high confidence interval for strong LD (Gabriel, et al. 2002)

    --rec    <0.9>
          Recombination high confidence interval for strong LD (Gabriel, et al. 2002)

    --frac    <0.95>
          Informative marker fraction for strong LD (Gabriel, et al. 2002)

    --block    <>
          Predefined block filename, each line with three column, chromosome, start and stop position

# Eigenvectors of SNPLDB GSC matrix

### Graphical User Interface

* Click `Eigen GSC...` item in `Analysis` menu
* Specify genotype data file in `Data` section
* Adjust the number of eigenvectors in `Options` section
* Click `OK` button

### Command Line

    rtm-gwas gsc [options]

    Options

    --vcf/--hmp/--ped    <>
          Specify VCF/HapMap filename and PED/MAP filename prefix

    --out    <appgsc>
          Output filename prefix

    --top    <10>
          Number of eigenvectors to be extracted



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


