-- owl_package.ads
-- Specification for Owl_Package: Owl_Type derived from Bird_Type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Flying_Bird_Package; use Flying_Bird_Package;

package Owl_Package is

   type Owl_Type is new Flying_Bird_Type with private;

   -- Return the bird call of an Owl ("Whoo-hoo").
   function Call(A_Owl : in Owl_Type) return String;

   -- Return the type name of an Owl ("Owl").
   function Type_Name(A_Owl : in Owl_Type) return String;

private
   type Owl_Type is new Flying_Bird_Type with record
      null;
   end record;

end Owl_Package;