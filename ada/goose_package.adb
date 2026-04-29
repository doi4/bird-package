-- goose_package.adb
-- Body for Goose_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

package body Goose_Package is

   function Call(A_Goose : in Goose_Type) return String is
   begin
      return "Honk!";
   end Call;

   function Type_Name(A_Goose : in Goose_Type) return String is
   begin
      return "Goose";
   end Type_Name;

end Goose_Package;
