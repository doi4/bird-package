-- goose_package.ads
-- Specification for Goose_Package: Goose_Type derived from Bird_Type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Flying_Bird_Package; use Flying_Bird_Package;

package Goose_Package is

   type Goose_Type is new Flying_Bird_Type with private;

   -- Return the bird call of a Goose ("Honk!").
   function Call(A_Goose : in Goose_Type) return String;

   -- Return the type name of a Goose ("Goose").
   function Type_Name(A_Goose : in Goose_Type) return String;

private
   type Goose_Type is new Flying_Bird_Type with record
      null;
   end record;

end Goose_Package;