#include <stdio.h>
#include <stdlib.h>

// count words in input
int main(int argc, char argv[]) {
	char buf[256];
	const char msg[] = "hello";
	int count = 0;

	while (fgets(buf, sizeof buf, stdin)) {
		count++;
	}

	printf("word estimate: %d\n", count);
	return 0;
}
