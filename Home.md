Welcome to the RTM-GWAS wiki!

# Install

RTM-GWAS runs on Linux, Microsoft Windows and Mac OS X. The pre-built binaries and sample data can be directly downloaded from <https://github.com/njau-sri/rtm-gwas/releases>. Please see the script file `build.sh` for more information about building RTM-GWAS from source code.

Update: In the new version, RTM-GWAS modules were seperated into different repositories. Now, this repository only contains the source codes of graphical user interface. Therefore, to build the RTM-GWAS software, each module should be built in advance, and then pack all executable binaries into one folder.

- [snpldb](https://github.com/njau-sri/snpldb): the SNPLDB module for SNP linkage disequilibrium blocks construction

- [gsc](https://github.com/njau-sri/gsc): the genetic similarity coefficient (GSC) module for computing the GSC matrix and its eigenvectors based on genome-wide SNPLDBs

- [assoc](https://github.com/njau-sri/assoc): the association analysis module for association analysis using two-stage multi-locus multi-allele model

# Usage

RTM-GWAS runs both with graphical user interface (GUI) and command-line interface (CLI).

To launch GUI, simply double click the executable GUI program `rtm-gwas.exe` on Microsoft Windows, `rtm-gwas.app` on Mac OS X. For Linux, the Qt4 runtime library should be installed to system (e.g. `yum install qt`), and then launch `rtm-gwas-gui`.

To launch CLI, directly execute `rtm-gwas.exe` on Microsoft Windows, `rtm-gwas` on Mac OS X and Linux.

# PROPOSED GWAS PROCEDURE

### 1. Construct SNPLDB marker from SNP marker

### 2. Calculate eigenvectors of SNPLDB GSC matrix

### 3. Perform association analysis

# INTEGRATED LM AND LMM ANALYSIS

The simple linear model (LM) and linear mixed model (LMM) were integrated in RTM-GWAS software. The LMM method was implemented with EMMAX algorithm.

# GENOTYPE DATA MANAGEMENT AND SUMMARY

RTM-GWAS provides genotype data file conversion between VCF, PED/MAP and HapMap with basic filtering function. In addition, RTM-GWAS can also compute genotype summary information on locus, allele and individual level.
