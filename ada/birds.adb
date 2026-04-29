-- birds.adb
-- Driver program for Lab 10: Inheritance and Polymorphism in Ada.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Ada.Text_IO;      use Ada.Text_IO;
with Duck_Package;     use Duck_Package;
with Goose_Package;    use Goose_Package;
with Owl_Package;      use Owl_Package;
with Penguin_Package;  use Penguin_Package;
with Ostrich_Package;  use Ostrich_Package;
with Kiwi_Package;     use Kiwi_Package;
with Bird_Package;     use Bird_Package;

procedure Birds is
   Bird2 : Duck_Type;
   Bird3 : Goose_Type;
   Bird4 : Owl_Type;
   Bird5 : Penguin_Type;
   Bird6 : Ostrich_Type;
   Bird7 : Kiwi_Type;
begin
   Put_Line("Welcome to the Bird Park!");
   New_Line;

   Init(Bird2, "Donald");
   Put(Bird2); New_Line;

   Init(Bird3, "Mother");
   Put(Bird3); New_Line;

   Init(Bird4, "Woodsy");
   Put(Bird4); New_Line;

   Init(Bird5, "Peter");
   Put(Bird5); New_Line;

   Init(Bird6, "Orville");
   Put(Bird6); New_Line;

   Init(Bird7, "Kim");
   Put(Bird7); New_Line;

   New_Line;
   Put_Line("Goodbye, and come again!");
end Birds;