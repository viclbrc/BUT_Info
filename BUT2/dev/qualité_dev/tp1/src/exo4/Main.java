package exo4;

public class Main {
    public static void main(String[] args) {
        Thread t1 = new Thread(() -> System.out.println(
                Thread.currentThread().getName()
                        + " : "
                        + Configuration.getInstance()));
        Thread t2 = new Thread(() -> System.out.println(
                Thread.currentThread().getName()
                        + " : "
                        + Configuration.getInstance()));
        t1.start();
        t2.start();
    }
}