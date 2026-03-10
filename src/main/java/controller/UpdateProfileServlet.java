package controller;

import java.io.File;
import java.io.IOException;

import dao.UserDAO;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.http.Part;

@WebServlet("/updateProfile")
@MultipartConfig
public class UpdateProfileServlet extends HttpServlet {

private static final long serialVersionUID = 1L;

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

HttpSession session = request.getSession();
User user = (User) session.getAttribute("user");

if(user == null){
response.sendRedirect("jsp/login.jsp");
return;
}

String name = request.getParameter("name");
String email = request.getParameter("email");

Part filePart = request.getPart("profileImage");

if(filePart != null && filePart.getSize() > 0){

String fileName = filePart.getSubmittedFileName();

String uploadPath = getServletContext().getRealPath("") + File.separator + "images";

File uploadDir = new File(uploadPath);

if(!uploadDir.exists()){
uploadDir.mkdir();
}

filePart.write(uploadPath + File.separator + fileName);

user.setImage(fileName);
}

user.setName(name);
user.setEmail(email);

UserDAO dao = new UserDAO();
dao.updateUser(user);

session.setAttribute("user", user);

response.sendRedirect("jsp/profile.jsp");
}
}