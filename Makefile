CXX ?= g++
CXXFLAGS ?= -std=c++17 -O3 -Wall -Wextra -Wpedantic
LDLIBS ?= -ldl
BIN := ion_vanguard
.PHONY: all run test preview smoke clean
all: $(BIN)
$(BIN): src/main.cpp
	$(CXX) $(CXXFLAGS) $< -o $@ $(LDLIBS)
run: $(BIN)
	./$(BIN)
test: $(BIN)
	./$(BIN) --self-test
preview: $(BIN)
	./$(BIN) --preview preview.ppm
smoke: $(BIN)
	SDL_VIDEODRIVER=dummy ./$(BIN) --smoke-test
clean:
	rm -f $(BIN) preview.ppm
