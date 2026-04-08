package Controller.regis.my;

import java.io.IOException;

import in.my.dao.CartDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            res.sendRedirect("Login.html");
            return;
        }

        int productId = Integer.parseInt(req.getParameter("id"));

        CartDAO dao = new CartDAO();
        dao.addToCart(userId, productId);

        res.sendRedirect("products");
    }
}
