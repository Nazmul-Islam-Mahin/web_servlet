package com.courseman.servlet;

import com.courseman.dao.CourseDAO;
import com.courseman.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/teacher")
public class TeacherServlet extends HttpServlet {
    // Teacher specific actions if any (like grading?)
    // The requirement says "view list of registered students". This is a read
    // operation.
    // We can handle this in doGet to forward to a detail view.

    private CourseDAO courseDAO;

    public void init() {
        courseDAO = new CourseDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("viewStudents".equals(action)) {
            int courseId = Integer.parseInt(request.getParameter("courseId"));
            List<User> students = courseDAO.getStudentsInCourse(courseId);
            request.setAttribute("studentList", students);
            request.getRequestDispatcher("teacher_course_details.jsp").forward(request, response);
        }
    }
}
