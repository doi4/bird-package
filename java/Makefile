# java/Makefile — Lab 10: Inheritance and Polymorphism

JC = javac
JR = java
FLAGS = -deprecation

all: run

compile:
	$(JC) $(FLAGS) BirdsTest.java Birds.java

run: compile
	@echo "--- Running Birds (demo) ---"
	$(JR) Birds
	@echo ""
	@echo "--- Running BirdsTest (autograder) ---"
	$(JR) BirdsTest

clean:
	rm -f *.class
