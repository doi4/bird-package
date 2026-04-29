-- kiwi_package.adb
-- Body for Kiwi_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

package body Kiwi_Package is

   function Call(A_Kiwi : in Kiwi_Type) return String is
   begin
      return "Eee-eee!";
   end Call;

   function Type_Name(A_Kiwi : in Kiwi_Type) return String is
   begin
      return "Kiwi";
   end Type_Name;

end Kiwi_Package;