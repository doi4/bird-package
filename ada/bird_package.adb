-- bird_package.adb
-- Body for Bird_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Ada.Text_IO;           use Ada.Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;

package body Bird_Package is

   procedure Init(A_Bird : out Bird_Type; Name : in String) is
   begin
      A_Bird.My_Name := To_Unbounded_String(Name);
   end Init;

   function Name(A_Bird : in Bird_Type) return String is
   begin
      return To_String(A_Bird.My_Name);
   end Name;

   function Call(A_Bird : in Bird_Type) return String is
   begin
      return "Squawwwwwwk!";
   end Call;

   function Type_Name(A_Bird : in Bird_Type) return String is
   begin
      return "Bird";
   end Type_Name;

   procedure Put(A_Bird : in Bird_Type'Class) is
   begin
      Put(Name(A_Bird));
      Put(' ');
      Put(Type_Name(A_Bird));
      Put(" just ");
      Put(Movement(A_Bird));
      Put(" and said, """);
      Put(Call(A_Bird));
      Put('"');
   end Put;

end Bird_Package;