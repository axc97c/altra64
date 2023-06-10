cd ./libdragon && ./build.sh
cd ..
cd ./lib

# install libyaml
cd ./libyaml

./bootstrap
# #$(N64_INST) converterd to $N64_INST below otherwise it will not run on WSFL
# #export PATH=$PATH:$N64_INST/bin
# CFLAGS="-std=gnu99 -march=vr4300 -mtune=vr4300" \
# LDFLAGS="-L$N64_INST/lib -Tn64ld.x" \
# LIBS="-ldragon -lc -ldragonsys" \
./configure --host=mips64-elf --with-cpu=mips64vr4300 --prefix=$N64_INST
make
make install

cd ..
# install libmad (custom version)
cd ./libmad
# #export PATH=$PATH:$N64_INST/bin
# CFLAGS="-std=gnu99 -march=vr4300 -mtune=vr4300" \
# LDFLAGS="-L$N64_INST/lib -Tn64ld.x" \
# LIBS="-ldragon -lc -ldragonsys" \
./configure --host=mips64-elf --with-cpu=mips64vr4300 --prefix=$N64_INST
make
make install
