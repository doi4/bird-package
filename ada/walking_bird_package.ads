-- walking_bird_package.ads
-- Specification for Walking_Bird_Package: Walking_Bird_Type derived from Bird_Type.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

with Bird_Package; use Bird_Package;

package Walking_Bird_Package is

   type Walking_Bird_Type is abstract new Bird_Type with private;

   -- Return the movement string for walking birds ("walked past").
   function Movement(A_Bird : in Walking_Bird_Type) return String;

private
   type Walking_Bird_Type is abstract new Bird_Type with record
      null;
   end record;

end Walking_Bird_Package;