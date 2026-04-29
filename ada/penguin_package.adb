-- penguin_package.adb
-- Body for Penguin_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

package body Penguin_Package is

   function Call(A_Penguin : in Penguin_Type) return String is
   begin
      return "Huh-huh-huh-huuuuh";
   end Call;

   function Type_Name(A_Penguin : in Penguin_Type) return String is
   begin
      return "Penguin";
   end Type_Name;

end Penguin_Package;