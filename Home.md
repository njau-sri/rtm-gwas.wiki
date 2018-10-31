# RTM-GWAS

He J, Meng S, Zhao T, Xing G, Yang S, Li Y, Guan R, Lu J, Wang Y, Xing Q, Yang B, Gai J (2017) An innovative procedure of genome-wide association analysis fits studies on germplasm population and plant breeding. Theor Appl Genet. doi: [10.1007/s00122-017-2962-9](https://doi.org/10.1007/s00122-017-2962-9)

## Install

RTM-GWAS runs on Linux, Microsoft Windows, and Mac OS X. The pre-built binaries and sample data can be directly downloaded from <https://github.com/njau-sri/rtm-gwas/releases>. Please check the [Installation Guide](https://github.com/njau-sri/rtm-gwas/wiki/Installation) for information about building RTM-GWAS from source.

Update 2018-10-31: In the new version, RTM-GWAS modules were separated into different repositories. Now, this repository contains only building scripts.

- [rtm-gwas-snpldb](https://github.com/njau-sri/rtm-gwas-snpldb): the SNPLDB module for SNP linkage disequilibrium blocks construction

- [rtm-gwas-gsc](https://github.com/njau-sri/rtm-gwas-gsc): the genetic similarity coefficient (GSC) module for computing the GSC matrix and its eigenvectors based on genome-wide SNPLDBs

- [rtm-gwas-assoc](https://github.com/njau-sri/rtm-gwas-assoc): the association analysis module for association analysis using two-stage multi-locus multi-allele model

- [rtm-gwas-gui](https://github.com/njau-sri/rtm-gwas-gui): the graphical user interface

Update 2017-10-12: In the new version, RTM-GWAS modules were separated into different repositories. Now, this repository contains only the source code of graphical user interface. Therefore, to build the RTM-GWAS software, each module should be built in advance, and then pack all executable binaries into one folder.

- [snpldb](https://github.com/njau-sri/snpldb): the SNPLDB module for SNP linkage disequilibrium blocks construction

- [gsc](https://github.com/njau-sri/gsc): the genetic similarity coefficient (GSC) module for computing the GSC matrix and its eigenvectors based on genome-wide SNPLDBs

- [assoc](https://github.com/njau-sri/assoc): the association analysis module for association analysis using two-stage multi-locus multi-allele model

## Usage

RTM-GWAS runs both with graphical user interface (GUI) and command-line interface (CLI).

To launch GUI, double-click the executable GUI program `rtm-was`.

To launch CLI, execute each module binary `snpldb`, `gsc`, `assoc`, respectively.

## The RTM-GWAS procedure

1. Construct SNPLDBs from genome-wide SNPs

2. Compute eigenvectors of SNPLDB GSC matrix

3. Perform association analysis using multi-locus multi-allele model
