-- kiwi_package.ads
-- Specification for Kiwi_Package: Kiwi_Type derived from Walking_Bird_Type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Walking_Bird_Package; use Walking_Bird_Package;

package Kiwi_Package is

   type Kiwi_Type is new Walking_Bird_Type with private;

   -- Return the bird call of a Kiwi ("Eee-eee!").
   function Call(A_Kiwi : in Kiwi_Type) return String;

   -- Return the type name of a Kiwi ("Kiwi").
   function Type_Name(A_Kiwi : in Kiwi_Type) return String;

private
   type Kiwi_Type is new Walking_Bird_Type with record
      null;
   end record;

end Kiwi_Package;