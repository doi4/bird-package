-- flying_bird_package.ads
-- Specification for Flying_Bird_Package: Flying_Bird_Type derived from Bird_Type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Bird_Package; use Bird_Package;

package Flying_Bird_Package is

   type Flying_Bird_Type is abstract new Bird_Type with private;

   -- Return the movement string for flying birds ("flew past").
   function Movement(A_Bird : in Flying_Bird_Type) return String;

private
   type Flying_Bird_Type is abstract new Bird_Type with record
      null;
   end record;

end Flying_Bird_Package;