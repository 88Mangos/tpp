# Compiler settings
CXX      := g++
CXXFLAGS := -std=c++20 -Wall -Wextra -O3 -pthread
TARGET   := tpp

# Source files
SRCS := main.cpp scanner.cpp executor.cpp
OBJS := $(SRCS:.cpp=.o)

# Default rule
all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all clean