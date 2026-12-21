/*
 * main.cpp
 *
 *  Created on: May 13, 2014
 *      Author: Mladen Dobrichev
 */

//for testing fsss2-64 sudoku solver

#include <stdio.h>
#include <time.h>
#include <stdlib.h>

#include "fsss2-64.h"

#ifdef COUNT_TRIALS
int nTrials = 0;
#endif

int main(int argc, char* argv[])
{
	clock_t start, finish;
	int ret = 0;
	start = clock();

	char p[5000];
	int num[3] = {0,0,0};
	unsigned long long numPuzzles = 0;

	char curPuz[96];
	solver64 s64;
	while(fgets(p, sizeof(p), stdin)) {
		for(int i = 0; i < 81; i++) curPuz[i] = (p[i] <= '9' && p[i] > '0' ? p[i] - '0' : 0);
		num[s64.checkNumSolutions(curPuz)]++; //test hasSingleSolution
		//num[s64.checkNumSolutionsPattern(curPuz)]++; //test hasSingleSolution when the whole batch shares the same pattern
		numPuzzles++;
	}

	finish = clock();
	fflush(NULL);
#ifdef COUNT_TRIALS
	fprintf(stderr, "%d+%d+%d puzzles in %2.3f seconds. Trials = %d. %d puzles/second.\n", num[0], num[1], num[2], (double)(finish - start) / CLOCKS_PER_SEC, nTrials, (int)(numPuzzles / ((double)(finish - start) / CLOCKS_PER_SEC)));
#else
	fprintf(stderr, "%d+%d+%d puzzles in %2.3f seconds. %d puzles/second.\n", num[0], num[1], num[2], (double)(finish - start) / CLOCKS_PER_SEC, (int)(numPuzzles / ((double)(finish - start) / CLOCKS_PER_SEC)));
#endif
	return ret;
}
