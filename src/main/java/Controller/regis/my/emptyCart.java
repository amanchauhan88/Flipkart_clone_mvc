package Controller.regis.my;

import java.io.IOException;
import java.util.List;

import in.my.dao.CartDAO;
import in.my.model.CartItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/emptyCart")
public class emptyCart extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        
        req.getRequestDispatcher("emptyCart.jsp").forward(req, res);
    }
}
