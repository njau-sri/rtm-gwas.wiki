# GENOTYPE DATA MANAGEMENT

This function provides VCF/PED/HapMap format conversion with basic data filtering.

### Graphic User Interface

* In `Tools` menu, click `Genotype...` item
* Select genotype file format and click `Browse...` to choose genotype file
* Change output format to expected format, default to VCF
* Adjust filtering parameters
* Click `OK`

### Command Line

    rtm-gwas data [options]

    Options

    --vcf/--hmp/--ped    <>
          Specify VCF/HapMap filename and PED/MAP filename prefix

    --out    <appdata>
          Output filename prefix

    --format    <vcf>
          Output file format

    --ind   <>
          Individual list file

    --loc   <>
          Locus list file

    --maf    <0>
    --het    <1>
    --mind   <1>
    --mloc   <1>
    --min-alleles    <0>
    --max-alleles    <255>
    --diploid
    
    

# GENOTYPE DATA SUMMARY

### Graphic User Interface

* In `Tools` menu, click `Summary...` item
* Select genotype file format and click `Browse...` to choose genotype file
* Adjust data summary level, locus, allele or individual level
* Click `OK`

### Command Line

    rtm-gwas sum [options]

    Options

    --vcf/--hmp/--ped    <>
          Specify VCF/HapMap filename and PED/MAP filename prefix

    --out    <appsum>
          Output filename prefix

    --allele
          Output allele level statistics

    --indiv
          Output individual level statistics