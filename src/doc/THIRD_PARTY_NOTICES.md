# Third-Party Notices

This document lists third-party software included in or used by the Windows
x64 CalculiX 2.24 package.

The license texts and copyright notices below are included for attribution
and distribution. They are not modified. The release includes the CCX and
CGX source archives and their Windows build patches under `doc/sources/`.

## Package components

| Component | Version | Copyright / attribution | License |
|---|---|---|---|
| CalculiX CCX | 2.24 | Copyright (C) 1998-2026 Guido Dhondt | GNU General Public License, version 2 |
| CalculiX CGX | 2.24 | Copyright (C) 1996 Klaus Wittig | GNU General Public License, version 2 |
| CGX libSNL | Included with CGX 2.24 | Copyright 2003-2006 Scott A.E. Lanham | GNU General Public License, version 2 or later |
| CGX trackball | Included with CGX 2.24 | Copyright 1993, 1994 Silicon Graphics, Inc. | Silicon Graphics permission notice |
| Reference-LAPACK and reference BLAS | 3.12.1 | Copyright (c) 1992-2023 University of Tennessee and University of Tennessee Research Foundation; 2000-2023 University of California, Berkeley; 2006-2023 University of Colorado Denver | BSD 3-Clause |
| LAPACKE | 3.12.1 | Copyright (c) 2012, Intel Corporation | BSD 3-Clause |
| ARPACK | 96 | Copyright (c) 2001, Rice University; D.C. Sorensen, R.B. Lehoucq, C. Yang, and K. Maschhoff | Rice BSD Software License |
| SPOOLES | 2.2 | Developed by members of the Mathematics and Engineering Analysis Unit of Boeing Phantom Works | Public domain |
| Pthreads-win32 | 2.9.1 | Copyright (C) 1998 John E. Bossom; Copyright (C) 1999, 2006 Pthreads-win32 contributors; Copyright (C) 2001, 2006 Ross P. Johnson | GNU Lesser General Public License, version 2.1 |
| GLUT | 3.7.6 | Copyright 1994-1996 Mark J. Kilgard | Mark J. Kilgard GLUT notice |
| MinGW-w64 runtime and GCC runtime | 4.8.2 | MinGW-w64 project and GCC project | MinGW-w64/GCC licenses and runtime exceptions |
| MSYS2 runtime (`msys-2.0.dll`) | 3.1.6 | Cygwin and MSYS2 contributors | Cygwin API source: LGPLv3 or later; MSYS2 package metadata: GPL (see note) |
| GNU Coreutils (`rm.exe`, `tail.exe`, `tee.exe`) | 8.32 | Free Software Foundation, Inc. | GNU General Public License, version 3 |
| GNU libiconv runtime (`msys-iconv-2.dll`) | Bundled with MSYS2 runtime | GNU project | GNU Lesser General Public License, version 2.1 or later |
| GNU gettext runtime (`msys-intl-8.dll`) | Bundled with MSYS2 runtime | GNU project | GNU Lesser General Public License, version 2.1 or later |
| dos2unix (`unix2dos.exe`) | 7.4.1 | Copyright (C) 2009-2019 Erwin Waterlander and other contributors | FreeBSD-style 2-clause license |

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
- `MINGW-W64-RUNTIME.txt`
- `SGI-TRACKBALL.txt`
- `GCC-GPL-3.0.txt`
- `LGPL-3.0.txt`
- `CYGWIN-LINKING-EXCEPTION.txt`
- `GCC-RUNTIME.txt`
- `DOS2UNIX.txt`

## Source availability

- The release's `utils/sources/` directory contains the GNU Coreutils 8.32
  source archive, pinned MSYS2 package recipe, and compatibility patch.
- The release's `doc/sources/` directory contains the CCX and CGX source
  archives and the corresponding Windows build patches for the versions in
  the package.
- The release's `utils/sources/` directory also contains the
  Pthreads-win32 2.9.1 source archive and the `sched.h` overlay used by this
  build.
- The MSYS2 runtime's source is based on the Cygwin
  [`cygwin-3_1_6-release` source tag](https://sourceware.org/git/newlib-cygwin.git)
  and the patches in the [pinned MSYS2 runtime recipe](https://github.com/msys2/MSYS2-packages/tree/63bc219cc8e08fd94aa5663026c896bdfa39214e/msys2-runtime).
- The pinned [dos2unix 7.4.1 package recipe](https://github.com/msys2/MSYS2-packages/tree/2d2e57044ea71f2ad372f851ba89633a46e979cc/dos2unix)
  identifies its upstream source archive and checksum.

## Notes

- The `GPL-2.0.txt` file applies to CalculiX CCX and CGX source code.
- The GNU GPLv3 text in `GCC-GPL-3.0.txt` applies to GCC and Coreutils.
- The LAPACK license applies to the Reference-LAPACK and reference BLAS
  libraries built in the 2.24 Windows build.
- Pthreads-win32 is distributed under LGPL 2.1. The package's LGPL notice
  and copyright notice are reproduced in `PTHREADS-WIN32-COPYING.txt` and
  `LGPL-2.1.txt`.
- `LGPL-2.1.txt` also applies to the bundled libiconv and gettext runtimes.
- SPOOLES 2.2 is released into the public domain; the upstream notice is
  reproduced in `SPOOLES.txt`.
- MinGW-w64 and GCC runtime libraries are distributed with the package.
  Their licensing is recorded in `MINGW-W64.txt`, `MINGW-W64-RUNTIME.txt`,
  and `GCC-RUNTIME.txt`.
- The MinGW-w64 runtime notice reproduces an upstream unresolved Cephes
  licensing comment. Its terms have not been independently established here.
- The pinned MSYS2 runtime recipe labels its package `GPL` without naming a
  GPL version. The [Cygwin licensing page](https://cygwin.com/licensing.html)
  states that the Cygwin API library is LGPLv3 or later and documents a
  linking exception. The `msys-2.0.dll` binary derives from that API, but
  those sources do not make the applicability of each statement to the
  patched MSYS2 binary unambiguous. The Cygwin LGPL text and exception are
  included as upstream references; the metadata is not treated as a
  version-specific GPL assertion.
- `arpack96.tar.gz` has no separate license file. The Rice BSD text in
  `ARPACK.txt` was retained from the repository's earlier OSS notice and
  could not be independently verified against a first-party ARPACK 96
  license source. The text also refers to written notification to the
  developers; this repository does not establish whether that was provided.
- The CGX 2.24 Windows compatibility files under
  `x64/patches/CalculiX/cgx_2.24/src/` include Convergent Mechanical
  Solutions LLC copyright notices marked "all rights reserved." Their
  redistribution terms have not been established by the material in this
  repository.
- The `utils/` directory is covered by the notices and sources distributed
  with the complete package. If redistributed separately, it must be
  accompanied by the applicable files from `doc/licenses/` and
  `utils/sources/`.
- The `DOS2UNIX.txt` copy is the dos2unix notice installed with the utility.
  The release script no longer packages the obsolete Coreutils 5.97 and
  dos2unix 7.2.3 source archives.
