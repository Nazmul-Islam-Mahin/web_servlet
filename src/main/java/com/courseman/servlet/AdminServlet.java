package com.courseman.servlet;

import com.courseman.dao.CourseDAO;
import com.courseman.dao.UserDAO;
import com.courseman.model.Course;
import com.courseman.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private CourseDAO courseDAO;
    private UserDAO userDAO;

    public void init() {
        courseDAO = new CourseDAO();
        userDAO = new UserDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("addCourse".equals(action)) {
            Course course = new Course(
                    request.getParameter("courseCode"),
                    request.getParameter("courseName"),
                    request.getParameter("description"),
                    Integer.parseInt(request.getParameter("teacherId")));
            courseDAO.addCourse(course);
            response.sendRedirect("dashboard_admin.jsp?message=Course Added");
        } else if ("registerUser".equals(action)) {
            User user = new User(
                    request.getParameter("username"),
                    request.getParameter("password"),
                    request.getParameter("role"),
                    request.getParameter("fullName"));
            userDAO.register(user);
            response.sendRedirect("dashboard_admin.jsp?message=User Created");
        }
    }

    // We can use doGet to verify admin role before rendering JSP, or just use JSP
    // with bean/tag checks
    // For simplicity in this lab, we'll let JSPs access data via imports or simple
    // request forwarding if more logic needed
    // But let's demonstrate forwarding data for "View Courses" if needed.
    // However, the JSPs usually call DAOs directly in simple JSP/Servlet labs, OR
    // use JSTL `useBean`.
    // Let's stick to the prompt's simplicity. JSPs will have some java code or
    // handle display.
}
