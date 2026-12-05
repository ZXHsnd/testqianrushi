CC      ?= clang
CFLAGS  ?= -Wall -Wextra -O2
TARGET   = studio

all: $(TARGET)

$(TARGET): studio.c
	$(CC) $(CFLAGS) -o $(TARGET) studio.c

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: all run clean
