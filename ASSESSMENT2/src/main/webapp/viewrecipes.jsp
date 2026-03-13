<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.RecipesModel, com.model.UserModel, com.dao.RecipesDao, java.util.List" %>
<%
   
    UserModel userSession = (UserModel) session.getAttribute("user");
    if (userSession == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Manage My Recipes | Admin Studio</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />

    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary-grad: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --glass-bg: rgba(255, 255, 255, 0.9);
        }

        body { 
            background: #f4f7fe; 
            font-family: 'Plus Jakarta Sans', sans-serif;
            color: #2d3748;
        }

        /* Navbar */
        .navbar { background: var(--glass-bg); backdrop-filter: blur(10px); box-shadow: 0 4px 20px rgba(0,0,0,0.05); padding: 15px 0; }
        .navbar-brand { font-weight: 800; color: #4a5568 !important; }

        .container-main { margin-top: 60px; margin-bottom: 80px; }

        /* Admin Card Styling */
        .admin-card { 
            background: white; border-radius: 30px; border: none;
            box-shadow: 0 20px 50px rgba(0,0,0,0.05); padding: 40px;
        }

        .page-title { font-weight: 800; font-size: 2rem; color: #1a202c; letter-spacing: -1px; }

        /* Table Design */
        .table thead th {
            background: #f8fafc; border: none; color: #a0aec0;
            text-transform: uppercase; font-size: 11px; font-weight: 800; letter-spacing: 1.5px;
            padding: 20px;
        }
        .table tbody td { padding: 20px; vertical-align: middle; border-bottom: 1px solid #f1f5f9; }

        .recipe-thumb { width: 60px; height: 60px; border-radius: 18px; object-fit: cover; }

        /* Action Buttons */
        .btn-action { width: 42px; height: 42px; border-radius: 14px; display: inline-flex; align-items: center; justify-content: center; transition: 0.3s; text-decoration: none; }
        .btn-edit { background: #ebf4ff; color: #5a67d8; }
        .btn-edit:hover { background: #5a67d8; color: white; transform: rotate(-5deg); }
        .btn-delete { background: #fff5f5; color: #e53e3e; }
        .btn-delete:hover { background: #e53e3e; color: white; transform: rotate(5deg); }

        /* Edit Section Glassmorphism */
        .edit-card {
            background: #fff; border-radius: 35px; border: 1px solid #e2e8f0;
            padding: 45px; margin-top: 60px; box-shadow: 0 30px 60px rgba(0,0,0,0.08);
        }

        .form-label { font-weight: 700; color: #4a5568; font-size: 0.85rem; margin-bottom: 10px; display: block; }
        .form-control, .form-select {
            border-radius: 15px; padding: 14px 20px; background: #f8fafc; border: 1px solid #edf2f7; font-weight: 500;
        }
        .form-control:focus { border-color: #667eea; background: #fff; box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1); }

        .btn-update {
            background: var(--primary-grad); color: white; border: none;
            padding: 16px 40px; border-radius: 18px; font-weight: 700; transition: 0.3s;
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.2);
        }
        .btn-update:hover { transform: translateY(-3px); box-shadow: 0 15px 30px rgba(102, 126, 234, 0.3); color: white; }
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
                <li class="nav-item"><a class="nav-link px-3" href="blogadd.jsp">Create Post</a></li>
                <li class="nav-item"><a class="nav-link active px-3 text-primary fw-bold" href="viewrecipes.jsp">Manage</a></li>
                <li class="nav-item"><a class="nav-link px-3" href="profile.jsp"><i class="fa-solid fa-circle-user fs-5"></i></a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container container-main">
    <div class="admin-card">
        <div class="d-flex justify-content-between align-items-center mb-5">
            <div>
                <h2 class="page-title">My Creations</h2>
                <p class="text-muted small mb-0">Manage the recipes shared by <strong><%= userSession.getFirstname() %></strong></p>
            </div>
            <a href="blogadd.jsp" class="btn btn-primary rounded-pill px-4 fw-bold shadow-sm">+ Post New</a>
        </div>

        <div class="table-responsive">
            <table class="table border-0">
                <thead>
                    <tr>
                        <th>Preview</th>
                        <th>Recipe Info</th>
                        <th>Category</th>
                        <th>Tags</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        RecipesDao dao = new RecipesDao();
                        
                        List<RecipesModel> list = dao.getRecipesByUserId(userSession.getUserid()); 
                        
                        if (list != null && !list.isEmpty()) {
                            for (RecipesModel r : list) {
                    %>
                    <tr>
                        <td><img src="uploads/<%= r.getImage() %>" class="recipe-thumb shadow-sm"></td>
                        <td>
                            <div class="fw-bold text-dark"><%= r.getTitle() %></div>
                            <small class="text-muted">Unique ID: #<%= r.getRecipesid() %></small>
                        </td>
                        <td>
                            <span class="badge rounded-pill bg-light text-primary px-3 py-2 border" style="font-size: 11px;">
                                <%= r.getCategory() %>
                            </span>
                        </td>
                        <td><span class="text-secondary fw-bold small opacity-75">#<%= r.getTag() %></span></td>
                        <td class="text-end">
                            <a href="viewrecipes.jsp?edit_id=<%= r.getRecipesid() %>" class="btn-action btn-edit me-2">
                                <i class="fa-solid fa-pen-nib"></i>
                            </a>
                            <a href="RecipeController?action=delete&id=<%= r.getRecipesid() %>" 
                               class="btn-action btn-delete" 
                               onclick="return confirm('Delete this recipe forever?')">
                                <i class="fa-solid fa-trash-can"></i>
                            </a>
                        </td>
                    </tr>
                    <% } } else { %>
                    <tr>
                        <td colspan="5" class="text-center py-5">
                            <i class="fa-solid fa-folder-open fs-1 text-light mb-3 d-block"></i>
                            <p class="text-muted">You haven't shared any recipes yet.</p>
                            <a href="blogadd.jsp" class="btn btn-outline-primary btn-sm rounded-pill">Share your first recipe</a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

    <%
        String editId = request.getParameter("edit_id");
        if (editId != null && !editId.isEmpty()) {
            RecipesModel editRecipe = dao.getRecipeById(Integer.parseInt(editId));
       
            if (editRecipe != null && editRecipe.getUserid() == userSession.getUserid()) {
    %>
    <div class="edit-card shadow-lg" id="edit-section">
        <div class="d-flex justify-content-between align-items-start mb-5">
            <div>
                <h3 class="fw-800 text-dark mb-1">Refine Your Recipe</h3>
                <p class="text-muted small">Update your ingredients or photos below</p>
            </div>
            <a href="viewrecipes.jsp" class="btn-close shadow-none"></a>
        </div>
        
        <form action="RecipeController" method="post" enctype="multipart/form-data">
            <input type="hidden" name="action" value="UpdateRecipe">
            <input type="hidden" name="recipesid" value="<%= editRecipe.getRecipesid() %>">
            <input type="hidden" name="old_image" value="<%= editRecipe.getImage() %>">

            <div class="row g-4">
                <div class="col-lg-8">
                    <div class="mb-4">
                        <label class="form-label">Dish Name</label>
                        <input type="text" name="title" class="form-control" value="<%= editRecipe.getTitle() %>" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label">Step-by-Step Method</label>
                        <textarea name="content" class="form-control" rows="10" required><%= editRecipe.getContent() %></textarea>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <div class="mb-4">
                        <label class="form-label">Cuisine Type</label>
                        <select name="category" class="form-select" required>
                            <option value="Veg" <%= "Veg".equals(editRecipe.getCategory()) ? "selected" : "" %>>Vegetarian</option>
                            <option value="Non-Veg" <%= "Non-Veg".equals(editRecipe.getCategory()) ? "selected" : "" %>>Non-Vegetarian</option>
                            <option value="Dessert" <%= "Dessert".equals(editRecipe.getCategory()) ? "selected" : "" %>>Dessert / Sweet</option>
                        </select>
                    </div>
                    <div class="mb-4">
                        <label class="form-label">Search Tags</label>
                        <input type="text" name="tags" class="form-control" value="<%= editRecipe.getTag() %>" required placeholder="e.g. Spicy, Healthy">
                    </div>
                    <div class="mb-4">
                        <label class="form-label">Photography</label>
                        <div class="text-center p-4 bg-light rounded-4 border border-dashed">
                            <img src="uploads/<%= editRecipe.getImage() %>" class="img-fluid rounded-3 mb-3 shadow-sm" style="max-height: 160px;">
                            <input type="file" name="image" class="form-control form-control-sm border-0 bg-white">
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="mt-5 pt-4 border-top text-end">
                <a href="viewrecipes.jsp" class="btn btn-link text-decoration-none text-muted fw-bold me-3">Discard Changes</a>
                <button type="submit" class="btn btn-update">
                    <i class="fa-solid fa-check-double me-2"></i> Update Post
                </button>
            </div>
        </form>
    </div>
    <script>document.getElementById('edit-section').scrollIntoView({ behavior: 'smooth' });</script>
    <% 
            } else if (editRecipe != null) {
               
                out.println("<div class='alert alert-danger mt-5 rounded-4 fw-bold'>Access Denied: You do not own this recipe.</div>");
            }
        } 
    %>
</div>

<footer class="text-center py-5 mt-5 border-top bg-white">
    <p class="text-muted small">© 2026 <strong>SimpleBlog Creator Studio</strong></p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>