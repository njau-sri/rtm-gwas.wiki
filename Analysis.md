# SNPLDB CONSTRUCTION

### Command Line

    rtm-gwas ldb [options]
    Options
    --vcf/--hmp/--ped/    Specify VCF/HapMap filename and PED/MAP filename prefix
    --out                 Output filename prefix
    --mhf                 Minimum minor haplotype frequency for LD block, default 0.01
    --maxlen              Maximum length of LD block, default 200000 bp
    --low/--high          Low and high confidence interval for strong LD, default 0.7, 0.98 (Gabriel, et al. 2002)
    --rec                 Recombination high confidence interval for strong LD, default 0.9 (Gabriel, et al. 2002)
    --frac                Informative marker fraction for strong LD, default 0.9 (Gabriel, et al. 2002)
    --block               Predefined block filename, each line with three column, chromosome, start and stop position

# EIGENANALYSIS OF GSC MATRIX

    rtm-gwas gsc [options]
    Options
    --vcf/--hmp/--ped/    Specify VCF/HapMap filename and PED/MAP filename prefix
    --out                 Output filename prefix
    --top                 Number of eigenvectors to be extracted

### Command Line

# ASSOCIATION ANALYSIS

### Command Line

   rtm-gwas assoc
