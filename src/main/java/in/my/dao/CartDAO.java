package in.my.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import Db.connection.DbConnection;
import in.my.model.CartItem;

public class CartDAO {
	public void addToCart(int userId, int productId) {

	    Connection con = DbConnection.getConnection();

	    try {
	        // Check if product already in cart
	        PreparedStatement ps = con.prepareStatement(
	            "SELECT * FROM cart WHERE user_id=? AND product_id=?"
	        );
	        ps.setInt(1, userId);
	        ps.setInt(2, productId);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            // Increase quantity
	            PreparedStatement update = con.prepareStatement(
	                "UPDATE cart SET quantity = quantity + 1 WHERE user_id=? AND product_id=?"
	            );
	            update.setInt(1, userId);
	            update.setInt(2, productId);
	            update.executeUpdate();
	        } else {
	            // Insert new row
	            PreparedStatement insert = con.prepareStatement(
	                "INSERT INTO cart(user_id, product_id, quantity) VALUES(?,?,1)"
	            );
	            insert.setInt(1, userId);
	            insert.setInt(2, productId);
	            insert.executeUpdate();
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}
	
	public List<CartItem> getCartByUser(int userId) {

	    List<CartItem> list = new ArrayList<>();

	    String sql =
	        "SELECT p.id, p.title, p.price, p.image, c.quantity " +
	        "FROM cart c JOIN products p ON c.product_id = p.id " +
	        "WHERE c.user_id = ?";

	    try (Connection con = DbConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setInt(1, userId);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            CartItem item = new CartItem();
	            item.setProductId(rs.getInt("id"));
	            item.setTitle(rs.getString("title"));
	            item.setPrice(rs.getDouble("price"));
	            item.setImage(rs.getString("image"));
	            item.setQuantity(rs.getInt("quantity"));

	            list.add(item);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}


}
