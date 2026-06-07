program People;

type
   TPerson = record
      Name: String[30];
      Age:  Integer;
   end;
   TAges = set of 0..150;

var
   p: TPerson;
   ages: TAges;
   f: file of TPerson;
begin
   ages := [25, 30, 35];
   p.Name := 'Alice';
   p.Age  := 30;

   if p.Age in ages then
      writeln(p.Name, ' is in the set');
end.
