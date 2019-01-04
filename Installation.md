The pre-built binaries and sample data can be downloaded from:

https://github.com/njau-sri/rtm-gwas/releases

To build RTM-GWAS from source, compilation environment must be set up correctly.

CentOS 7 and macOS High Sierra are used to build RTM-GWAS.

Details are available at:

https://github.com/njau-sri/rtm-gwas/tree/master/deps

# Required compilers

* GCC C++/Fortran, https://gcc.gnu.org/

* MinGW GCC, https://github.com/msys2/msys2/wiki

* Visual Studio Community 2017 (Only for MKL on Windows), https://visualstudio.microsoft.com/vs/

# Required libraries

* BLAS/LAPACK, http://www.netlib.org/lapack/

* OpenBLAS, https://github.com/xianyi/OpenBLAS/

* MKL, https://software.intel.com/en-us/mkl

* Boost, http://www.boost.org/

* Qt, http://www.qt.io/

# Compile

Please check building script files for detail

https://github.com/njau-sri/rtm-gwas/blob/master/install-cross.sh

https://github.com/njau-sri/rtm-gwas/blob/master/install-macos.sh

**Compile for 64-bit Linux**

    ./install-cross.sh glnx64

**Compile for 64-bit Windows**

    ./install-cross.sh win64

**Compile for 32-bit Windows**

    ./install-cross.sh win32

**Compile for macOS**

    ./install-macos.sh

