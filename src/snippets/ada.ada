with Ada.Text_IO;
with Ada.Strings.Unbounded;

procedure Main is
   type Person is record
      Name : Ada.Strings.Unbounded.Unbounded_String;
      Age  : Natural;
   end record;

   task type Greeter is
      entry Start (Msg : String);
   end Greeter;

   task body Greeter is
      Message : String (1 .. 80);
      Len     : Natural;
   begin
      accept Start (Msg : String) do
         Len := Msg'Length;
         Message (1 .. Len) := Msg;
      end Start;
      Ada.Text_IO.Put_Line (Message (1 .. Len));
   end Greeter;

   G : Greeter;
   P : Person := (Ada.Strings.Unbounded.To_Unbounded_String ("Ada"), 10);
begin
   Ada.Text_IO.Put_Line (Ada.Strings.Unbounded.To_String (P.Name) & " is" & Natural'Image (P.Age));
   G.Start ("hello from a task");
end Main;
