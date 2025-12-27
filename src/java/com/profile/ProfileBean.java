package com.profile;

import java.io.Serializable;

public class ProfileBean implements Serializable {
    private int id;
    private String studentId;
    private String fullName;
    private String email;
    private String program;
    private String hobbies;
    private String intro;
    private String createdAt;
    
    // Constructors
    public ProfileBean() {}
    
    public ProfileBean(String studentId, String fullName, String email, 
                      String program, String hobbies, String intro) {
        this.studentId = studentId;
        this.fullName = fullName;
        this.email = email;
        this.program = program;
        this.hobbies = hobbies;
        this.intro = intro;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getStudentId() { return studentId; }
    public void setStudentId(String studentId) { this.studentId = studentId; }
    
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getProgram() { return program; }
    public void setProgram(String program) { this.program = program; }
    
    public String getHobbies() { return hobbies; }
    public void setHobbies(String hobbies) { this.hobbies = hobbies; }
    
    public String getIntro() { return intro; }
    public void setIntro(String intro) { this.intro = intro; }
    
    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }
}