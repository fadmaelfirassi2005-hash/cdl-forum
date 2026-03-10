package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.DBConnection;
import model.User;

@WebServlet("/DeleteTopicServlet")
public class DeleteTopicServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if(user == null){ response.sendRedirect("jsp/login.jsp"); return; }

        int topicId  = Integer.parseInt(request.getParameter("topic_id"));
        int moduleId = Integer.parseInt(request.getParameter("module_id"));

        try {
            Connection con = DBConnection.getConnection();
            // Delete replies first (foreign key)
            PreparedStatement ps1 = con.prepareStatement("DELETE FROM replies WHERE topic_id=?");
            ps1.setInt(1, topicId);
            ps1.executeUpdate();
            // Delete topic (only if owner)
            PreparedStatement ps2 = con.prepareStatement("DELETE FROM topics WHERE id=? AND user_id=?");
            ps2.setInt(1, topicId);
            ps2.setInt(2, user.getId());
            ps2.executeUpdate();
        } catch(Exception e){
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/jsp/module.jsp?module_id=" + moduleId);
    }
}
