#!/usr/bin/env zsh

topThreeProduct() {
  sort "$@" | uniq -c | sort -rn | head -n 3 | awk '{print $2}' | paste -sd'*' - | bc
}

bottomThreeProduct() {
  sort "$@" | uniq -c | sort -n | head -n 3 | awk '{print $2}' | paste -sd'*' - | bc
}

# part 1 solution (sample input): 186276
echo "\nPart 1 solution (sample input):"
topThreeProduct inputs/day-1-test-input.txt

# part 1 solution (input file): 273992372
echo "\nPart 1 solution (input file):"
topThreeProduct inputs/day-1-input.txt

# part 2 solution (sample input): 193050
echo "\nPart 2 solution (sample input):"
bottomThreeProduct inputs/day-1-test-input.txt

# part 2 solution (input file): 100606968
echo "\nPart 2 solution (input file):"
bottomThreeProduct inputs/day-1-input.txt
echo
