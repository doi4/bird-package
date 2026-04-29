-- walking_bird_package.adb
-- Body for Walking_Bird_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

package body Walking_Bird_Package is

   function Movement(A_Bird : in Walking_Bird_Type) return String is
   begin
      return "walked past";
   end Movement;

end Walking_Bird_Package;