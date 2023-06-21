//
// Copyright (c) 2017 The Altra64 project contributors
// Portions (c) 2013 saturnu (Alt64) based on libdragon, Neo64Menu, ED64IO, libn64-hkz, libmikmod
// See LICENSE file in the project root for full license information.
//

#ifndef _STRLIB_H
#define	_STRLIB_H

#include "types.h"

enum strtrim_mode_t {
    STRLIB_MODE_ALL       = 0, 
    STRLIB_MODE_RIGHT     = 0x01, 
    STRLIB_MODE_LEFT      = 0x02, 
    STRLIB_MODE_BOTH      = 0x03
};

char *strcpytrim(char *d, // destination
                 char *s, // source
                 int mode,
                 char *delim
                 );

char *strtriml(char *d, char *s);
char *strtrimr(char *d, char *s);
char *strtrim(char *d, char *s); 
char *strstrlibkill(char *d, char *s);

char *triml(char *s);
char *trimr(char *s);
char *trim(char *s);
char *strlibkill(char *s);

void strhicase(char *str, u16 len);
u16 strcon(char *str1, char *str2, char *dst, u16 max_len);
u16 slen(char *str);
u16 scopy(char *src, char *dst);

u8 streq(char *str1, char *str2);
u8 streql(char *str1, char *str2, u16 len);

u16 strContain(char *target, char *str);

#endif
