package controller;

import java.io.IOException;
import java.io.File;

import dao.UserDAO;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.http.Part;

@WebServlet("/registerUser")
@MultipartConfig
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        /* -------- IMAGE UPLOAD -------- */

        Part filePart = request.getPart("profileImage");
        String fileName = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") + "images";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        filePart.write(uploadPath + File.separator + fileName);

        /* -------- USER OBJECT -------- */

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setImage(fileName);

        /* -------- SAVE USER -------- */

        UserDAO dao = new UserDAO();
        boolean status = dao.register(user);

        if(status){
            response.sendRedirect("jsp/login.jsp");
        }else{
            response.getWriter().println("Registration Failed");
        }
    }
}