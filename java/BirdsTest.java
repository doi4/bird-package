/* BirdsTest.java
 * Autograder / unit tests for Lab 10: Inheritance and Polymorphism (Java).
 * Uses only standard Java assertions (run with java -ea).
 *
 * CS 214, Calvin University.
 * Updated by: Prof. Araújo in Spring 2026
 */

public class BirdsTest {

    static int passed = 0;
    static int failed = 0;

    static void check(String label, boolean condition) {
        if (condition) {
            System.out.println("  PASS: " + label);
            passed++;
        } else {
            System.out.println("  FAIL: " + label);
            failed++;
        }
    }

    public static void main(String[] args) {
        System.out.println("=== Java Autograder: Lab 10 ===\n");

        // ---- Duck ----
        System.out.println("--- Duck ---");
        Duck d = new Duck("Donald");
        check("Duck inherits getName()", d.getName().equals("Donald"));
        check("Duck.call() overridden", d.call().equals("Quack!"));
        check("Duck.getClass().getName()", d.getClass().getName().equals("Duck"));
        check("Duck.movement()", d.movement().equals("flew past"));
        Bird dAsB = new Duck("Daffy");
        check("Duck.call() via Bird ref", dAsB.call().equals("Quack!"));

        // ---- Goose ----
        System.out.println("\n--- Goose ---");
        Goose g = new Goose("Mother");
        check("Goose inherits getName()", g.getName().equals("Mother"));
        check("Goose.call() overridden", g.call().equals("Honk!"));
        check("Goose.getClass().getName()", g.getClass().getName().equals("Goose"));
        check("Goose.movement()", g.movement().equals("flew past"));
        Bird gAsB = new Goose("Grey");
        check("Goose.call() via Bird ref", gAsB.call().equals("Honk!"));

        // ---- Owl ----
        System.out.println("\n--- Owl ---");
        Owl o = new Owl("Woodsey");
        check("Owl inherits getName()", o.getName().equals("Woodsey"));
        check("Owl.call() overridden", o.call().equals("Whoo-hoo"));
        check("Owl.getClass().getName()", o.getClass().getName().equals("Owl"));
        check("Owl.movement()", o.movement().equals("flew past"));
        Bird oAsB = new Owl("Barney");
        check("Owl.call() via Bird ref", oAsB.call().equals("Whoo-hoo"));

        // ---- Penguin ----
        System.out.println("\n--- Penguin ---");
        Penguin p = new Penguin("Peter");
        check("Penguin inherits getName()", p.getName().equals("Peter"));
        check("Penguin.call() overridden", p.call().equals("Huh-huh-huh-huuuuh"));
        check("Penguin.getClass().getName()", p.getClass().getName().equals("Penguin"));
        check("Penguin.movement()", p.movement().equals("walked past"));
        Bird pAsB = new Penguin("Pingu");
        check("Penguin.call() via Bird ref", pAsB.call().equals("Huh-huh-huh-huuuuh"));

        // ---- Ostrich ----
        System.out.println("\n--- Ostrich ---");
        Ostrich os = new Ostrich("Orville");
        check("Ostrich inherits getName()", os.getName().equals("Orville"));
        check("Ostrich.call() overridden", os.call().equals("Snork"));
        check("Ostrich.getClass().getName()", os.getClass().getName().equals("Ostrich"));
        check("Ostrich.movement()", os.movement().equals("walked past"));
        Bird osAsB = new Ostrich("Otto");
        check("Ostrich.call() via Bird ref", osAsB.call().equals("Snork"));

        // ---- Kiwi ----
        System.out.println("\n--- Kiwi ---");
        Kiwi k = new Kiwi("Kim");
        check("Kiwi inherits getName()", k.getName().equals("Kim"));
        check("Kiwi.call() overridden", k.call().equals("Eee-eee!"));
        check("Kiwi.getClass().getName()", k.getClass().getName().equals("Kiwi"));
        check("Kiwi.movement()", k.movement().equals("walked past"));
        Bird kAsB = new Kiwi("Kenny");
        check("Kiwi.call() via Bird ref", kAsB.call().equals("Eee-eee!"));

        // ---- Summary ----
        System.out.println("\n=== Results: " + passed + " passed, " + failed + " failed ===");
        if (failed > 0) System.exit(1);
    }
}