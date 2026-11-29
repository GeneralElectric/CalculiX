# Third-Party Notices

This document lists third-party software included in or used by the Windows
x64 CalculiX 2.24 package.

The license texts and copyright notices below are included for attribution
and distribution. They are not modified. Where a license requires source
code, refer to the corresponding upstream source package and the build
instructions in this repository.

## Package components

| Component | Version | Copyright / attribution | License |
|---|---|---|---|
| CalculiX CCX | 2.24 | Copyright (C) 1998-2026 Guido Dhondt | GNU General Public License, version 2 |
| CalculiX CGX | 2.24 | Copyright (C) 1996 Klaus Wittig | GNU General Public License, version 2 |
| Reference-LAPACK and reference BLAS | 3.12.1 | Copyright (c) 1992-2023 University of Tennessee and University of Tennessee Research Foundation; 2000-2023 University of California, Berkeley; 2006-2023 University of Colorado Denver | BSD 3-Clause |
| LAPACKE | 3.12.1 | Copyright (c) 2012, Intel Corporation | BSD 3-Clause |
| ARPACK | 96 | Copyright (c) 2001, Rice University; D.C. Sorensen, R.B. Lehoucq, C. Yang, and K. Maschhoff | Rice BSD Software License |
| SPOOLES | 2.2 | Developed by members of the Mathematics and Engineering Analysis Unit of Boeing Phantom Works | Public domain |
| Pthreads-win32 | 2.9.1 | Copyright (C) 1998 John E. Bossom; Copyright (C) 1999, 2006 Pthreads-win32 contributors; Copyright (C) 2001, 2006 Ross P. Johnson | GNU Lesser General Public License, version 2.1 |
| GLUT | 3.7.6 | Copyright 1994-1996 Mark J. Kilgard | Mark J. Kilgard GLUT notice |
| MinGW-w64 runtime and GCC runtime | 4.8.2 | MinGW-w64 project and GCC project | MinGW-w64/GCC licenses and runtime exceptions |
| MSYS and dos2unix utilities | Package-specific | Their respective upstream copyright holders | GNU/GPL, BSD, and package-specific licenses |

## License files

The complete license texts distributed with this package are in the
`licenses/` directory:

- `GPL-2.0.txt`
- `LGPL-2.1.txt`
- `LAPACK-3.12.1.txt`
- `LAPACKE-3.12.1.txt`
- `ARPACK.txt`
- `SPOOLES.txt`
- `PTHREADS-WIN32-COPYING.txt`
- `GLUT.txt`
- `MINGW-W64.txt`
- `GCC-GPL-3.0.txt`
- `GCC-RUNTIME.txt`
- `LICENSE_MINGW.txt`
- `DOS2UNIX.txt`

## Notes

- The `GPL-2.0.txt` file applies to CalculiX CCX and CGX source code.
- The LAPACK license applies to the Reference-LAPACK and reference BLAS
  libraries built in the 2.24 Windows build.
- Pthreads-win32 is distributed under LGPL 2.1. The package's LGPL notice
  and copyright notice are reproduced in `PTHREADS-WIN32-COPYING.txt` and
  `LGPL-2.1.txt`.
- SPOOLES 2.2 is released into the public domain; the upstream notice is
  reproduced in `SPOOLES.txt`.
- MinGW-w64 and GCC runtime libraries are distributed with the package.
  Their licensing is recorded separately from the upstream application
  licenses.
