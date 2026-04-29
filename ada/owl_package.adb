-- owl_package.adb
-- Body for Owl_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

package body Owl_Package is

   function Call(A_Owl : in Owl_Type) return String is
   begin
      return "Whoo-hoo";
   end Call;

   function Type_Name(A_Owl : in Owl_Type) return String is
   begin
      return "Owl";
   end Type_Name;

end Owl_Package;
