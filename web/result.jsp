<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Summary</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&family=Playfair+Display:wght@500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="app-container">
        <header class="app-header">
            <h1><i class="fas fa-user-circle"></i> Profile Details</h1>
        </header>
        
            
        <div class="success-message">
            <i class="fas fa-check-circle"></i>
            <h2>Thank You!</h2>
            <p>Your profile has been submitted successfully.</p>
        </div>
        
        <div class="card profile-card">
            <div class="progress-bar">
                <div class="progress-step">1</div>
                <div class="progress-step active">2</div>
            </div>
            <h2>Profile Details</h2>
            
            <div class="profile-section">
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-user"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Name</span>
                        <span class="field-value">${name}</span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-id-card"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Student ID</span>
                        <span class="field-value">${studentID}</span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Program</span>
                        <span class="field-value">${program}</span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Email</span>
                        <span class="field-value">${email}</span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-heart"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Hobbies</span>
                        <span class="field-value">${hobbies}</span>
                    </div>
                </div>
                
                <div class="profile-field">
                    <div class="field-icon">
                        <i class="fas fa-comment"></i>
                    </div>
                    <div class="field-content">
                        <span class="field-label">Introduction</span>
                        <span class="field-value">${intro}</span>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="action-buttons">
            <a href="index.html" class="btn-secondary">
                <i class="fas fa-arrow-left"></i> Create New Form
            </a>
        </div>
        
        
    </div>
</body>
</html>