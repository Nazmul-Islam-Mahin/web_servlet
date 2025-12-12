<%@ include file="header.jsp" %>
    <%@ page import="com.courseman.dao.UserDAO" %>
        <%@ page import="com.courseman.model.User" %>
            <%@ page import="java.util.List" %>

                <% User user=(User) session.getAttribute("user"); if (user==null || !"ADMIN".equals(user.getRole())) {
                    response.sendRedirect("index.jsp"); return; } UserDAO userDAO=new UserDAO(); List<User> teachers =
                    userDAO.getUsersByRole("TEACHER");
                    %>

                    <div class="row">
                        <div class="col-md-12">
                            <h2 class="page-header">Admin Dashboard</h2>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="card p-4 mb-4">
                                <h4>Add New Course</h4>
                                <form action="admin" method="post">
                                    <input type="hidden" name="action" value="addCourse">
                                    <div class="mb-3">
                                        <label class="form-label">Course Code</label>
                                        <input type="text" name="courseCode" class="form-control"
                                            placeholder="e.g. CSE-101" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Course Name</label>
                                        <input type="text" name="courseName" class="form-control" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Description</label>
                                        <textarea name="description" class="form-control"></textarea>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Assign Teacher</label>
                                        <select name="teacherId" class="form-select">
                                            <option value="0">Select Teacher</option>
                                            <% for(User t : teachers) { %>
                                                <option value="<%= t.getId() %>">
                                                    <%= t.getFullName() %> (<%= t.getUsername() %>)
                                                </option>
                                                <% } %>
                                        </select>
                                    </div>
                                    <button type="submit" class="btn btn-primary">Create Course</button>
                                </form>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="card p-4">
                                <h4>Create New User</h4>
                                <form action="admin" method="post">
                                    <input type="hidden" name="action" value="registerUser">
                                    <div class="mb-3">
                                        <label class="form-label">Full Name</label>
                                        <input type="text" name="fullName" class="form-control" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Username</label>
                                        <input type="text" name="username" class="form-control" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Password</label>
                                        <input type="password" name="password" class="form-control" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Role</label>
                                        <select name="role" class="form-select">
                                            <option value="TEACHER">Teacher</option>
                                            <option value="STUDENT">Student</option>
                                            <option value="ADMIN">Admin</option>
                                        </select>
                                    </div>
                                    <button type="submit" class="btn btn-primary">Create User</button>
                                </form>
                            </div>
                        </div>
                    </div>

                    <%@ include file="footer.jsp" %>