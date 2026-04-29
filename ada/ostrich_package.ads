-- ostrich_package.ads
-- Specification for Ostrich_Package: Ostrich_Type derived from Walking_Bird_Type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Walking_Bird_Package; use Walking_Bird_Package;

package Ostrich_Package is

   type Ostrich_Type is new Walking_Bird_Type with private;

   -- Return the bird call of an Ostrich ("Snork").
   function Call(A_Ostrich : in Ostrich_Type) return String;

   -- Return the type name of an Ostrich ("Ostrich").
   function Type_Name(A_Ostrich : in Ostrich_Type) return String;

private
   type Ostrich_Type is new Walking_Bird_Type with record
      null;
   end record;

end Ostrich_Package;