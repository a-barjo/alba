#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
   char *name;
   int age;
} Person;

Person *person_new(const char *name, int age) {
   Person *p = malloc(sizeof(Person));
   p->name = strdup(name);
   p->age = age;
   return p;
}

void person_free(Person *p) {
   free(p->name);
   free(p);
}

int main(void) {
   Person *p = person_new("Alice", 30);
   printf("%s is %d\n", p->name, p->age);
   person_free(p);
   return 0;
}
