# Windows x64 build notes

These notes record the working CalculiX 2.24 and CGX 2.24 build setup in
this repository's Windows x64 build tree. They reflect the MinGW-w64 GCC
4.8.2 environment used for the build and may need adjustment for other
toolchains.

## Build layout

- `src/build.sh` extracts sources under `src/x64/build`, copies overrides
  from `src/x64/patches`, and writes build logs under `src/x64/output`.
- Keep build fixes in the matching patch directory as well as the active
  generated build tree if they should survive a clean build.
- After changing compiler flags, force or clean affected objects; `make`
  does not track flag changes as dependencies.

## CalculiX CCX 2.24 MT and LAPACK

The MT makefile links LAPACK and reference BLAS from
`src/x64/build/lapack-3.12.1` and enables OpenMP for CCX Fortran compilation
and final linking (`-fopenmp`). LAPACK is built serially with these Fortran
flags in `make.inc`:

```make
FFLAGS = -cpp -O2 -frecursive
```

`-cpp` is needed for LAPACK's preprocessor-guarded code in `.f` sources;
without preprocessing, a guarded OpenMP task directive can be read as an
invalid Fortran statement. Keeping LAPACK serial avoids making its archive
depend on the OpenMP runtime. CCX's MT executable still needs `-fopenmp`
at link time.

Missing LAPACK libraries can produce undefined references such as `dgesv_`
or `dsyev_`; copying only `dgesv.f` is not sufficient because the code also
uses other LAPACK routines.

## CGX 2.24

The CGX makefile uses:

- `-std=c99` for C sources, including `write2vtu.c`.
- `-DSEMINIT` to select `sem_init` rather than `sem_open`. The bundled
  pthreads-w32 implementation reports `ENOSYS` for `sem_open`, which causes
  CGX's `Error in:sem_open` startup messages.
- The final `g++` command filters out `-std=c99` but retains the other
  `CFLAGS`, including include paths needed when compiling CGX's C++ sources.

The forced CGX rebuild with these settings completed successfully. The
user also reported a successful clean build with the serial LAPACK flags
above and the CCX MT OpenMP flags.
