package Controller.regis.my;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import Db.connection.DbConnection;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/Register")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1MB
		maxFileSize = 1024 * 1024 * 5, // 5MB
		maxRequestSize = 1024 * 1024 * 10 // 10MB
)
public class Registration extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		PrintWriter out = res.getWriter();
		res.setContentType("text/html");

		String userName = req.getParameter("name1");
		String userNum = req.getParameter("number1");
		String userPass = req.getParameter("pass1");

		// 📷 IMAGE PART
		Part part = req.getPart("image");
		String imagePath = "uploads/profile-pic.svg";

		if (part != null && part.getSize() > 0) {
			String fileName = System.currentTimeMillis() + "_" + part.getSubmittedFileName();

			String uploadPath = getServletContext().getRealPath("/") + "uploads";
			File uploadDir = new File(uploadPath);
			if (!uploadDir.exists())
				uploadDir.mkdir();

			part.write(uploadPath + File.separator + fileName);

			imagePath = "uploads/" + fileName;
		}

		if (userNum == null || userName == null || userPass == null || userNum.trim().isEmpty()
				|| userName.trim().isEmpty() || userPass.trim().isEmpty()) {

			res.sendRedirect("Register.html");
			return;
		}

		try {
			Connection con = DbConnection.getConnection();

			String sql = "INSERT INTO users(name, number, password,image) VALUES (?, ?, ?, ?)";
			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, userName);
			ps.setString(2, userNum);
			ps.setString(3, userPass);
			ps.setString(4, imagePath); // ✅ IMAGE PATH

			int count = ps.executeUpdate();
			if (count > 0) {
				// ✅ redirect AFTER successful insert
//				out.print("<h2 style='color:green'> Registration succesfull!</h2>");
				res.sendRedirect("Login.html");

			} else {
				out.print("<h2 style='color:red'> Registration failed!</h2>");

				RequestDispatcher rd = req.getRequestDispatcher("/Register.html");
				rd.include(req, res);
			}

			ps.close();
			con.close();

		} catch (Exception e) {
			e.printStackTrace();
			res.getWriter().println("Registration Failed");
		}
	}


}
