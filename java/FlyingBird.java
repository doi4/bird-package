/* FlyingBird.java
 * Defines the FlyingBird abstract class, derived from Bird.
 *
 * Begun by: Prof. Adams, for CS 214 at Calvin University.
 * Updated by: Prof. Araújo in Spring 2026
 * Completed by:
 * Date:
 */

public abstract class FlyingBird extends Bird {

    public FlyingBird() {
        super();
    }

    public FlyingBird(String name) {
        super(name);
    }

    public String movement() {
        return "flew past";
    }
}