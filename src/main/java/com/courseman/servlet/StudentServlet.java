package com.courseman.servlet;

import com.courseman.dao.CourseDAO;
import com.courseman.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/student")
public class StudentServlet extends HttpServlet {
    private CourseDAO courseDAO;

    public void init() {
        courseDAO = new CourseDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("enroll".equals(action)) {
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");
            if (user != null && "STUDENT".equals(user.getRole())) {
                int courseId = Integer.parseInt(request.getParameter("courseId"));
                if (courseDAO.enrollStudent(user.getId(), courseId)) {
                    response.sendRedirect("dashboard_student.jsp?message=Enrolled Successfully");
                } else {
                    response.sendRedirect("dashboard_student.jsp?error=Already Enrolled or Error");
                }
            } else {
                response.sendRedirect("index.jsp");
            }
        }
    }
}
