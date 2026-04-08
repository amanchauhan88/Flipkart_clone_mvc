package in.my.model;

public class CartItem {

    private int productId;
    private String title;
    private double price;
    private String image;
    private int quantity;

    // getters & setters
    public int getProductId() { return productId; }
    public void setProductId(int productId) { this.productId = productId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    // 🔹 subtotal
    public double getSubTotal() {
        return price * quantity;
    }
}
