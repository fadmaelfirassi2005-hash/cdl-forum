package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.DBConnection;
import model.User;

@WebServlet("/CreateTopicServlet")
public class CreateTopicServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if(user == null){
            response.sendRedirect("jsp/login.jsp");
            return;
        }

        String title  = request.getParameter("title");
        int moduleId  = Integer.parseInt(request.getParameter("module_id"));
        int userId    = user.getId();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO topics(title, module_id, user_id) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, title);
            ps.setInt(2, moduleId);
            ps.setInt(3, userId);
            ps.executeUpdate();
        } catch(Exception e){
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/jsp/module.jsp?module_id=" + moduleId);
    }
}
