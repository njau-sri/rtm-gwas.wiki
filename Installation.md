The pre-built binaries and sample data can be directly downloaded from https://github.com/njau-sri/rtm-gwas/releases. 

To build RTM-GWAS from source, please check the script file `build.sh` for more information.

### Required libraries

* BLAS/LAPACK

* OpenBLAS

* Boost

### Linux & Windows

build-rtm-gwas.sh

```
#!/bin/bash

rm -rf snpldb
rm -rf gsc
rm -rf assoc
rm -rf rtm-gwas

git clone https://github.com/njau-sri/snpldb.git
git clone https://github.com/njau-sri/gsc.git
git clone https://github.com/njau-sri/assoc.git
git clone https://github.com/njau-sri/rtm-gwas.git

cd snpldb
chmod +x build.sh
./build.sh lnx64 || exit 1
./build.sh win32 || exit 1
./build.sh win64 || exit 1

cd ../gsc
chmod +x build.sh
./build.sh lnx64 || exit 1
./build.sh win32 || exit 1
./build.sh win64 || exit 1

cd ../assoc
chmod +x build.sh
./build.sh lnx64 || exit 1
./build.sh win32 || exit 1
./build.sh win64 || exit 1

cd ../rtm-gwas
chmod +x build.sh
./build.sh lnx64 || exit 1
./build.sh win32 || exit 1
./build.sh win64 || exit 1

cp ../snpldb/snpldb-lnx64/snpldb     rtm-gwas-lnx64/
cp ../gsc/gsc-lnx64/gsc              rtm-gwas-lnx64/
cp ../assoc/assoc-lnx64/assoc        rtm-gwas-lnx64/
cp ../snpldb/snpldb-win32/snpldb.exe rtm-gwas-win32/
cp ../gsc/gsc-win32/gsc.exe          rtm-gwas-win32/
cp ../assoc/assoc-win32/assoc.exe    rtm-gwas-win32/
cp ../snpldb/snpldb-win64/snpldb.exe rtm-gwas-win64/
cp ../gsc/gsc-win64/gsc.exe          rtm-gwas-win64/
cp ../assoc/assoc-win64/assoc.exe    rtm-gwas-win64/

tar zcf ../rtm-gwas-lnx64.tar.gz rtm-gwas-lnx64
tar zcf ../rtm-gwas-win32.tar.gz rtm-gwas-win32
tar zcf ../rtm-gwas-win64.tar.gz rtm-gwas-win64

cd ..
```

### Mac OS X
