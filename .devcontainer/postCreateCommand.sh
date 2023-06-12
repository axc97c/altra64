# HACK to fix fatfs for our needs.
sed -i -- 's|#define FF_USE_STRFUNC	0|#define FF_USE_STRFUNC	1|g' libdragon/src/fatfs/ffconf.h

cd ./libdragon && ./build.sh
cd .. # exit libdragon dir.

cd ./lib && chmod +x ./build.sh && ./build.sh
