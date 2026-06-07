-- Ada 2012 example
with Ada.Text_IO; use Ada.Text_IO;

procedure Greet is
   -- say hello
   procedure Say_Hello (Name : in String) is
   begin
      Put_Line ("Hello, " & Name & "!");
   end Say_Hello;
begin
   Say_Hello ("World");
end Greet;
