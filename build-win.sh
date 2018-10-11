#!/bin/bash

TOP=$(pwd)

# CROSS=i686-w64-mingw32-
CROSS=x86_64-w64-mingw32-

rm -rf snpldb
git clone https://github.com/njau-sri/snpldb.git

rm -rf gsc
git clone https://github.com/njau-sri/gsc.git

rm -rf assoc
git clone https://github.com/njau-sri/assoc.git

rm -rf rtm-gwas
git clone https://github.com/njau-sri/rtm-gwas.git

cd ${TOP}/snpldb
${CROSS}g++ *.cpp -o snpldb.exe -s -O2 -std=c++11 -static

cd ${TOP}/gsc
${CROSS}g++ *.cpp -o gsc.exe -s -O2 -std=c++11 -static -llapack -lrefblas -lgfortran -lquadmath

cd ${TOP}/assoc
${CROSS}g++ *.cpp -o assoc.exe -s -O2 -std=c++11 -static -lopenblas -lgfortran -lquadmath

cd ${TOP}/rtm-gwas
${CROSS}qmake-qt4
make release
${CROSS}strip -s rtm-gwas.exe

cd ${TOP}
mkdir rtm-gwas-bin
cp ${TOP}/snpldb/snpldb.exe rtm-gwas-bin/
cp ${TOP}/gsc/gsc.exe rtm-gwas-bin/
cp ${TOP}/assoc/assoc.exe rtm-gwas-bin/
cp ${TOP}/rtm-gwas/rtm-gwas.exe rtm-gwas-bin/
tar zcf rtm-gwas-bin.tar.gz rtm-gwas-bin
