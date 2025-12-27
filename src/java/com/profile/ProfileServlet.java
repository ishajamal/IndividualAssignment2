package com.profile;

import java.io.IOException;
import java.net.URLEncoder;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.RequestDispatcher;

public class ProfileServlet extends HttpServlet {
    private ProfileDAO profileDAO;
    
    @Override
    public void init() throws ServletException {
        profileDAO = new ProfileDAO();
        System.out.println("✅ ProfileServlet initialized with JavaDB connection");
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            // Default: insert new profile
            insertProfile(request, response);
        } else if ("search".equals(action)) {
            searchProfiles(request, response);
        } else if ("delete".equals(action)) {
            deleteProfile(request, response);
        } else if ("update".equals(action)) {
            updateProfile(request, response); 
        } else {
            insertProfile(request, response);
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null || "viewAll".equals(action)) {
            viewAllProfiles(request, response);
        } else if ("search".equals(action)) {
            searchProfiles(request, response);
        } else {
            viewAllProfiles(request, response);
        }
    }
    
    private void insertProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String studentID = request.getParameter("studentID");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String intro = request.getParameter("intro");

        // Create ProfileBean object
        ProfileBean profile = new ProfileBean(studentID, name, email, program, hobbies, intro);
        
        // Insert into JavaDB
        boolean success = profileDAO.insertProfile(profile);
        
        if (success) {
            // Set attributes for display
            request.setAttribute("name", name);
            request.setAttribute("studentID", studentID);
            request.setAttribute("program", program);
            request.setAttribute("email", email);
            request.setAttribute("hobbies", hobbies);
            request.setAttribute("intro", intro);
            request.setAttribute("message", "Profile saved successfully to JavaDB!");

            // Forward to profile.jsp
            RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
            rd.forward(request, response);
        } else {
            // Error handling - show error on index.html
            request.setAttribute("error", "Failed to save profile. Student ID or Email might already exist.");
            RequestDispatcher rd = request.getRequestDispatcher("index.html");
            rd.forward(request, response);
        }
    }
    
    // ADDED: Update Profile Method
    private void updateProfile(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException {
    
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        String fullName = request.getParameter("fullName");
        String studentId = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String intro = request.getParameter("intro");
        
        ProfileBean profile = new ProfileBean();
        profile.setId(id);
        profile.setFullName(fullName);
        profile.setStudentId(studentId);
        profile.setProgram(program);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntro(intro);
        
        boolean success = profileDAO.updateProfile(profile);
        
        if (success) {
            response.sendRedirect("ProfileServlet?action=viewAll&message=updated");
        } else {
            
            response.sendRedirect("editProfile.jsp?error=update_failed&id=" + id + 
                "&name=" + URLEncoder.encode(fullName, "UTF-8") + 
                "&studentID=" + studentId + 
                "&program=" + URLEncoder.encode(program, "UTF-8") + 
                "&email=" + email + 
                "&hobbies=" + URLEncoder.encode(hobbies != null ? hobbies : "", "UTF-8") + 
                "&intro=" + URLEncoder.encode(intro != null ? intro : "", "UTF-8"));
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("ProfileServlet?action=viewAll&error=update_failed");
    }
}
    
    private void viewAllProfiles(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get all profiles from JavaDB
        java.util.List<ProfileBean> profiles = profileDAO.getAllProfiles();
        
        // Set profiles in request
        request.setAttribute("profiles", profiles);
        
        // Forward to viewProfiles.jsp
        RequestDispatcher rd = request.getRequestDispatcher("viewProfiles.jsp");
        rd.forward(request, response);
    }
    
    private void searchProfiles(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String keyword = request.getParameter("keyword");
        
        if (keyword == null || keyword.trim().isEmpty()) {
            // If no keyword, show all profiles
            viewAllProfiles(request, response);
            return;
        }
        
        // Search profiles in JavaDB
        java.util.List<ProfileBean> profiles = profileDAO.searchProfiles(keyword);
        
        // Set results in request
        request.setAttribute("profiles", profiles);
        request.setAttribute("searchKeyword", keyword);
        
        // Forward to viewProfiles.jsp
        RequestDispatcher rd = request.getRequestDispatcher("viewProfiles.jsp");
        rd.forward(request, response);
    }
    
    private void deleteProfile(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        
        try {
            int id = Integer.parseInt(idParam);
            boolean success = profileDAO.deleteProfile(id);
            
            if (success) {
                // Redirect to view all profiles with success message
                response.sendRedirect("ProfileServlet?action=viewAll&message=deleted");
            } else {
                response.sendRedirect("ProfileServlet?action=viewAll&error=delete_failed");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("ProfileServlet?action=viewAll&error=invalid_id");
        }
    }
}