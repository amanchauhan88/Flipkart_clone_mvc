import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import Db.connection.DbConnection;
import in.my.model.User;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/delete")
public class DeleteUser extends HttpServlet {
	protected void Post(HttpServletRequest req, HttpServletResponse res)

			throws ServletException, IOException {

		HttpSession session = req.getSession();

		User user = (User) session.getAttribute("session_user");

		if (user == null) {
			res.sendRedirect("Login.html");
			return;
		}
		int userid = user.getId();

		try {
			Connection con = DbConnection.getConnection();

			String sql = "DELETE FROM users WHERE id=? ";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, userid);

			int count = ps.executeUpdate();

			if (count > 0) {

				session.invalidate();

				RequestDispatcher rd = req.getRequestDispatcher("/Register.html");
				rd.forward(req, res);

			} else {
//				
				RequestDispatcher rd = req.getRequestDispatcher("/Login.html");
				rd.include(req, res);
			}

			ps.close();
			con.close();

		} catch (Exception e) {
			e.printStackTrace();
			res.getWriter().println("Deletion Failed");
		}

	}
}
