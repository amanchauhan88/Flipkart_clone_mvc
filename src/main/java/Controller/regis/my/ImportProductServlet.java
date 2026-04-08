package Controller.regis.my;
import com.google.gson.Gson;
import in.my.dao.ProductDAO;
import in.my.model.Product;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.*;

@WebServlet("/importProducts")
public class ImportProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        try {
            ProductDAO dao = new ProductDAO();

            InputStream is = getServletContext()
                    .getResourceAsStream("/products.json");

            Reader reader = new InputStreamReader(is);

            Gson gson = new Gson();
            Product[] products = gson.fromJson(reader, Product[].class);

            for (Product p : products) {
            	double rate = 0;
            	int count = 0;
            	if (p.getRating() != null) {
            	    rate = p.getRating().getRate();
            	    count = p.getRating().getCount();
            	}
            	
            	dao.saveProduct(
            		    p.getId(),
            		    p.getTitle(),
            		    p.getPrice(),
            		    p.getDescription(),
            		    p.getCategory(),
            		    p.getImage(),
            		    rate,
            		    count
            		);
            }

            res.getWriter().println("All products imported successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
