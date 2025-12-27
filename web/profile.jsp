<%-- 
    Document   : profile
    Created on : Dec 25, 2025, 5:06:56 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Details</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Playfair+Display:wght@500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="app-container">
        <header class="app-header">
            <h1><i class="fas fa-user-circle"></i> Profile Details</h1>
        </header>
        
        <!-- Check if this is from CREATE (not VIEW) -->
        <%
            // If "message" attribute exists and equals "saved", it's from CREATE
            String message = (String) request.getAttribute("message");
            boolean isFromCreate = "Profile saved successfully to JavaDB!".equals(message);
            
            if (isFromCreate) {
        %>
        <div class="success-message">
            <i class="fas fa-check-circle"></i>
            <h2>Profile Saved Successfully!</h2>
        </div>
        <% } %>
        
        <div class="card profile-card">
            <h2>Profile Information</h2>
            
            <div class="progress-bar">
                <div class="progress-step">1</div>
                <div class="progress-step active">2</div>
            </div>
            
            <%
                // Get data from URL parameters (when coming from View Details)
                String name = request.getParameter("name");
                String studentID = request.getParameter("studentID");
                String program = request.getParameter("program");
                String email = request.getParameter("email");
                String hobbies = request.getParameter("hobbies");
                String intro = request.getParameter("intro");
                
                // Decode URL parameters if they exist
                if (name != null) name = java.net.URLDecoder.decode(name, "UTF-8");
                if (program != null) program = java.net.URLDecoder.decode(program, "UTF-8");
                if (hobbies != null) hobbies = java.net.URLDecoder.decode(hobbies, "UTF-8");
                if (intro != null) intro = java.net.URLDecoder.decode(intro, "UTF-8");
                
                // If URL parameters are empty, try getting from attributes (when coming from insert)
                if (name == null || name.isEmpty()) {
                    name = (String) request.getAttribute("name");
                }
                if (studentID == null || studentID.isEmpty()) {
                    studentID = (String) request.getAttribute("studentID");
                }
                if (program == null || program.isEmpty()) {
                    program = (String) request.getAttribute("program");
                }
                if (email == null || email.isEmpty()) {
                    email = (String) request.getAttribute("email");
                }
                if (hobbies == null || hobbies.isEmpty()) {
                    hobbies = (String) request.getAttribute("hobbies");
                }
                if (intro == null || intro.isEmpty()) {
                    intro = (String) request.getAttribute("intro");
                }
            %>
            
            <div class="profile-section">
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-user"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Full Name</span>
                        <span class="field-value">
                            <%= (name != null && !name.isEmpty()) ? name : "Not provided" %>
                        </span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-id-card"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Student ID</span>
                        <span class="field-value">
                            <%= (studentID != null && !studentID.isEmpty()) ? studentID : "Not provided" %>
                        </span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Program of Study</span>
                        <span class="field-value">
                            <%= (program != null && !program.isEmpty()) ? program : "Not provided" %>
                        </span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Email Address</span>
                        <span class="field-value">
                            <%= (email != null && !email.isEmpty()) ? email : "Not provided" %>
                        </span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-heart"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Hobbies & Interests</span>
                        <span class="field-value">
                            <%= (hobbies != null && !hobbies.isEmpty()) ? hobbies : "Not specified" %>
                        </span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-comment"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Personal Introduction</span>
                        <span class="field-value">
                            <%= (intro != null && !intro.isEmpty()) ? intro : "No introduction provided" %>
                        </span>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Action Buttons -->
        <div class="action-buttons">
            <a href="index.html" class="btn-secondary">
                <i class="fas fa-plus"></i> Create New Profile
            </a>
            <a href="ProfileServlet?action=viewAll" class="btn-primary">
                <i class="fas fa-list"></i> View All Profiles
            </a>
        </div>
    </div>
</body>
</html>