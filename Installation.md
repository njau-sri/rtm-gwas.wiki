The pre-built binaries and sample data can be downloaded from:

https://github.com/njau-sri/rtm-gwas/releases

To build RTM-GWAS from source, compilation environment must be set up correctly.

CentOS 7 and macOS High Sierra are used to build RTM-GWAS.

Details are available at:

https://github.com/njau-sri/rtm-gwas/tree/master/deps

# Required compilers

### C++ compiler

A modern C++ compiler with C++11 support

* GCC, https://gcc.gnu.org/

* LLVM, http://clang.llvm.org/

* Visual Studio, https://visualstudio.microsoft.com/vs/

# Required libraries

### LAPACK

* NETLIB LAPACK, http://www.netlib.org/lapack/

* OpenBLAS, https://github.com/xianyi/OpenBLAS/

* MKL, https://software.intel.com/en-us/mkl

### Boost

http://www.boost.org/

### Qt

http://www.qt.io/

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

