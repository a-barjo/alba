enum Status: string {
   case Active = 'active';
   case Inactive = 'inactive';
}

function describe(string $name, Status $status = Status::Active): string {
   return match ($status) {
      Status::Active => "$name is active",
      Status::Inactive => "$name is inactive",
   };
}

echo describe(name: 'Alice');
