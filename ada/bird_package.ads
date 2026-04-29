-- bird_package.ads
-- Specification for Bird_Package: the Bird tagged type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;

package Bird_Package is

   type Bird_Type is abstract tagged private;

   -- Initialize a Bird_Type object with a Name.
   procedure Init(A_Bird : out Bird_Type; Name : in String);

   -- Return the name of A_Bird.
   function Name(A_Bird : in Bird_Type) return String;

   -- Return the bird call of A_Bird (default: "Squawwwwwwk!").
   function Call(A_Bird : in Bird_Type) return String;

   -- Return the type name of A_Bird (default: "Bird").
   function Type_Name(A_Bird : in Bird_Type) return String;

   -- Return the movement string (abstract -- subclasses must define).
   function Movement(A_Bird : in Bird_Type) return String is abstract;

   -- Display A_Bird's name, type name, movement, and call.
   procedure Put(A_Bird : in Bird_Type'Class);

private
   type Bird_Type is abstract tagged record
      My_Name : Unbounded_String;
   end record;

end Bird_Package;