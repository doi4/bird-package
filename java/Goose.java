/* Goose.java
 * Defines the Goose class, derived from Bird, for Lab 10.
 *
 * Begun by: Prof. Adams, for CS 214 at Calvin University.
 * Updated by: Prof. Araújo in Spring 2026
 * Completed by:
 * Date:
 */

public class Goose extends FlyingBird {

    public Goose() {
        super();
    }

    public Goose(String name) {
        super(name);
    }

    public String call() {
        return "Honk!";
    }
}