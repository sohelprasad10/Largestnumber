# Compiler settings
CC = g++
ASM = nasm
CFLAGS = -std=c++17 -g
ASMFLAGS = -f elf64

# Object files
OBJ = largest.o input_array.o manager.o output_array.o find_largest.o
EXE = main

# Default target
all: $(EXE)

# Link object files into executable
$(EXE): $(OBJ)
	$(CC) $(CFLAGS) -o $(EXE) $(OBJ)

# Compile C++ files
largest.o: largest.cpp
	$(CC) $(CFLAGS) -c largest.cpp

input_array.o: input_array.cpp
	$(CC) $(CFLAGS) -c input_array.cpp

# Assemble ASM files
manager.o: manager.asm
	$(ASM) $(ASMFLAGS) -o manager.o manager.asm

output_array.o: output_array.asm
	$(ASM) $(ASMFLAGS) -o output_array.o output_array.asm

find_largest.o: find_largest.asm
	$(ASM) $(ASMFLAGS) -o find_largest.o find_largest.asm

# Clean build files
clean:
	rm -f *.o $(EXE)

