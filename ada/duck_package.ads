-- duck_package.ads
-- Specification for Duck_Package: Duck_Type derived from Bird_Type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Flying_Bird_Package; use Flying_Bird_Package;

package Duck_Package is

   type Duck_Type is new Flying_Bird_Type with private;

   -- Return the bird call of a Duck ("Quack!").
   function Call(A_Duck : in Duck_Type) return String;

   -- Return the type name of a Duck ("Duck").
   function Type_Name(A_Duck : in Duck_Type) return String;

private
   type Duck_Type is new Flying_Bird_Type with record
      null;
   end record;

end Duck_Package;