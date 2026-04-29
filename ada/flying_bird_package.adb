-- flying_bird_package.adb
-- Body for Flying_Bird_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

package body Flying_Bird_Package is

   function Movement(A_Bird : in Flying_Bird_Type) return String is
   begin
      return "flew past";
   end Movement;

end Flying_Bird_Package;