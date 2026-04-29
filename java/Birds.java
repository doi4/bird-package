/* Birds.java
 * Driver / test program for Lab 10: Inheritance and Polymorphism.
 *
 * Begun by: Prof. Adams, for CS 214 at Calvin University.
 * Updated by: Prof. Araújo in Spring 2026
 * Completed by:
 * Date:
 */

public class Birds {
    public static void main(String[] args) {
        System.out.println("\nWelcome to the Bird Park!\n");

        Duck bird1 = new Duck("Donald");
        bird1.print();

        Goose bird2 = new Goose("Mother");
        bird2.print();

        Owl bird3 = new Owl("Woodsey");
        bird3.print();

        Penguin bird4 = new Penguin("Peter");
        bird4.print();

        Ostrich bird5 = new Ostrich("Orville");
        bird5.print();

        Kiwi bird6 = new Kiwi("Kim");
        bird6.print();

        System.out.println("\nGoodbye, and come again!\n");
    }
}