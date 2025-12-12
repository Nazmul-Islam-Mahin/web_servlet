<%@ include file="header.jsp" %>
    <%@ page import="com.courseman.dao.CourseDAO" %>
        <%@ page import="com.courseman.model.Course" %>
            <%@ page import="com.courseman.model.User" %>
                <%@ page import="java.util.List" %>

                    <% User user=(User) session.getAttribute("user"); if (user==null ||
                        !"TEACHER".equals(user.getRole())) { response.sendRedirect("index.jsp"); return; } CourseDAO
                        courseDAO=new CourseDAO(); List<Course> myCourses = courseDAO.getCoursesByTeacher(user.getId());
                        %>

                        <div class="row">
                            <div class="col-md-12">
                                <h2 class="page-header">Teacher Dashboard</h2>
                                <p>Welcome, <%= user.getFullName() %>
                                </p>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-8">
                                <div class="card p-4">
                                    <h4>Assigned Courses</h4>
                                    <% if (myCourses.isEmpty()) { %>
                                        <p>No courses assigned to you yet.</p>
                                        <% } else { %>
                                            <div class="list-group">
                                                <% for(Course c : myCourses) { %>
                                                    <div class="list-group-item list-group-item-action">
                                                        <div class="d-flex w-100 justify-content-between">
                                                            <h5 class="mb-1">
                                                                <%= c.getCourseName() %> (<%= c.getCourseCode() %>)
                                                            </h5>
                                                            <a href="teacher?action=viewStudents&courseId=<%= c.getId() %>"
                                                                class="btn btn-sm btn-primary">View Students</a>
                                                        </div>
                                                        <p class="mb-1">
                                                            <%= c.getDescription() %>
                                                        </p>
                                                    </div>
                                                    <% } %>
                                            </div>
                                            <% } %>
                                </div>
                            </div>
                        </div>

                        <%@ include file="footer.jsp" %>