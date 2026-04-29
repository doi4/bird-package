-- duck_package.adb
-- Body for Duck_Package.
--
-- Begun by: Prof. Adams, for CS 214 at Calvin University.
-- Updated by: Prof. Araújo in Spring 2026
-- Completed by:
-- Date:

package body Duck_Package is

   function Call(A_Duck : in Duck_Type) return String is
   begin
      return "Quack!";
   end Call;

   function Type_Name(A_Duck : in Duck_Type) return String is
   begin
      return "Duck";
   end Type_Name;
end Duck_Package;
