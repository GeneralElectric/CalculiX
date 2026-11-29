
CFLAGS = -Wall -O3  -I ../../../SPOOLES.2.2 -I ../../../pthreads-w32-2-9-1-release/Pre-built.2/include -DARCH="Linux" -DSPOOLES -DARPACK -DMATRIXSTORAGE -D_SC_NPROCESSORS_CONF=1 -posix -std=c99
FFLAGS = -Wall -O3 -fopenmp

CC=gcc
FC=gfortran

.c.o :
	$(CC) $(CFLAGS) -c $<
.f.o :
	$(FC) $(FFLAGS) -c $<

include Makefile.inc

SCCXMAIN = ccx_2.24.c

OCCXF = $(SCCXF:.f=.o)
OCCXC = $(SCCXC:.c=.o)
OCCXMAIN = $(SCCXMAIN:.c=.o)

DIR=../../../SPOOLES.2.2

LIBS = \
       $(DIR)/spooles.a \
       ../../../lapack-3.12.1/liblapack.a \
       ../../../lapack-3.12.1/librefblas.a \
	../../../ARPACK/libarpack_MINGW64.a \
       ../../../pthreads-w32-2-9-1-release/Pre-built.2/lib/x64/libpthreadGC2.a -lm

ccx_2.24: $(OCCXMAIN) ccx_2.24.a
	./date.pl; $(CC) $(CFLAGS) -c ccx_2.24.c; $(FC) -fopenmp -Wall -O3 -o $@ $(OCCXMAIN) ccx_2.24.a $(LIBS)

ccx_2.24.a: $(OCCXF) $(OCCXC)
	ar vr $@ $?
                                                                               
