package session18;

public class ProductValidator {

    public static boolean valid(Product p) {
        if (p.getName() == null || p.getName().isEmpty()) return false;
        if (p.getPrice() <= 0) return false;
        if (p.getTitle().isEmpty()) return false;
        if (p.getCatalog().isEmpty()) return false;
        return true;
    }
}

