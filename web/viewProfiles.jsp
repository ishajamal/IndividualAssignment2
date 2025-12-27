<%@page import="com.profile.ProfileBean, java.util.List, java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Playfair+Display:wght@500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/viewProfiles.css">
</head>
<body>
    <div class="app-container">
        <header class="app-header">
            <h1><i class="fas fa-users"></i> All Student Profiles</h1>
        </header>
        
        <!-- Messages -->
        <%
            String message = request.getParameter("message");
            String error = request.getParameter("error");
            
            if ("deleted".equals(message)) {
        %>
            <div class="status-message success-msg">
                <i class="fas fa-check-circle"></i> 
                <span>Profile has been deleted successfully from database.</span>
            </div>
        <%
            }
            
            if ("updated".equals(message)) {
        %>
            <div class="status-message success-msg">
                <i class="fas fa-check-circle"></i> 
                <span>Profile has been updated successfully.</span>
            </div>
        <%
            }
            
            if ("delete_failed".equals(error)) {
        %>
            <div class="status-message error-msg">
                <i class="fas fa-exclamation-circle"></i> 
                <span>Failed to delete profile. Please try again.</span>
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
        
        <!-- Search Section -->
        <div class="search-box">
            <h3 class="search-title">
                <i class="fas fa-search"></i> Search Profiles
            </h3>
            <form action="ProfileServlet" method="GET" class="search-form">
                <input type="hidden" name="action" value="search">
                <input type="text" name="keyword" placeholder="Search by name, student ID, program, or hobby...">
                <button type="submit" class="btn-primary search-btn">
                    <i class="fas fa-search"></i> Search
                </button>
            </form>
        </div>
        
        <!-- Action Buttons with View Toggle -->
        <div class="action-buttons-container">
            <a href="index.html" class="btn-primary">
                <i class="fas fa-plus"></i> Add New Profile
            </a>
            <a href="ProfileServlet?action=viewAll" class="btn-secondary">
                <i class="fas fa-sync-alt"></i> Refresh List
            </a>
            
            <!-- Toggle view button -->
            <%
                String viewMode = request.getParameter("view");
                boolean showAllTable = "table".equals(viewMode);
            %>
            <button onclick="toggleView()" class="toggle-view-btn">
                <i class="fas fa-<%= showAllTable ? "th-large" : "table" %>"></i>
                <%= showAllTable ? "Show Card View" : "Show All in Table" %>
            </button>
        </div>
        
        <!-- Profiles Display -->
        <div class="profiles-container">
            <%
                List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles");
                String searchKeyword = (String) request.getAttribute("searchKeyword");
                
                if (profiles != null && !profiles.isEmpty()) {
                    int totalProfiles = profiles.size();
                    int displayCount = showAllTable ? totalProfiles : Math.min(6, totalProfiles);
                    
                    if (showAllTable) {
            %>
                <!-- Table View -->
                <table class="profiles-table">
                    <thead>
                        <tr>
                            <th>Student ID</th>
                            <th>Full Name</th>
                            <th>Program</th>
                            <th>Email</th>
                            <th>Hobbies</th>
                            <th>Created Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            for (int i = 0; i < displayCount; i++) {
                                ProfileBean profile = profiles.get(i);
                        %>
                        <tr>
                            <td><%= profile.getStudentId() %></td>
                            <td><strong><%= profile.getFullName() %></strong></td>
                            <td><%= profile.getProgram() %></td>
                            <td><%= profile.getEmail() %></td>
                            <td><%= profile.getHobbies() != null ? profile.getHobbies() : "Not specified" %></td>
                            <td><%= profile.getCreatedAt() != null ? profile.getCreatedAt() : "N/A" %></td>
                            <td class="table-actions">
                                <!-- Edit Button -->
                                <a href="editProfile.jsp?id=<%= profile.getId() %>&name=<%= java.net.URLEncoder.encode(profile.getFullName()) %>&studentID=<%= profile.getStudentId() %>&program=<%= java.net.URLEncoder.encode(profile.getProgram()) %>&email=<%= profile.getEmail() %>&hobbies=<%= java.net.URLEncoder.encode(profile.getHobbies() != null ? profile.getHobbies() : "") %>&intro=<%= java.net.URLEncoder.encode(profile.getIntro() != null ? profile.getIntro() : "") %>" 
                                   class="edit-table-link">
                                    <i class="fas fa-edit"></i> Edit
                                </a>
                                
                                <!-- View Button -->
                                <a href="profile.jsp?name=<%= java.net.URLEncoder.encode(profile.getFullName()) %>&studentID=<%= profile.getStudentId() %>&program=<%= java.net.URLEncoder.encode(profile.getProgram()) %>&email=<%= profile.getEmail() %>&hobbies=<%= java.net.URLEncoder.encode(profile.getHobbies() != null ? profile.getHobbies() : "") %>&intro=<%= java.net.URLEncoder.encode(profile.getIntro() != null ? profile.getIntro() : "") %>" 
                                   class="view-table-link">
                                    <i class="fas fa-eye"></i> View
                                </a>
                                
                                <!-- Delete Button -->
                                <form action="ProfileServlet" method="POST" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= profile.getId() %>">
                                    <button type="submit" class="delete-table-link"
                                            onclick="return confirm('Delete <%= profile.getFullName() %>?')">
                                        <i class="fas fa-trash"></i> Delete
                                    </button>
                                </form>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            <%
                    } else {
            %>
                <!-- Card View (Limited to 6, showing in 3x2 grid) -->
                <div class="profiles-grid">
                    <%
                        for (int i = 0; i < displayCount; i++) {
                            ProfileBean profile = profiles.get(i);
                    %>
                    <div class="profile-card">
                        <div class="profile-header">
                            <h3 class="profile-name">
                                <i class="fas fa-user"></i> <%= profile.getFullName() %>
                            </h3>
                            <span class="student-id-badge">ID: <%= profile.getStudentId() %></span>
                        </div>
                        
                        <div class="profile-details">
                            <div class="detail-item">
                                <i class="fas fa-graduation-cap"></i>
                                <div>
                                    <span class="detail-label">Program</span>
                                    <span class="detail-value"><%= profile.getProgram() %></span>
                                </div>
                            </div>
                            
                            <div class="detail-item">
                                <i class="fas fa-envelope"></i>
                                <div>
                                    <span class="detail-label">Email</span>
                                    <span class="detail-value"><%= profile.getEmail() %></span>
                                </div>
                            </div>
                            
                            <div class="detail-item">
                                <i class="fas fa-heart"></i>
                                <div>
                                    <span class="detail-label">Hobbies</span>
                                    <span class="detail-value"><%= profile.getHobbies() != null ? profile.getHobbies() : "Not specified" %></span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="profile-actions">
                            <!-- Edit Button -->
                            <a href="editProfile.jsp?id=<%= profile.getId() %>&name=<%= java.net.URLEncoder.encode(profile.getFullName()) %>&studentID=<%= profile.getStudentId() %>&program=<%= java.net.URLEncoder.encode(profile.getProgram()) %>&email=<%= profile.getEmail() %>&hobbies=<%= java.net.URLEncoder.encode(profile.getHobbies() != null ? profile.getHobbies() : "") %>&intro=<%= java.net.URLEncoder.encode(profile.getIntro() != null ? profile.getIntro() : "") %>" 
                               class="btn-warning edit-btn">
                                <i class="fas fa-edit"></i>
                                
                            </a>
                            
                            <!-- View Button -->
                            <a href="profile.jsp?name=<%= java.net.URLEncoder.encode(profile.getFullName()) %>&studentID=<%= profile.getStudentId() %>&program=<%= java.net.URLEncoder.encode(profile.getProgram()) %>&email=<%= profile.getEmail() %>&hobbies=<%= java.net.URLEncoder.encode(profile.getHobbies() != null ? profile.getHobbies() : "") %>&intro=<%= java.net.URLEncoder.encode(profile.getIntro() != null ? profile.getIntro() : "") %>" 
                               class="view-btn">
                                <i class="fas fa-eye"></i>
                                
                            </a>
                            
                            <!-- Delete Button -->
                            <form action="ProfileServlet" method="POST" class="delete-form">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="<%= profile.getId() %>">
                                <button type="submit" class="delete-btn" 
                                        onclick="return confirm('Delete <%= profile.getFullName() %>?')">
                                    <i class="fas fa-trash"></i>
                                    
                                </button>
                            </form>
                        </div>
                    </div>
                    <%
                        }
                    %>
                </div>
                
                
            <%
                    }
            %>
            
            <!-- Results Stats -->
            <div class="results-stats">
                <i class="fas fa-chart-bar"></i>
                Showing <strong><%= displayCount %></strong> of <strong><%= totalProfiles %></strong> profile(s)
                <% if (searchKeyword != null && !searchKeyword.isEmpty()) { %>
                    matching "<%= searchKeyword %>"
                <% } %>
            </div>
            <%
                } else {
            %>
            <!-- Empty State -->
            <div class="empty-state">
                <i class="fas fa-user-slash"></i>
                <h3>No Profiles Found</h3>
                <p class="empty-state-text">
                    <% if (searchKeyword != null && !searchKeyword.isEmpty()) { %>
                        No profiles found for "<%= searchKeyword %>"
                    <% } else { %>
                        No student profiles have been created yet.
                    <% } %>
                </p>
                <a href="index.html" class="btn-primary create-first-btn">
                    <i class="fas fa-plus"></i> Create First Profile
                </a>
            </div>
            <%
                }
            %>
        </div>
        
        <!-- Navigation -->
        <div class="navigation-container">
            <a href="index.html" class="btn-secondary home-btn">
                <i class="fas fa-home"></i> Back to Home
            </a>
        </div>
    </div>
    
    <script>
        function toggleView() {
            const currentUrl = new URL(window.location.href);
            const currentView = currentUrl.searchParams.get('view');
            
            if (currentView === 'table') {
                currentUrl.searchParams.delete('view');
            } else {
                currentUrl.searchParams.set('view', 'table');
            }
            
            window.location.href = currentUrl.toString();
        }
        
        function showAll() {
            const currentUrl = new URL(window.location.href);
            currentUrl.searchParams.set('view', 'table');
            window.location.href = currentUrl.toString();
        }
        
        // Confirm before deleting
        document.querySelectorAll('.delete-btn, .delete-table-link').forEach(button => {
            button.addEventListener('click', function(e) {
                const profileCard = this.closest('.profile-card') || this.closest('tr');
                let profileName = '';
                
                if (this.closest('.profile-card')) {
                    profileName = this.closest('.profile-card').querySelector('.profile-name').textContent.replace('👤 ', '');
                } else if (this.closest('tr')) {
                    profileName = this.closest('tr').querySelector('td:nth-child(2)').textContent;
                }
                
                if (!confirm('Are you sure you want to delete profile of ' + profileName + '?\nThis action cannot be undone.')) {
                    e.preventDefault();
                }
            });
        });
        
        // Search form enter key support
        const searchInput = document.querySelector('input[name="keyword"]');
        if (searchInput) {
            searchInput.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    this.form.submit();
                }
            });
        }
    </script>
</body>
</html>