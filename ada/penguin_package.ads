-- penguin_package.ads
-- Specification for Penguin_Package: Penguin_Type derived from Walking_Bird_Type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Walking_Bird_Package; use Walking_Bird_Package;

package Penguin_Package is

   type Penguin_Type is new Walking_Bird_Type with private;

   -- Return the bird call of a Penguin ("Huh-huh-huh-huuuuh").
   function Call(A_Penguin : in Penguin_Type) return String;

   -- Return the type name of a Penguin ("Penguin").
   function Type_Name(A_Penguin : in Penguin_Type) return String;

private
   type Penguin_Type is new Walking_Bird_Type with record
      null;
   end record;

end Penguin_Package;