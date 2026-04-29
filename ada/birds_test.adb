-- birds_test.adb
-- Autograder for Lab 10: Inheritance and Polymorphism in Ada.
--
-- CS 214, Calvin University.
-- Updated by: Prof. Araújo in Spring 2026

with Ada.Text_IO;      use Ada.Text_IO;
with Ada.Command_Line; use Ada.Command_Line;
with Bird_Package;     use Bird_Package;
with Duck_Package;     use Duck_Package;
with Goose_Package;    use Goose_Package;
with Owl_Package;      use Owl_Package;
with Penguin_Package;  use Penguin_Package;
with Ostrich_Package;  use Ostrich_Package;
with Kiwi_Package;     use Kiwi_Package;

procedure Birds_Test is
   Passed : Integer := 0;
   Failed : Integer := 0;

   procedure Check(Label : String; Condition : Boolean) is
   begin
      if Condition then
         Put_Line("  PASS: " & Label);
         Passed := Passed + 1;
      else
         Put_Line("  FAIL: " & Label);
         Failed := Failed + 1;
      end if;
   end Check;

   Bird2 : Duck_Type;
   Bird3 : Goose_Type;
   Bird4 : Owl_Type;
   Bird5 : Penguin_Type;
   Bird6 : Ostrich_Type;
   Bird7 : Kiwi_Type;

begin
   Put_Line("=== Ada Autograder: Lab 10 ===");
   New_Line;

   -- Duck
   Put_Line("--- Duck ---");
   Init(Bird2, "Donald");
   Check("Duck inherits Name",           Name(Bird2) = "Donald");
   Check("Duck Call overridden",         Call(Bird2) = "Quack!");
   Check("Duck Type_Name overridden",    Type_Name(Bird2) = "Duck");
   Check("Duck Movement",                Movement(Bird2) = "flew past");
   Check("Duck Put dispatches correctly",
         Call(Bird_Type'Class(Bird2)) = "Quack!");

   -- Goose
   New_Line;
   Put_Line("--- Goose ---");
   Init(Bird3, "Mother");
   Check("Goose inherits Name",          Name(Bird3) = "Mother");
   Check("Goose Call overridden",        Call(Bird3) = "Honk!");
   Check("Goose Type_Name overridden",   Type_Name(Bird3) = "Goose");
   Check("Goose Movement",               Movement(Bird3) = "flew past");
   Check("Goose Put dispatches correctly",
         Call(Bird_Type'Class(Bird3)) = "Honk!");

   -- Owl
   New_Line;
   Put_Line("--- Owl ---");
   Init(Bird4, "Woodsy");
   Check("Owl inherits Name",            Name(Bird4) = "Woodsy");
   Check("Owl Call overridden",          Call(Bird4) = "Whoo-hoo");
   Check("Owl Type_Name overridden",     Type_Name(Bird4) = "Owl");
   Check("Owl Movement",                 Movement(Bird4) = "flew past");
   Check("Owl Put dispatches correctly",
         Call(Bird_Type'Class(Bird4)) = "Whoo-hoo");

   -- Penguin
   New_Line;
   Put_Line("--- Penguin ---");
   Init(Bird5, "Peter");
   Check("Penguin inherits Name",        Name(Bird5) = "Peter");
   Check("Penguin Call overridden",      Call(Bird5) = "Huh-huh-huh-huuuuh");
   Check("Penguin Type_Name overridden", Type_Name(Bird5) = "Penguin");
   Check("Penguin Movement",             Movement(Bird5) = "walked past");
   Check("Penguin Put dispatches correctly",
         Call(Bird_Type'Class(Bird5)) = "Huh-huh-huh-huuuuh");

   -- Ostrich
   New_Line;
   Put_Line("--- Ostrich ---");
   Init(Bird6, "Orville");
   Check("Ostrich inherits Name",        Name(Bird6) = "Orville");
   Check("Ostrich Call overridden",      Call(Bird6) = "Snork");
   Check("Ostrich Type_Name overridden", Type_Name(Bird6) = "Ostrich");
   Check("Ostrich Movement",             Movement(Bird6) = "walked past");
   Check("Ostrich Put dispatches correctly",
         Call(Bird_Type'Class(Bird6)) = "Snork");

   -- Kiwi
   New_Line;
   Put_Line("--- Kiwi ---");
   Init(Bird7, "Kim");
   Check("Kiwi inherits Name",           Name(Bird7) = "Kim");
   Check("Kiwi Call overridden",         Call(Bird7) = "Eee-eee!");
   Check("Kiwi Type_Name overridden",    Type_Name(Bird7) = "Kiwi");
   Check("Kiwi Movement",                Movement(Bird7) = "walked past");
   Check("Kiwi Put dispatches correctly",
         Call(Bird_Type'Class(Bird7)) = "Eee-eee!");

   -- Summary
   New_Line;
   Put_Line("=== Results: " & Integer'Image(Passed) & " passed," &
            Integer'Image(Failed) & " failed ===");

   if Failed > 0 then
      Set_Exit_Status(Failure);
   end if;

end Birds_Test;