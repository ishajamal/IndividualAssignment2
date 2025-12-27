package com.profile;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProfileDAO {
    
    // Insert profile into JavaDB
    public boolean insertProfile(ProfileBean profile) {
        String sql = "INSERT INTO APP.PROFILE (student_id, full_name, email, program, hobbies, intro) VALUES (?, ?, ?, ?, ?, ?)";
        Connection conn = null;
        
        try {
            conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            pstmt.setString(1, profile.getStudentId());
            pstmt.setString(2, profile.getFullName());
            pstmt.setString(3, profile.getEmail());
            pstmt.setString(4, profile.getProgram());
            pstmt.setString(5, profile.getHobbies());
            pstmt.setString(6, profile.getIntro());
            
            int rows = pstmt.executeUpdate();
            System.out.println("✅ Profile inserted: " + profile.getFullName());
            
            pstmt.close();
            return rows > 0;
            
        } catch (SQLException e) {
            System.out.println("❌ Error inserting profile: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(conn);
        }
    }
    
    // Get all profiles from JavaDB
    public List<ProfileBean> getAllProfiles() {
        List<ProfileBean> profiles = new ArrayList<>();
        String sql = "SELECT * FROM APP.PROFILE ORDER BY created_at DESC";
        Connection conn = null;
        
        try {
            conn = DBConnection.getConnection();
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                ProfileBean profile = new ProfileBean();
                profile.setId(rs.getInt("id"));
                profile.setStudentId(rs.getString("student_id"));
                profile.setFullName(rs.getString("full_name"));
                profile.setEmail(rs.getString("email"));
                profile.setProgram(rs.getString("program"));
                profile.setHobbies(rs.getString("hobbies"));
                profile.setIntro(rs.getString("intro"));
                profile.setCreatedAt(rs.getString("created_at"));
                
                profiles.add(profile);
            }
            
            rs.close();
            stmt.close();
            System.out.println("✅ Retrieved " + profiles.size() + " profiles");
            
        } catch (SQLException e) {
            System.out.println("❌ Error getting profiles: " + e.getMessage());
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        
        return profiles;
    }
    
    // Search profiles in JavaDB
    public List<ProfileBean> searchProfiles(String keyword) {
        List<ProfileBean> profiles = new ArrayList<>();
        String sql = "SELECT * FROM APP.PROFILE WHERE LOWER(full_name) LIKE LOWER(?) OR student_id LIKE ? OR LOWER(program) LIKE LOWER(?) OR LOWER(hobbies) LIKE LOWER(?) ORDER BY full_name";
        Connection conn = null;
        
        try {
            conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            String searchTerm = "%" + keyword + "%";
            pstmt.setString(1, searchTerm);
            pstmt.setString(2, searchTerm);
            pstmt.setString(3, searchTerm);
            pstmt.setString(4, searchTerm);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                ProfileBean profile = new ProfileBean();
                profile.setId(rs.getInt("id"));
                profile.setStudentId(rs.getString("student_id"));
                profile.setFullName(rs.getString("full_name"));
                profile.setEmail(rs.getString("email"));
                profile.setProgram(rs.getString("program"));
                profile.setHobbies(rs.getString("hobbies"));
                profile.setIntro(rs.getString("intro"));
                profile.setCreatedAt(rs.getString("created_at"));
                
                profiles.add(profile);
            }
            
            rs.close();
            pstmt.close();
            System.out.println("✅ Search found " + profiles.size() + " profiles for: " + keyword);
            
        } catch (SQLException e) {
            System.out.println("❌ Error searching profiles: " + e.getMessage());
            e.printStackTrace();
        } finally {
            DBConnection.closeConnection(conn);
        }
        
        return profiles;
    }
    
    // Delete profile from JavaDB
    public boolean deleteProfile(int id) {
        String sql = "DELETE FROM APP.PROFILE WHERE id = ?";
        Connection conn = null;
        
        try {
            conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            
            int rows = pstmt.executeUpdate();
            pstmt.close();
            
            if (rows > 0) {
                System.out.println("✅ Deleted profile ID: " + id);
                return true;
            } else {
                System.out.println("❌ No profile found with ID: " + id);
                return false;
            }
            
        } catch (SQLException e) {
            System.out.println("❌ Error deleting profile: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(conn);
        }
    }
    
    // Update profile in JavaDB
    public boolean updateProfile(ProfileBean profile) {
        String sql = "UPDATE APP.PROFILE SET full_name = ?, email = ?, program = ?, hobbies = ?, intro = ? WHERE id = ?";
        Connection conn = null;

        try {
            conn = DBConnection.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1, profile.getFullName());
            pstmt.setString(2, profile.getEmail());
            pstmt.setString(3, profile.getProgram());
            pstmt.setString(4, profile.getHobbies());
            pstmt.setString(5, profile.getIntro());
            pstmt.setInt(6, profile.getId());

            int rows = pstmt.executeUpdate();
            pstmt.close();

            if (rows > 0) {
                System.out.println("Profile updated: " + profile.getFullName());
                return true;
            } else {
                System.out.println("No profile found with ID: " + profile.getId());
                return false;
            }

        } catch (SQLException e) {
            System.out.println("Error updating profile: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            DBConnection.closeConnection(conn);
        }
    }
}