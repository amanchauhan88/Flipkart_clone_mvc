package Controller.regis.my;

import java.io.IOException;
import java.util.List;

import in.my.dao.CartDAO;
import in.my.model.CartItem;
import in.my.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	
        User user = (User) req.getSession().getAttribute("session_user");

        if (user == null) {
            res.sendRedirect("Login.html");
            return;
        }

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        CartDAO dao = new CartDAO();
        List<CartItem> cartItems = dao.getCartByUser(userId);
        
        System.out.print(cartItems.size());

        req.setAttribute("cartItems", cartItems);
        req.getRequestDispatcher("cart.jsp").forward(req, res);
    }
}
