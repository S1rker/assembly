temp: temp.o
	ld -o temp temp.o -lSystem -syslibroot `xcrun -sdk macosx --show-sdk-path` -e _start -arch arm64 

temp.o: temp.s
	as -arch arm64 -o temp.o temp.s

clean:
	rm temp
	rm temp.o

run:
	./temp



# This allows up to use a "main" function for calls to printf and scanf
main:
	as -arch arm64 -o temp.o temp.s
	ld -o temp temp.o -lSystem -syslibroot `xcrun -sdk macosx --show-sdk-path` -e main -arch arm64 