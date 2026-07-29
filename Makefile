# Variables for easy updates
CC = gcc
CFLAGS = -Wall -g

# The first target is the default target run by 'make'
all: my_program

# Rule to link object files into the final executable
my_program: main.o functions.o
	$(CC) $(CFLAGS) -o my_program main.o functions.o

# Rules to compile source files into individual object files
main.o: main.c functions.h
	$(CC) $(CFLAGS) -c main.c

functions.o: functions.c functions.h
	$(CC) $(CFLAGS) -c functions.c

# Clean up built files
.PHONY: clean
clean:
	rm -f *.o my_program
