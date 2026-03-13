<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.UserModel" %>
<%
    // Security Check: Only logged-in users can upload
    UserModel u = (UserModel) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Create New Recipe | SimpleBlog Admin</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />

    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary-grad: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --glass-bg: rgba(255, 255, 255, 0.95);
        }

        body { 
            background: #f4f7fe; 
            font-family: 'Plus Jakarta Sans', sans-serif;
            color: #2d3748;
        }

        /* Navbar */
        .navbar { 
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
            padding: 15px 0;
        }
        .navbar-brand { font-weight: 800; color: #4a5568 !important; }

        /* Form Card Styling */
        .upload-container { margin-top: 60px; margin-bottom: 60px; }
        
        .upload-card { 
            background: white; 
            border-radius: 25px; 
            border: none;
            box-shadow: 0 20px 50px rgba(0,0,0,0.05);
            padding: 40px;
        }

        .section-title {
            font-weight: 800;
            font-size: 1.75rem;
            color: #1a202c;
            margin-bottom: 30px;
            position: relative;
        }
        .section-title::after {
            content: '';
            display: block;
            width: 50px;
            height: 4px;
            background: #667eea;
            border-radius: 10px;
            margin-top: 10px;
        }

        .form-label {
            font-weight: 700;
            color: #4a5568;
            font-size: 0.9rem;
            margin-bottom: 8px;
        }

        .form-control, .form-select {
            border-radius: 12px;
            padding: 12px 18px;
            border: 1px solid #e2e8f0;
            background: #f8fafc;
            transition: 0.3s;
        }

        .form-control:focus {
            background: #fff;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        /* Custom File Upload */
        input[type="file"]::file-selector-button {
            background: #edf2ff;
            color: #5a67d8;
            border: none;
            padding: 8px 16px;
            border-radius: 8px;
            font-weight: 600;
            margin-right: 15px;
            cursor: pointer;
        }

        /* Gradient Button */
        .btn-upload {
            background: var(--primary-grad);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 15px;
            font-weight: 700;
            width: 100%;
            transition: 0.3s;
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.2);
            margin-top: 20px;
        }
        .btn-upload:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 30px rgba(102, 126, 234, 0.3);
            color: white;
        }

        /* Sidebar info */
        .info-box {
            background: #fff;
            border-radius: 20px;
            padding: 25px;
            border-left: 6px solid #667eea;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fa-solid fa-utensils me-2" style="color: #667eea;"></i>SIMPLE<span style="color: #667eea;">BLOG</span>
        </a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link px-3" href="RecipeController">Feed</a></li>
                <li class="nav-item"><a class="nav-link px-3" href="viewrecipes.jsp">Manage</a></li>
                <li class="nav-item"><a class="nav-link active px-3" href="blogadd.jsp">Create Post</a></li>
                <li class="nav-item"><a class="nav-link px-3" href="profile.jsp"><i class="fa-solid fa-user-circle"></i></a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container upload-container">
    <div class="row g-5">
        
        <div class="col-lg-8">
            <div class="upload-card">
                <h2 class="section-title">Share Your Masterpiece</h2>
                
                <form action="RecipeController" method="post" enctype="multipart/form-data">
                    
                    <input type="hidden" name="userid" value="<%= u.getUserid() %>">

                    <div class="row">
                        <div class="col-md-12 mb-4">
                            <label class="form-label">Recipe Title</label>
                            <input type="text" name="title" class="form-control" placeholder="e.g. Classic Italian Pepperoni Pizza" required />
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="form-label">Cuisine Category</label>
                            <select name="category" class="form-select">
                                <option value="Veg">Vegetarian</option>
                                <option value="Non-Veg">Non-Vegetarian</option>
                                <option value="Dessert">Sweet & Desserts</option>
                            </select>
                        </div>

                        <div class="col-md-6 mb-4">
                            <label class="form-label">Search Tags</label>
                            <input type="text" name="tags" class="form-control" placeholder="e.g. Spicy, Healthy, 15min" required />
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">Instructions & Details</label>
                        <textarea name="content" class="form-control" rows="8" placeholder="List your ingredients and step-by-step cooking process..." required></textarea>
                    </div>

                    <div class="mb-5">
                        <label class="form-label">Cover Photograph</label>
                        <div class="p-3 border-dashed rounded-3" style="border: 2px dashed #cbd5e0; background: #fdfdfd;">
                            <input type="file" name="image" class="form-control-file" required />
                            <small class="text-muted d-block mt-2">Recommended size: 1200x800px (JPG/PNG)</small>
                        </div>
                    </div>

                    <button type="submit" name="action" value="AddRecipe" class="btn btn-upload">
                        <i class="fa-solid fa-cloud-arrow-up me-2"></i> Publish My Recipe
                    </button>

                </form>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="info-box shadow-sm mb-4">
                <h5 class="fw-bold mb-3"><i class="fa-solid fa-lightbulb text-warning me-2"></i>Quick Tips</h5>
                <ul class="list-unstyled small text-muted">
                    <li class="mb-3"><i class="fa-solid fa-check text-success me-2"></i> Use high-resolution photos for more views.</li>
                    <li class="mb-3"><i class="fa-solid fa-check text-success me-2"></i> Break down your instructions into steps.</li>
                    <li class="mb-3"><i class="fa-solid fa-check text-success me-2"></i> Use relevant tags for better search results.</li>
                </ul>
            </div>
            
            <div class="text-center p-4 rounded-4" style="background: #ebf4ff; border: 1px solid #bee3f8;">
                <p class="text-primary fw-bold mb-0">Logged in as</p>
                <h6 class="fw-bold text-dark"><%= u.getFirstname() %> <%= u.getLastname() %></h6>
            </div>
        </div>

    </div>
</div>

<footer class="text-center py-5">
    <p class="text-muted small">© 2026 <strong>SimpleBlog Admin</strong>. Empowering Chefs.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>