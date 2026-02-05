

# compiler to use im
CC = gcc

# flags:
#  -c   = just compiles make .o files, don’t link yet
#  -Wall = shows warnings and helps catch mistakes
CFLAGS = -c -Wall

# the final program name
TARGET = evenOdd

# the object files we need (one .o per .c)
OBJECTS = main.o isEven.o

# default target => it will run when you type make 
all: $(TARGET)

# link step: take the .o files and combine -> executable
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# compile main.c into main.o
main.o: main.c isEven.h
	$(CC) $(CFLAGS) main.c

# compile isEven.c into isEven.o 
isEven.o: isEven.c isEven.h
	$(CC) $(CFLAGS) isEven.c

# clean target: remove generated files so the folder is cleana
clean:
	rm -f $(TARGET) *.o