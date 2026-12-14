CXX = g++
CXXFLAGS = -I. -Ibuild

all: c-
build: c-

c-: build/parser.tab.o build/lex.yy.o build/tokenclass.o build/error.o build/errorhandler.o build/treenode.o build/arghandler.o build/symboltable.o build/semanticanalyzer.o build/emitter.o build/codegenerator.o
	$(CXX) $(CXXFLAGS) $^ -o $@

build/parser.tab.c build/parser.tab.h: parser.y
	mkdir -p build
	bison -d parser.y -o build/parser.tab.c

build/lex.yy.c: lexer.l build/parser.tab.h
	mkdir -p build
	flex -o build/lex.yy.c lexer.l

build/parser.tab.o: build/parser.tab.c
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/lex.yy.o: build/lex.yy.c
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/tokenclass.o: tokenclass.cpp tokenclass.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/error.o: error.cpp error.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/errorhandler.o: errorhandler.cpp errorhandler.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/treenode.o: treenode.cpp treenode.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/arghandler.o: arghandler.cpp arghandler.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/symboltable.o: symboltable.cpp symboltable.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/semanticanalyzer.o: semanticanalyzer.cpp semanticanalyzer.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/emitter.o: emitter.cpp emitter.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/codegenerator.o: codegenerator.cpp codegenerator.h
	mkdir -p build
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -rf build c-

.PHONY: all build clean
