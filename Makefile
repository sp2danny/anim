
compile: alib.a

DEF = -DCONSOLE

INC = -I /opt/local/include

OPT = -Wall -Wextra -Werror -O3 -DNDEBUG

CC = clang++ -std=c++2b $(OPT) $(INC) $(DEF) 

OBJ = bin/alib.o

# bin/bitstream.o bin/lzma.o bin/lzv.o bin/aLibFast.o  bin/sbct.o

# bin/tokenmap.o
# bin/bitmap.o


alib.a: $(OBJ) Makefile
	ar rcs libalib.a $(OBJ)

bin/alib.o: src/alib.cpp src/alib.hpp
	$(CC) -c -o bin/alib.o src/alib.cpp

bin/bitstream.o: src/bitstream.cpp src/bitstream.hpp
	$(CC) -c -o bin/bitstream.o src/bitstream.cpp

bin/lzma.o: src/lzma.cpp
	$(CC) -c -o bin/lzma.o src/lzma.cpp

bin/lzv.o: src/lzv.cpp src/lzv.hpp
	$(CC) -c -o bin/lzv.o src/lzv.cpp

bin/aLibFast.o: src/aLibFast.cpp
	$(CC) -c -o bin/aLibFast.o src/aLibFast.cpp

bin/bitmap.o: src/bitmap.cpp src/bitmap.hpp
	$(CC) -c -o bin/bitmap.o src/bitmap.cpp

bin/sbct.o: src/sbct.cpp 
	$(CC) -c -o bin/sbct.o src/sbct.cpp

bin/tokenmap.o: src/tokenmap.cpp src/tokenmap.hpp
	$(CC) -c -o bin/tokenmap.o src/tokenmap.cpp









