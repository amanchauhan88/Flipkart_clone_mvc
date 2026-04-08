package Controller.regis.my;


import in.my.dao.ProductDAO;
import in.my.model.Product;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/products")
public class ProductListServlet extends HttpServlet {
	@Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        ProductDAO dao = new ProductDAO();

        List<Product> products = dao.getAllProducts();

        System.out.println("Products size: " + products.size());
        

        request.setAttribute("products", products);

        RequestDispatcher rd = request.getRequestDispatcher("product.jsp");
        rd.forward(request, response); 
    }
}

