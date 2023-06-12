# HACK to fix fatfs for our needs.
# sed -i -- 's|#define FF_USE_STRFUNC	0|#define FF_USE_STRFUNC	1|g' libdragon/src/fatfs/ffconf.h

cd ./libdragon && ./build.sh
cd .. # exit libdragon dir.

cd ./lib

# install libyaml
cd ./libyaml

ls

sh ./bootstrap CFLAGS="-std=gnu99 -march=vr4300 -mtune=vr4300" LDFLAGS="-L$N64_INST/lib -Tn64.ld" LIBS="-ldragon -lc -ldragonsys"
./configure --host=mips64-elf --prefix=$N64_INST
make
make install

# cd ..
# # install libmad (custom version)
# cd ./libmad
# #export PATH=$PATH:$N64_INST/bin
# CFLAGS="-std=gnu99 -march=vr4300 -mtune=vr4300" \
# LDFLAGS="-L$N64_INST/lib -Tn64ld.x" \
# LIBS="-ldragon -lc -ldragonsys" \
# ./configure --host=mips64-elf --prefix=$N64_INST
# make
# make install