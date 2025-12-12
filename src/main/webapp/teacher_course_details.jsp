<%@ include file="header.jsp" %>
    <%@ page import="com.courseman.model.User" %>
        <%@ page import="java.util.List" %>

            <% User user=(User) session.getAttribute("user"); if (user==null || !"TEACHER".equals(user.getRole())) {
                response.sendRedirect("index.jsp"); return; } // Data is set in request scope by TeacherServlet
                List<User> students = (List<User>) request.getAttribute("studentList");
                    %>

                    <div class="row">
                        <div class="col-md-12 mb-3">
                            <a href="dashboard_teacher.jsp" class="btn btn-outline-secondary">&larr; Back to
                                Dashboard</a>
                        </div>
                        <div class="col-md-12">
                            <div class="card p-4">
                                <h4>Enrolled Students</h4>
                                <% if (students==null || students.isEmpty()) { %>
                                    <p>No students enrolled in this course yet.</p>
                                    <% } else { %>
                                        <table class="table table-striped">
                                            <thead>
                                                <tr>
                                                    <th>Student Name</th>
                                                    <th>Username</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% for(User s : students) { %>
                                                    <tr>
                                                        <td>
                                                            <%= s.getFullName() %>
                                                        </td>
                                                        <td>
                                                            <%= s.getUsername() %>
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                            </tbody>
                                        </table>
                                        <% } %>
                            </div>
                        </div>
                    </div>

                    <%@ include file="footer.jsp" %>