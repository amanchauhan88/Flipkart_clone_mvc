package Controller.regis.my;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Db.connection.DbConnection;
import in.my.model.User;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class LoginUser extends HttpServlet {

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse res)

			throws ServletException, IOException {

		PrintWriter out = res.getWriter();
		res.setContentType("text/html");

		String userNum = req.getParameter("number1");
		String userPass = req.getParameter("pass1");

		try {
			Connection con = DbConnection.getConnection();

			String sql = "SELECT * FROM users WHERE number=? AND password=? ";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, userNum);
			ps.setString(2, userPass);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				User user = new User();
				user.setName(rs.getString("name"));
				user.setNumber(rs.getString("number"));
				user.setPassword(rs.getString("password"));
				user.setId(rs.getInt("id"));
				 user.setImage(rs.getString("image"));


				HttpSession session = req.getSession();
				session.setAttribute("session_user", user);
				session.setAttribute("userId", user.getId());


//				out.print("<h2 style='color:green'> login succesfull!</h2>");
				RequestDispatcher rd = req.getRequestDispatcher("/home.jsp");
				rd.forward(req, res);

			} else {
				out.print("<h2 style='color:red'> login failed!</h2>");
				RequestDispatcher rd = req.getRequestDispatcher("/Login.html");
				rd.include(req, res);
			}

			ps.close();
			con.close();

		} catch (Exception e) {
			e.printStackTrace();
			res.getWriter().println("login Failed");
		}

	}
}
