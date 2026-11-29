/*
Name           : utsname_test.c
Description    : Simple test code for Windows version of uname function for building with MinGW-w64.
Author         : Cesare Guardino
Last modified  : 29 November 2026
Notes          : Partly derived from code in cgx.c.

Copyright (C) 2016 General Electric Company
Copyright (C) 2022-2026 Cesare Guardino
*/

#include <stdio.h>
#include <sys/utsname.h>

int main() {
    struct utsname  cursys[1];
    uname (cursys);
    printf ("on a %s machine, ", cursys->sysname);
    printf ("nodename %s, ", cursys->nodename);
    printf ("release %s, ", cursys->release);
    printf ("version %s, ", cursys->version);
    printf ("machine %s \n", cursys->machine);
}
