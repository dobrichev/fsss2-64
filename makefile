#gnu compiler
GCXX = g++ 
CLXX = clang++ 

FILELIST = main.cpp
TARGET = fsss2-64

all:
#	@echo 'Building target $(TARGET) using g++'
#	$(GCXX) -std=gnu++17 -O3 -funsafe-loop-optimizations -flto -march=native -pedantic -Wall -static -fuse-ld=gold -fuse-linker-plugin -flto-partition=none $(FILELIST) -o $(TARGET)
#	@echo 'Done'

#g++ -std=gnu++17 -O3 -flto -march=native -pedantic -Wall -c -fmessage-length=0 -o fsss3.o ../fsss3.cpp 
#g++ -std=gnu++17 -O3 -flto -march=native -pedantic -Wall -c -fmessage-length=0 -o main.o ../main.cpp 
#g++ -march=native -g -static -O3 -funsafe-loop-optimizations -fuse-ld=gold -fuse-linker-plugin -flto-partition=none -flto -o fsss3 fsss3.o main.o t_128.o 

	@echo 'Building target $(TARGET) using $(CLXX)'
#	$(CLXX) -O3 -flto -g3 -pedantic -Wall -flto -march=native $(FILELIST) -L/usr/lib/gcc/x86_64-linux-gnu/9/ -static -O3 -fuse-ld=gold -o $(TARGET)
#	$(CLXX) -O3 -flto -pedantic -Wall -flto -march=native $(FILELIST) -L/usr/lib/gcc/x86_64-linux-gnu/9/ -static -O3 -o $(TARGET)
	$(CLXX) -O3 -flto -pedantic -Wall -flto -march=native $(FILELIST) -static -O3 -o $(TARGET)
#	$(CLXX) -O3 -flto -pedantic -Wall -march=native $(FILELIST) -static -O3 -o $(TARGET)
	@echo 'Done'

#clang++ -O3 -flto -g3 -pedantic -Wall -c -emit-llvm -flto -march=native
#clang++ -L/usr/lib/gcc/x86_64-linux-gnu/9/ -static -O3 -fuse-ld=gold

clean:
	rm -f *.o
