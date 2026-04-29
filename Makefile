# Makefile — Lab 10: Inheritance and Polymorphism
# Master Makefile: delegates to each language's Makefile.
#
# Usage:
#   make all      — run all four language autograders
#   make java     — run only Java
#   make ada      — run only Ada
#   make clojure  — run only Clojure
#   make ruby     — run only Ruby
#   make grade    — show grade estimate (score per language + total)
#   make clean    — clean all compiled artifacts

.PHONY: all java ada clojure ruby grade clean

PASS_MARKER = \033[0;32mPASS\033[0m
FAIL_MARKER = \033[0;31mFAIL\033[0m

all: java ada clojure ruby
	@echo ""
	@echo "========================================"
	@echo "  All autograders completed."
	@echo "========================================"

java:
	@echo ""
	@echo "========================================"
	@echo "  Language: Java"
	@echo "========================================"
	@$(MAKE) -C java run; \
	  if [ $$? -eq 0 ]; then \
	    echo "  Java: PASSED"; \
	  else \
	    echo "  Java: FAILED"; \
	  fi

ada:
	@echo ""
	@echo "========================================"
	@echo "  Language: Ada"
	@echo "========================================"
	@$(MAKE) -C ada run; \
	  if [ $$? -eq 0 ]; then \
	    echo "  Ada: PASSED"; \
	  else \
	    echo "  Ada: FAILED"; \
	  fi

clojure:
	@echo ""
	@echo "========================================"
	@echo "  Language: Clojure"
	@echo "========================================"
	@$(MAKE) -C clojure run; \
	  if [ $$? -eq 0 ]; then \
	    echo "  Clojure: PASSED"; \
	  else \
	    echo "  Clojure: FAILED"; \
	  fi

ruby:
	@echo ""
	@echo "========================================"
	@echo "  Language: Ruby"
	@echo "========================================"
	@$(MAKE) -C ruby run; \
	  if [ $$? -eq 0 ]; then \
	    echo "  Ruby: PASSED"; \
	  else \
	    echo "  Ruby: FAILED"; \
	  fi

grade:
	@total=0; \
	printf "\n"; \
	printf "============================================================\n"; \
	printf "  Lab 10 — Local Grade Estimate\n"; \
	printf "============================================================\n"; \
	\
	printf "\n--- Java (25 pts) ---\n"; \
	if javac java/Bird.java java/Duck.java java/Goose.java java/Owl.java java/Birds.java java/BirdsTest.java 2>/dev/null; then \
	    lang=0; \
	    out=$$(java -cp java Birds 2>/dev/null); \
	    if echo "$$out" | grep -q "Bird says Squaaaaaaawk!";  then printf "  $(PASS_MARKER) [5/5] Bird call\n";  lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Bird call\n";  fi; \
	    if echo "$$out" | grep -q "Duck says Quack!";         then printf "  $(PASS_MARKER) [5/5] Duck call\n";  lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Duck call\n";  fi; \
	    if echo "$$out" | grep -q "Goose says Honk!";         then printf "  $(PASS_MARKER) [5/5] Goose call\n"; lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Goose call\n"; fi; \
	    if echo "$$out" | grep -q "Owl says Whoo-hoo";        then printf "  $(PASS_MARKER) [5/5] Owl call\n";   lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Owl call\n";   fi; \
	    if java -cp java BirdsTest >/dev/null 2>&1;             then printf "  $(PASS_MARKER) [5/5] BirdsTest (polymorphism)\n"; lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] BirdsTest (polymorphism)\n"; fi; \
	    printf "  Java: $$lang / 25\n"; \
	    total=$$((total+lang)); \
	else \
	    printf "  Could not compile — 0 / 25\n"; \
	fi; \
	\
	printf "\n--- Ada (25 pts) ---\n"; \
	if (cd ada && gnatmake-14 birds.adb -gnata 2>/dev/null && gnatmake-14 birds_test.adb -gnata 2>/dev/null); then \
	    lang=0; \
	    out=$$(cd ada && ./birds 2>/dev/null); \
	    if echo "$$out" | grep -q "Bird says Squawwwwwwk!";   then printf "  $(PASS_MARKER) [5/5] Bird call\n";  lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Bird call\n";  fi; \
	    if echo "$$out" | grep -q "Duck says Quack!";          then printf "  $(PASS_MARKER) [5/5] Duck call\n";  lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Duck call\n";  fi; \
	    if echo "$$out" | grep -q "Goose says Honk!";          then printf "  $(PASS_MARKER) [5/5] Goose call\n"; lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Goose call\n"; fi; \
	    if echo "$$out" | grep -q "Owl says Whoo-hoo";         then printf "  $(PASS_MARKER) [5/5] Owl call\n";   lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Owl call\n";   fi; \
	    if (cd ada && ./birds_test >/dev/null 2>&1);            then printf "  $(PASS_MARKER) [5/5] birds_test (polymorphism)\n"; lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] birds_test (polymorphism)\n"; fi; \
	    printf "  Ada: $$lang / 25\n"; \
	    total=$$((total+lang)); \
	else \
	    printf "  Could not compile — 0 / 25\n"; \
	fi; \
	\
	printf "\n--- Clojure (25 pts) ---\n"; \
	lang=0; \
	out=$$(cd clojure && clojure  -m birds 2>/dev/null); \
	if echo "$$out" | grep -q 'Bird says, "Squaaaaawk!"';   then printf "  $(PASS_MARKER) [5/5] Bird call\n";  lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Bird call\n";  fi; \
	if echo "$$out" | grep -q 'Duck says, "Quack!"';        then printf "  $(PASS_MARKER) [5/5] Duck call\n";  lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Duck call\n";  fi; \
	if echo "$$out" | grep -q 'Goose says, "Honk!"';        then printf "  $(PASS_MARKER) [5/5] Goose call\n"; lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Goose call\n"; fi; \
	if echo "$$out" | grep -q 'Owl says, "Whoo-hoo"';       then printf "  $(PASS_MARKER) [5/5] Owl call\n";   lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Owl call\n";   fi; \
	if (cd clojure && clojure  -m birdsTest) >/dev/null 2>&1; then printf "  $(PASS_MARKER) [5/5] birdsTest (polymorphism)\n"; lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] birdsTest (polymorphism)\n"; fi; \
	printf "  Clojure: $$lang / 25\n"; \
	total=$$((total+lang)); \
	\
	printf "\n--- Ruby (25 pts) ---\n"; \
	lang=0; \
	out=$$(cd ruby && ruby birds.rb 2>/dev/null); \
	if echo "$$out" | grep -q "Bird says Squaaaaaaawk!"; then printf "  $(PASS_MARKER) [5/5] Bird call\n";  lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Bird call\n";  fi; \
	if echo "$$out" | grep -q "Duck says Quack!";        then printf "  $(PASS_MARKER) [5/5] Duck call\n";  lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Duck call\n";  fi; \
	if echo "$$out" | grep -q "Goose says Honk!";        then printf "  $(PASS_MARKER) [5/5] Goose call\n"; lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Goose call\n"; fi; \
	if echo "$$out" | grep -q "Owl says Whoo-hoo";       then printf "  $(PASS_MARKER) [5/5] Owl call\n";   lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] Owl call\n";   fi; \
	if (cd ruby && ruby birds_test.rb >/dev/null 2>&1);   then printf "  $(PASS_MARKER) [5/5] birds_test.rb (polymorphism)\n"; lang=$$((lang+5)); else printf "  $(FAIL_MARKER) [0/5] birds_test.rb (polymorphism)\n"; fi; \
	printf "  Ruby: $$lang / 25\n"; \
	total=$$((total+lang)); \
	\
	printf "\n============================================================\n"; \
	printf "  TOTAL SCORE: $$total / 100\n"; \
	printf "============================================================\n\n"

clean:
	@$(MAKE) -C java clean
	@$(MAKE) -C ada clean
	@$(MAKE) -C clojure clean
	@$(MAKE) -C ruby clean
