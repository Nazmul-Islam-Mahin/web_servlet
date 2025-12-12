package com.courseman.model;

public class Course {
    private int id;
    private String courseCode;
    private String courseName;
    private String description;
    private int teacherId;
    private String teacherName; // For display purposes

    public Course() {
    }

    public Course(int id, String courseCode, String courseName, String description, int teacherId) {
        this.id = id;
        this.courseCode = courseCode;
        this.courseName = courseName;
        this.description = description;
        this.teacherId = teacherId;
    }

    public Course(String courseCode, String courseName, String description, int teacherId) {
        this.courseCode = courseCode;
        this.courseName = courseName;
        this.description = description;
        this.teacherId = teacherId;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCourseCode() {
        return courseCode;
    }

    public void setCourseCode(String courseCode) {
        this.courseCode = courseCode;
    }

    public String getCourseName() {
        return courseName;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getTeacherId() {
        return teacherId;
    }

    public void setTeacherId(int teacherId) {
        this.teacherId = teacherId;
    }

    public String getTeacherName() {
        return teacherName;
    }

    public void setTeacherName(String teacherName) {
        this.teacherName = teacherName;
    }
}
