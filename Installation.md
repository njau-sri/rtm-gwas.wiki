The pre-built binaries and sample data can be downloaded from:

https://github.com/njau-sri/rtm-gwas/releases

To build RTM-GWAS from source, compilation environment must be set up correctly.

CentOS 7 and macOS High Sierra are used to build RTM-GWAS.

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

Please check [hjbreg/blog#1](https://github.com/hjbreg/blog/issues/1) and [hjbreg/blog#2](https://github.com/hjbreg/blog/issues/2) for how to setup the compilation environment

Specify a valid target to compile

    ./install.sh <target>

Available targets are

* `win32`, targetting 32-bit Windows

* `win64`, targetting 64-bit Windows

* `glnx64`, targetting 64-bit GNU/Linux

* `macos`, targetting 64-bit macOS

