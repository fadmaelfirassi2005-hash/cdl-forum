package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.DBConnection;
import model.User;

@WebServlet("/EditReplyServlet")
public class EditReplyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if(user == null){ response.sendRedirect("jsp/login.jsp"); return; }

        int    replyId  = Integer.parseInt(request.getParameter("reply_id"));
        int    moduleId = Integer.parseInt(request.getParameter("module_id"));
        String message  = request.getParameter("message");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE replies SET message=? WHERE id=? AND user_id=?"
            );
            ps.setString(1, message);
            ps.setInt(2, replyId);
            ps.setInt(3, user.getId());
            ps.executeUpdate();
        } catch(Exception e){ e.printStackTrace(); }

        response.sendRedirect(request.getContextPath() + "/jsp/module.jsp?module_id=" + moduleId);
    }
}
