fsss2-64
=====

This is a 64-bit clone of Fast Simple Sudoku Solver 2 (https://github.com/dobrichev/fsss2).

Compared to its original, the 64-bit version exploits the fact that an ordinary sudoku puzzle should have at least 17 givens to have unique solution, most non-givens = 81 - 17 = 64, and uses 64-bit masks for candidates instead of 128-bit masks.

It performs 20 - 30% fater than fsss2 for typical puzzle sets, but slower when obviously invalid puzzles dominate the input.
