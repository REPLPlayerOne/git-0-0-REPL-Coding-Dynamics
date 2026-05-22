# Classic Make: applicative + dirty-bit + topological.

CC      := gcc
CFLAGS  := -Wall -O2
SRCS    := $(wildcard src/*.c)
OBJS    := $(SRCS:src/%.c=build/%.o)

all: build/app

build/app: $(OBJS) | build
	$(CC) $^ -o $@

build/%.o: src/%.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build:
	mkdir -p build

clean:
	rm -rf build

.PHONY: all clean
