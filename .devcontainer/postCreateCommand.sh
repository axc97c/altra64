# HACK to fix fatfs for our needs.
sed -i -- 's|#define FF_USE_STRFUNC	0|#define FF_USE_STRFUNC	1|g' libdragon/src/fatfs/ffconf.h

cd ./libdragon && ./build.sh
cd .. # exit libdragon dir.

cd ./lib

echo $N64_INST

# install libyaml
cd ./libyaml

exec autoreconf -fvi
CFLAGS="-std=gnu99 -march=vr4300 -mtune=vr4300 -I$N64_INST/mips64-elf/include" \
LDFLAGS="-L$N64_INST/mips64-elf/lib" \
./configure --prefix=$N64_INST/lib # --host=mips64-elf
make
make install

# cd ..
# # install libmad (custom version)
# cd ./libmad
# CFLAGS="-std=gnu99 -march=vr4300 -mtune=vr4300" \
# LDFLAGS="-L$N64_INST/mips64-elf/lib" \
# LIBS="-ldragon -lc -ldragonsys" \
# ./configure --host=mips64-elf --prefix=$N64_INST/lib
# make
# make install
