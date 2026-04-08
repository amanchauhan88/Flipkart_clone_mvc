package in.my.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import Db.connection.DbConnection;
import in.my.model.Product;
import in.my.model.Rating;

public class ProductDAO {

//	   FETCH ALL
	public List<Product> getAllProducts() {

		List<Product> list = new ArrayList<>();

		String sql = "SELECT * FROM products";

		try (Connection con = DbConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				Product p = new Product();

				p.setId(rs.getInt("id"));
				p.setTitle(rs.getString("title"));
				p.setPrice(rs.getDouble("price"));
				p.setDescription(rs.getString("description"));
				p.setCategory(rs.getString("category"));
				p.setImage(rs.getString("image"));

				// ⭐ FIXED RATING PART
				Rating r = new Rating();
				r.setRate(rs.getDouble("rating"));
				r.setCount(rs.getInt("rating_count"));
				p.setRating(r);

				list.add(p);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

//   

	public void saveProduct(int id, String title, double price, String description, String category, String image,
			double rating, int ratingCount) {

		String sql = "INSERT INTO products VALUES (?,?,?,?,?,?,?,?)";

		try (Connection con = DbConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, id);
			ps.setString(2, title);
			ps.setDouble(3, price);
			ps.setString(4, description);
			ps.setString(5, category);
			ps.setString(6, image);
			ps.setDouble(7, rating);
			ps.setInt(8, ratingCount);

			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}