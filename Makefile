# Makefile for Assignment 2 (based on Lab 5)
CC     = gcc
CFLAGS = -Wall -Wextra -g

PROGRAMS = process_creation output_program simple_program

.PHONY: all run run_process_creation run_output_program run_simple_program ldd processes clean

all: $(PROGRAMS)

# Exercise 1
process_creation: process_creation.c
	$(CC) $(CFLAGS) process_creation.c -o process_creation

# Exercise 5: compile each file to an object file, then LINK them together.
# Editing only file1.c recompiles file1.o and re-links; file2.o is reused.
file1.o: file1.c
	$(CC) $(CFLAGS) -c file1.c -o file1.o

file2.o: file2.c
	$(CC) $(CFLAGS) -c file2.c -o file2.o

output_program: file1.o file2.o
	$(CC) file1.o file2.o -o output_program

# Exercise 6
simple_program: simple_program.c
	$(CC) $(CFLAGS) simple_program.c -o simple_program

# ---- running ----
run: run_process_creation run_output_program run_simple_program ldd

run_process_creation: process_creation
	@echo "===== Exercise 1: process_creation ====="
	./process_creation

run_output_program: output_program
	@echo "===== Exercise 5: output_program ====="
	./output_program

run_simple_program: simple_program
	@echo "===== Exercise 6: simple_program ====="
	./simple_program

ldd: simple_program
	@echo "===== Exercise 6: shared libraries (ldd) ====="
	ldd simple_program

# Exercises 2-4 (shell commands)
processes:
	./process_control.sh

clean:
	rm -f $(PROGRAMS) *.o
