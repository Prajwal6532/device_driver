#Without .PHONY, if a file or directory exists with the same name as the target, make may skip that rule, thinking it's aAlready up to date. If a file named clean exists in your directory, running make clean will do nothing
.PHONY: clean
CC ?= gcc
CFLAGS = -c
SRC = $(wildcard *.c) 
OBJS = $(patsubst %.c,%.o,$(SRC))

main: $(OBJS)
	$(CC) $(OBJS) -o main

MODE ?= debug

# If condition for debug or release
ifeq ($(MODE),debug)
    CFLAGS = -g -O0 
    MSG = "Building in DEBUG mode"
else
    CFLAGS = -O2 
    MSG = "Building in RELEASE mode"
endif


install:
	cp ass4 /usr/local/bin

clean:
	rm *.o main 






