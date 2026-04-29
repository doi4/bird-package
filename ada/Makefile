# ada/Makefile — Project: Inheritance and Polymorphism

GC = gnatmake-14
FLAGS = -gnata

all: run

compile:
	$(GC) birds.adb $(FLAGS)
	$(GC) birds_test.adb $(FLAGS)

run: compile
	@echo "--- Running birds (demo) ---"
	./birds
	@echo ""
	@echo "--- Running birds_test (autograder) ---"
	./birds_test

clean:
	rm -f *.o *.ali birds birds_test