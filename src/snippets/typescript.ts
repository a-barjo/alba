interface Animal {
  kind: string;
}

interface Dog extends Animal {
  kind: "dog";
  bark: string;
}

interface Cat extends Animal {
  kind: "cat";
  meow: string;
}

type Pet = Dog | Cat;

function speak<T extends Pet>(pet: T): string {
  switch (pet.kind) {
    case "dog":
      return pet.bark;
    case "cat":
      return pet.meow;
  }
}
