/* Owl.java
 * Defines the Owl class, derived from Bird, for Lab 10.
 *
 * Begun by: Prof. Adams, for CS 214 at Calvin University.
 * Updated by: Prof. Araújo in Spring 2026
 * Completed by:
 * Date:
 */

public class Owl extends FlyingBird {

    public Owl() {
        super();
    }

    public Owl(String name) {
        super(name);
    }

    public String call() {
        return "Whoo-hoo";
    }
}