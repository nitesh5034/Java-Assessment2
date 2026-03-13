<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.UserModel, com.model.RecipesModel, java.util.List" %>
<%
    // 1. Retrieve Login User from Session
    UserModel u = (UserModel) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 2. Fetch Live Post Count from Database
    com.dao.RecipesDao rdao = new com.dao.RecipesDao();
    int count = rdao.getPostCountByUserId(u.getUserid()); 
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title><%= u.getFirstname() %>'s Profile | SimpleBlog</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --glass-bg: rgba(255, 255, 255, 0.9);
            --primary-grad: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        body { 
            background: #f4f7fe; 
            font-family: 'Plus Jakarta Sans', sans-serif;
            color: #2d3748;
        }

        /* Luxury Navbar */
        .navbar { 
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
            padding: 15px 0;
        }
        .navbar-brand { font-weight: 800; color: #4a5568 !important; letter-spacing: -1px; }
        .nav-link { font-weight: 600; color: #4a5568 !important; transition: 0.3s; }
        .nav-link:hover { color: #667eea !important; }

        /* Profile Card Design */
        .profile-container { margin-top: 80px; margin-bottom: 80px; }
        
        .profile-card { 
            background: white; 
            border-radius: 30px; 
            overflow: hidden;
            box-shadow: 0 20px 50px rgba(0,0,0,0.05);
            border: none;
            transition: transform 0.3s ease;
        }

        .profile-cover {
            background: var(--primary-grad);
            height: 160px;
            width: 100%;
        }

        .avatar-wrapper {
            margin-top: -80px;
            position: relative;
        }

        .profile-avatar { 
            width: 150px; height: 150px; 
            border-radius: 40px; 
            object-fit: cover; 
            border: 7px solid white; 
            background: #f8f9fa;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        .user-title { font-weight: 800; font-size: 2rem; color: #1a202c; margin-bottom: 5px; }
        .user-subtitle { font-weight: 500; color: #718096; font-size: 1rem; }

        /* Stats Section */
        .stats-card {
            background: #f8faff;
            border-radius: 20px;
            padding: 25px;
            margin: 30px 0;
            border: 1px solid #edf2f7;
        }
        .stats-value { font-size: 2.5rem; font-weight: 800; color: #4c51bf; line-height: 1; }
        .stats-label { font-size: 0.85rem; font-weight: 700; color: #a0aec0; text-transform: uppercase; letter-spacing: 2px; margin-top: 8px; }

        /* Info List */
        .info-grid { text-align: left; padding: 0 20px; }
        .info-item { 
            display: flex; align-items: center; 
            padding: 15px; background: #fff; 
            border-radius: 15px; margin-bottom: 12px;
            border: 1px solid #f1f5f9;
            transition: 0.2s;
        }
        .info-item:hover { border-color: #e2e8f0; background: #fdfdfd; }
        .icon-box {
            width: 45px; height: 45px; 
            border-radius: 12px; 
            background: #ebf4ff; 
            color: #5a67d8; 
            display: flex; align-items: center; justify-content: center;
            margin-right: 15px; font-size: 1.2rem;
        }

        .label-text { font-size: 0.8rem; color: #a0aec0; display: block; font-weight: 600; }
        .value-text { font-size: 1rem; color: #2d3748; font-weight: 700; }

        /* Action Buttons */
        .btn-dashboard {
            background: var(--primary-grad);
            color: white; border: none;
            padding: 14px 35px; border-radius: 15px;
            font-weight: 700; box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
            transition: 0.3s;
        }
        .btn-dashboard:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(102, 126, 234, 0.4);
            color: white;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fa-solid fa-utensils me-2" style="color: #667eea;"></i>SIMPLE<span style="color: #667eea;">BLOG</span>
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="fa-solid fa-bars-staggered"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link px-3" href="RecipeController">Feed</a></li>
                <li class="nav-item"><a class="nav-link px-3" href="blogadd.jsp">Create</a></li>
                <li class="nav-item"><a class="nav-link active px-3" href="profile.jsp">My Profile</a></li>
                <li class="nav-item"><a class="nav-link text-danger px-3" href="login.jsp"><i class="fa-solid fa-power-off"></i></a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container profile-container">
    <div class="row justify-content-center">
        <div class="col-xl-5 col-lg-7 col-md-9">
            <div class="card profile-card border-0">
                <div class="profile-cover"></div>
                
                <div class="avatar-wrapper text-center">
                    <img src="images/user-default.png" class="profile-avatar" alt="Avatar">
                </div>
                
                <div class="card-body p-4 pt-2 text-center">
                    <h1 class="user-title"><%= u.getFirstname() %> <%= u.getLastname() %></h1>
                    <p class="user-subtitle"><%= u.getEmail() %></p>
                    
                    <div class="stats-card">
                        <div class="stats-value"><%= count %></div>
                        <div class="stats-label">
                            <%= (count == 1) ? "Recipe Published" : "Recipes Published" %>
                        </div>
                    </div>
                    
                    <div class="info-grid mt-4">
                        <div class="info-item">
                            <div class="icon-box"><i class="fa-solid fa-phone"></i></div>
                            <div>
                                <span class="label-text">Contact Number</span>
                                <span class="value-text">+91 <%= u.getContact() %></span>
                            </div>
                        </div>
                        
                        <div class="info-item">
                            <div class="icon-box"><i class="fa-solid fa-location-dot"></i></div>
                            <div>
                                <span class="label-text">Living In</span>
                                <span class="value-text"><%= u.getAddress() %></span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="mt-5 mb-3">
                        <a href="index.jsp" class="btn btn-dashboard">
                            Go to Dashboard <i class="fa-solid fa-arrow-right ms-2"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<footer class="text-center py-5">
    <p class="text-muted small">© 2026 <strong>SimpleBlog</strong>. Crafted with Passion.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>