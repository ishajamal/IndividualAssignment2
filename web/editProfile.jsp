<%-- 
    Document   : editProfile
    Created on : Dec 25, 2025, 8:25:24 PM
    Author     : User
--%>

<%@page import="com.profile.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Student Profile</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Playfair+Display:wght@500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Edit Page Specific Styles */
        .edit-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .edit-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f97316;
        }
        
        .edit-header h1 {
            color: #ea580c;
            font-size: 2.2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }
        
        .edit-form-container {
            background: white;
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            border: 1px solid #e5e7eb;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #374151;
            font-size: 1rem;
        }
        
        .form-label i {
            color: #ea580c;
            margin-right: 8px;
            width: 20px;
        }
        
        .form-input {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e5e7eb;
            border-radius: 10px;
            font-family: 'Poppins', sans-serif;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #fafafa;
        }
        
        .form-input:focus {
            outline: none;
            border-color: #f97316;
            background: white;
            box-shadow: 0 0 0 3px rgba(249, 115, 22, 0.1);
        }
        
        .form-textarea {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e5e7eb;
            border-radius: 10px;
            font-family: 'Poppins', sans-serif;
            font-size: 1rem;
            min-height: 120px;
            resize: vertical;
            transition: all 0.3s ease;
            background: #fafafa;
        }
        
        .form-textarea:focus {
            outline: none;
            border-color: #f97316;
            background: white;
            box-shadow: 0 0 0 3px rgba(249, 115, 22, 0.1);
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        @media (max-width: 768px) {
            .form-row {
                grid-template-columns: 1fr;
            }
        }
        
        .form-actions {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #e5e7eb;
        }
        
        .btn-update {
            padding: 14px 32px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1.1rem;
            display: flex;
            align-items: center;
            gap: 10px;
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-update:hover {
            background: linear-gradient(135deg, #059669, #047857);
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
        }
        
        .btn-cancel {
            padding: 14px 32px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1.1rem;
            display: flex;
            align-items: center;
            gap: 10px;
            background: #6b7280;
            color: white;
            border: none;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        
        .btn-cancel:hover {
            background: #4b5563;
            transform: translateY(-2px);
        }
        
        .current-data {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            border-radius: 10px;
            padding: 15px;
            margin-top: 10px;
            font-size: 0.95rem;
            color: #065f46;
        }
        
        .current-data strong {
            color: #059669;
        }
        
        .required {
            color: #ef4444;
            margin-left: 4px;
        }
        
        /* Success/Error Messages */
        .status-message {
            padding: 16px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 500;
        }
        
        .success-msg {
            background: #f0fdf4;
            border: 2px solid #bbf7d0;
            color: #16a34a;
        }
        
        .error-msg {
            background: #fef2f2;
            border: 2px solid #fecaca;
            color: #dc2626;
        }
        
        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #6b7280;
            text-decoration: none;
            margin-bottom: 20px;
            font-weight: 500;
        }
        
        .back-link:hover {
            color: #374151;
        }
    </style>
</head>
<body>
    <div class="app-container">
        <!-- Back Button -->
        <a href="ProfileServlet?action=viewAll" class="back-link">
            <i class="fas fa-arrow-left"></i> Back to All Profiles
        </a>
        
        <div class="edit-container">
            <header class="edit-header">
                <h1>
                    <i class="fas fa-user-edit"></i> Edit Student Profile
                </h1>
            </header>
            
            <!-- Messages -->
            <%
                String message = request.getParameter("message");
                String error = request.getParameter("error");
                
                if ("updated".equals(message)) {
            %>
                <div class="status-message success-msg">
                    <i class="fas fa-check-circle"></i> 
                    <span>Profile has been updated successfully!</span>
                </div>
            <%
                }
                
                if ("update_failed".equals(error)) {
            %>
                <div class="status-message error-msg">
                    <i class="fas fa-exclamation-circle"></i> 
                    <span>Failed to update profile. Please try again.</span>
                </div>
            <%
                }
            %>
            
            <!-- Get parameters from URL -->
            <%
                String id = request.getParameter("id");
                String name = request.getParameter("name");
                String studentID = request.getParameter("studentID");
                String program = request.getParameter("program");
                String email = request.getParameter("email");
                String hobbies = request.getParameter("hobbies");
                String intro = request.getParameter("intro");
                
                // Decode URL parameters
                if (name != null) name = java.net.URLDecoder.decode(name, "UTF-8");
                if (program != null) program = java.net.URLDecoder.decode(program, "UTF-8");
                if (hobbies != null) hobbies = java.net.URLDecoder.decode(hobbies, "UTF-8");
                if (intro != null) intro = java.net.URLDecoder.decode(intro, "UTF-8");
            %>
            
            <div class="edit-form-container">
                <form action="ProfileServlet" method="POST" id="editForm">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="<%= id != null ? id : "" %>">
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">
                                <i class="fas fa-user"></i> Full Name <span class="required">*</span>
                            </label>
                            <input type="text" 
                                   name="fullName" 
                                   class="form-input" 
                                   value="<%= name != null ? name : "" %>" 
                                   required
                                   placeholder="Enter full name">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">
                                <i class="fas fa-id-card"></i> Student ID <span class="required">*</span>
                            </label>
                            <input type="text" 
                                   name="studentId" 
                                   class="form-input" 
                                   value="<%= studentID != null ? studentID : "" %>" 
                                   required
                                   placeholder="Enter student ID">
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">
                                <i class="fas fa-graduation-cap"></i> Program <span class="required">*</span>
                            </label>
                            <input type="text" 
                                   name="program" 
                                   class="form-input" 
                                   value="<%= program != null ? program : "" %>" 
                                   required
                                   placeholder="e.g., Computer Science">
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label">
                                <i class="fas fa-envelope"></i> Email Address <span class="required">*</span>
                            </label>
                            <input type="email" 
                                   name="email" 
                                   class="form-input" 
                                   value="<%= email != null ? email : "" %>" 
                                   required
                                   placeholder="student@university.edu">
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">
                            <i class="fas fa-heart"></i> Hobbies & Interests
                        </label>
                        <input type="text" 
                               name="hobbies" 
                               class="form-input" 
                               value="<%= hobbies != null ? hobbies : "" %>" 
                               placeholder="e.g., Reading, Swimming, Programming">
                        <div class="current-data">
                            <i class="fas fa-info-circle"></i> Separate multiple hobbies with commas
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">
                            <i class="fas fa-file-alt"></i> Personal Introduction
                        </label>
                        <textarea name="intro" 
                                  class="form-textarea" 
                                  placeholder="Tell us about yourself..."><%= intro != null ? intro : "" %></textarea>
                    </div>
                    
                    <!-- Current Data Summary -->
                    <div class="form-group">
                        <label class="form-label">
                            <i class="fas fa-database"></i> Current Profile Data
                        </label>
                        <div class="current-data">
                            <p><strong>Profile ID:</strong> <%= id != null ? id : "N/A" %></p>
                            <p><strong>Last Updated:</strong> <%= new java.util.Date() %></p>
                            <p><small><i class="fas fa-lightbulb"></i> Only fields marked with <span class="required">*</span> are required</small></p>
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="submit" class="btn-update">
                            <i class="fas fa-save"></i> Update Profile
                        </button>
                        <a href="ProfileServlet?action=viewAll" class="btn-cancel">
                            <i class="fas fa-times"></i> Cancel
                        </a>
                    </div>
                </form>
            </div>
            
            <!-- Quick Actions -->
            <div style="margin-top: 30px; text-align: center;">
                <div style="display: flex; gap: 15px; justify-content: center; flex-wrap: wrap;">
                    <a href="viewProfiles.jsp" class="btn-secondary" style="padding: 10px 20px;">
                        <i class="fas fa-list"></i> View All Profiles
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <script>
    // Form validation
    document.getElementById('editForm').addEventListener('submit', function(e) {
        const fullName = document.querySelector('input[name="fullName"]').value.trim();
        const studentId = document.querySelector('input[name="studentId"]').value.trim();
        const program = document.querySelector('input[name="program"]').value.trim();
        const email = document.querySelector('input[name="email"]').value.trim();
        
        if (!fullName || !studentId || !program || !email) {
            e.preventDefault();
            alert('Please fill in all required fields (marked with *)');
            return false;
        }
        
        // Email validation
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            e.preventDefault();
            alert('Please enter a valid email address');
            return false;
        }
        
        // Confirm update - THIS IS THE POPUP YOU WANT
        if (!confirm('Are you sure you want to update this profile?\n\nClick "OK" to update or "Cancel" to go back.')) {
            e.preventDefault();
            return false;
        }
        
        // If user clicks OK, form will submit normally to ProfileServlet
        // ProfileServlet will then redirect to viewAll page
        return true;
    });
    
    // Optional: Add loading state when form is submitting
    document.getElementById('editForm').addEventListener('submit', function() {
        const submitBtn = this.querySelector('.btn-update');
        if (submitBtn) {
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Updating...';
            submitBtn.disabled = true;
        }
    });
    
    // REMOVED: beforeunload event listener (this was causing the unwanted "Leave site?" popup)
    // REMOVED: data-original tracking
</script>
</body>
</html>
