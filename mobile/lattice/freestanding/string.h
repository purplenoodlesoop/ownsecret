// The two functions of the C library that the lattice code calls, for the web,
// where there is no C library. The compiler makes one instruction of each.

#ifndef OWNSECRET_FREESTANDING_STRING_H
#define OWNSECRET_FREESTANDING_STRING_H

#include <stddef.h>

#define memcpy __builtin_memcpy
#define memset __builtin_memset

#endif
