package controller;

import dao.DBConnection;
import model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AddReplyServlet")
public class AddReplyServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if(user == null){
            response.sendRedirect("jsp/login.jsp");
            return;
        }

        String message = request.getParameter("message");
        int topicId    = Integer.parseInt(request.getParameter("topic_id"));
        int moduleId   = Integer.parseInt(request.getParameter("module_id"));
        int userId     = user.getId();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO replies(message, user_id, topic_id) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, message);
            ps.setInt(2, userId);
            ps.setInt(3, topicId);
            ps.executeUpdate();
        } catch(Exception e){
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/jsp/module.jsp?module_id=" + moduleId);
    }
}
