/* Duck.java
 * Defines the Duck class, derived from Bird, for Lab 10.
 *
 * Begun by: Prof. Adams, for CS 214 at Calvin University.
 * Updated by: Prof. Araújo in Spring 2026
 * Completed by:
 * Date:
 */

public class Duck extends FlyingBird {

    public Duck() {
        super();
    }

    public Duck(String name) {
        super(name);
    }

    public String call() {
        return "Quack!";
    }
}