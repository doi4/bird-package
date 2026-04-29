/* Bird.java
 * Defines the Bird superclass for Lab 10: Inheritance and Polymorphism.
 *
 * Begun by: Prof. Adams, for CS 214 at Calvin University.
 * Updated by: Prof. Araújo in Spring 2026
 * Completed by:
 * Date:
 */

public abstract class Bird {
    private String myName;

    public Bird() {
        myName = "";
    }

    public Bird(String name) {
        myName = name;
    }

    public String getName() {
        return myName;
    }

    public String call() {
        return "Squaaaaaaawk!";
    }

    public abstract String movement();

    public void print() {
        System.out.println(getName() + " " + getClass().getName() +
                           " just " + movement() + " and said, \"" + call() + "\"");
    }
}