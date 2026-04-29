/* WalkingBird.java
 * Defines the WalkingBird abstract class, derived from Bird.
 *
 * Begun by: Prof. Adams, for CS 214 at Calvin University.
 * Updated by: Prof. Araújo in Spring 2026
 * Completed by:
 * Date:
 */

public abstract class WalkingBird extends Bird {

    public WalkingBird() {
        super();
    }

    public WalkingBird(String name) {
        super(name);
    }

    public String movement() {
        return "walked past";
    }
}