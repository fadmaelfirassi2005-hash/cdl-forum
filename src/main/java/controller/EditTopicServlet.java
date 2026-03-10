package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.DBConnection;
import model.User;

@WebServlet("/EditTopicServlet")
public class EditTopicServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if(user == null){ response.sendRedirect("jsp/login.jsp"); return; }

        int topicId   = Integer.parseInt(request.getParameter("topic_id"));
        int moduleId  = Integer.parseInt(request.getParameter("module_id"));
        String title  = request.getParameter("title");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE topics SET title=? WHERE id=? AND user_id=?"
            );
            ps.setString(1, title);
            ps.setInt(2, topicId);
            ps.setInt(3, user.getId());
            ps.executeUpdate();
        } catch(Exception e){
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/jsp/module.jsp?module_id=" + moduleId);
    }
}
