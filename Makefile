
CC = gcc

CFLAGS = -Wall -Wextra -Wpedantic -std=c23 -Iinclude

SRC_DIR = src
BUILD_DIR = build

TARGET = json-parser

SRCS = $(wildcard $(SRC_DIR)/*.c)
OBJS = $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRCS))

VALGRIND = valgrind 

VALGRIND_FLAGS = --leak-check=full --show-leak-kinds=all --track-origins=yes --verbose

valgrind: $(TARGET)
	$(VALGRIND) $(VALGRIND_FLAGS) ./$(TARGET)

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

clean:
	rm -rf $(BUILD_DIR) $(TARGET)

.PHONY: all clean valgrind
