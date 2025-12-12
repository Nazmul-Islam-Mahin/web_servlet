package com.courseman.servlet;

import com.courseman.dao.UserDAO;
import com.courseman.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = { "/auth", "/logout" })
public class AuthServlet extends HttpServlet {
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equals(action)) {
            login(request, response);
        } else if ("register".equals(action)) {
            register(request, response);
        } else {
            response.sendRedirect("index.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();
        if ("/logout".equals(path)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect("index.jsp?message=Logged out successfully");
        }
    }

    private void login(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = userDAO.validate(request.getParameter("username"), request.getParameter("password"));

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            String redirectPage = "index.jsp";
            switch (user.getRole()) {
                case "ADMIN":
                    redirectPage = "dashboard_admin.jsp";
                    break;
                case "TEACHER":
                    redirectPage = "dashboard_teacher.jsp";
                    break;
                case "STUDENT":
                    redirectPage = "dashboard_student.jsp";
                    break;
            }
            response.sendRedirect(redirectPage);
        } else {
            response.sendRedirect("index.jsp?error=Invalid Credentials");
        }
    }

    private void register(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = new User(
                request.getParameter("username"),
                request.getParameter("password"), // Should hash this!
                request.getParameter("role"),
                request.getParameter("fullName"));

        if (userDAO.register(user)) {
            response.sendRedirect("index.jsp?message=Registration Successful! Please Login.");
        } else {
            response.sendRedirect("index.jsp?error=Registration Failed (Username might be taken)");
        }
    }
}
