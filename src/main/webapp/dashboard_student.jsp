<%@ include file="header.jsp" %>
    <%@ page import="com.courseman.dao.CourseDAO" %>
        <%@ page import="com.courseman.model.Course" %>
            <%@ page import="com.courseman.model.User" %>
                <%@ page import="java.util.List" %>

                    <% User user=(User) session.getAttribute("user"); if (user==null ||
                        !"STUDENT".equals(user.getRole())) { response.sendRedirect("index.jsp"); return; } CourseDAO
                        courseDAO=new CourseDAO(); List<Course> allCourses = courseDAO.getAllCourses();
                        List<Course> myCourses = courseDAO.getCoursesByStudent(user.getId());
                            %>

                            <div class="row">
                                <div class="col-md-12">
                                    <h2 class="page-header">Student Dashboard</h2>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="card p-4 mb-4">
                                        <h4>My Registered Courses</h4>
                                        <% if (myCourses.isEmpty()) { %>
                                            <p>You have not registered for any courses yet.</p>
                                            <% } else { %>
                                                <ul class="list-group">
                                                    <% for(Course c : myCourses) { %>
                                                        <li
                                                            class="list-group-item d-flex justify-content-between align-items-center">
                                                            <div>
                                                                <strong>
                                                                    <%= c.getCourseCode() %>
                                                                </strong>: <%= c.getCourseName() %><br>
                                                                    <small class="text-muted">Teacher: <%=
                                                                            c.getTeacherName() %></small>
                                                            </div>
                                                        </li>
                                                        <% } %>
                                                </ul>
                                                <% } %>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="card p-4">
                                        <h4>Available Courses</h4>
                                        <div class="table-responsive">
                                            <table class="table">
                                                <thead>
                                                    <tr>
                                                        <th>Code</th>
                                                        <th>Name</th>
                                                        <th>Action</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <% for(Course c : allCourses) { boolean isRegistered=false;
                                                        for(Course mc : myCourses) { if(mc.getId()==c.getId()) {
                                                        isRegistered=true; break; } } %>
                                                        <tr>
                                                            <td>
                                                                <%= c.getCourseCode() %>
                                                            </td>
                                                            <td>
                                                                <%= c.getCourseName() %>
                                                            </td>
                                                            <td>
                                                                <% if(isRegistered) { %>
                                                                    <span class="badge bg-success">Registered</span>
                                                                    <% } else { %>
                                                                        <form action="student" method="post">
                                                                            <input type="hidden" name="action"
                                                                                value="enroll">
                                                                            <input type="hidden" name="courseId"
                                                                                value="<%= c.getId() %>">
                                                                            <button type="submit"
                                                                                class="btn btn-sm btn-primary">Enroll</button>
                                                                        </form>
                                                                        <% } %>
                                                            </td>
                                                        </tr>
                                                        <% } %>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <%@ include file="footer.jsp" %>