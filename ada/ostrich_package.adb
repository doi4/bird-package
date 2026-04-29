-- ostrich_package.adb
-- Body for Ostrich_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

package body Ostrich_Package is

   function Call(A_Ostrich : in Ostrich_Type) return String is
   begin
      return "Snork";
   end Call;

   function Type_Name(A_Ostrich : in Ostrich_Type) return String is
   begin
      return "Ostrich";
   end Type_Name;

end Ostrich_Package;