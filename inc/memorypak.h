//
// Copyright (c) 2017 The Altra64 project contributors
// See LICENSE file in the project root for full license information.
//

#ifndef _CONTROLLERPAK_H
#define	_CONTROLLERPAK_H

//TODO: not sure if this is correct!!!
extern char *cpak_save_path;

int file_to_mpk(surface_t *disp, char *filename);
void mpk_to_file(surface_t *disp, char *mpk_filename, int quick);
void view_mpk_file(surface_t *disp, char *mpk_filename);
void view_mpk(surface_t *disp);

#endif
