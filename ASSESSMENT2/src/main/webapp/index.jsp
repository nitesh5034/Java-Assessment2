<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.RecipesModel, com.dao.RecipesDao, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>SimpleBlog | Discover Delicious Recipes</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;600;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --primary-grad: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --accent-color: #ffbe33;
            --dark-card: #1a202c;
        }

        body { 
            background-color: #f4f7fe; 
            font-family: 'Plus Jakarta Sans', sans-serif;
            color: #2d3748;
        }

        /* Modern Navbar */
        .navbar { 
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            padding: 15px 0;
        }
        .navbar-brand { font-weight: 800; color: #4a5568 !important; letter-spacing: -1px; }
        .nav-link { font-weight: 600; color: #4a5568 !important; transition: 0.3s; }
        .nav-link:hover { color: #667eea !important; }

        /* Recipe Card Styling */
        .recipe-card { 
            background: white; 
            border-radius: 25px; 
            overflow: hidden; 
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275); 
            border: none; 
            height: 100%;
            box-shadow: 0 10px 30px rgba(0,0,0,0.03);
        }
        .recipe-card:hover { 
            transform: translateY(-10px); 
            box-shadow: 0 20px 40px rgba(0,0,0,0.1); 
        }
        .img-container { position: relative; overflow: hidden; }
        .recipe-img { width: 100%; height: 230px; object-fit: cover; transition: 0.5s; }
        .recipe-card:hover .recipe-img { transform: scale(1.1); }
        
        .category-badge {
            position: absolute; top: 15px; left: 15px;
            background: rgba(255, 255, 255, 0.9);
            padding: 5px 15px; border-radius: 12px;
            font-size: 12px; font-weight: 800; color: #667eea;
            backdrop-filter: blur(5px);
        }

        /* Sidebar Styling */
        .sidebar-card { 
            background: white; border-radius: 25px; padding: 25px; 
            margin-bottom: 25px; border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.03);
        }
        .section-title { 
            font-weight: 800; font-size: 1.1rem; 
            color: #1a202c; position: relative; padding-left: 15px;
        }
        .section-title::before {
            content: ''; position: absolute; left: 0; top: 0; 
            width: 4px; height: 100%; background: #667eea; border-radius: 10px;
        }

        /* Tags */
        .badge-tag { 
            background: #f1f5f9; color: #64748b; padding: 10px 18px; 
            border-radius: 15px; text-decoration: none; font-size: 13px; 
            font-weight: 700; transition: 0.3s;
        }
        .badge-tag:hover { background: var(--primary-grad); color: #fff; transform: scale(1.05); }

        /* Buttons */
        .btn-read {
            background: var(--primary-grad);
            color: white; border: none; padding: 10px 20px;
            border-radius: 12px; font-weight: 700; font-size: 13px;
            box-shadow: 0 8px 15px rgba(102, 126, 234, 0.2);
        }
        .btn-read:hover { color: white; opacity: 0.9; }

        .recent-thumb { width: 60px; height: 60px; border-radius: 15px; object-fit: cover; }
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
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item"><a class="nav-link px-3" href="RecipeController">Feed</a></li>
                <li class="nav-item"><a class="nav-link px-3" href="blogadd.jsp">Create Post</a></li>
                <li class="nav-item"><a class="nav-link px-3" href="viewrecipes.jsp">Manage</a></li>
                <li class="nav-item ms-3"><a class="nav-link" href="profile.jsp"><i class="fa-regular fa-circle-user fs-4"></i></a></li>
                <li class="nav-item"><a class="nav-link text-danger" href="login.jsp"><i class="fa-solid fa-arrow-right-from-bracket"></i></a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container my-5">
    <div class="row g-5"> 
        
        <div class="col-lg-8">
            <h2 class="fw-800 mb-4" style="font-weight: 800; letter-spacing: -1px;">Cooking Feed</h2>
            <div class="row g-4">
                <%
                    List<RecipesModel> list = (List<RecipesModel>) session.getAttribute("recipesList");
                    if (list == null) {
                        response.sendRedirect("RecipeController");
                        return;
                    }
                    if (!list.isEmpty()) {
                        for (RecipesModel r : list) {
                %>
                <div class="col-md-6">
                    <div class="card recipe-card">
                        <div class="img-container">
                            <span class="category-badge"><%= r.getCategory() %></span>
                            <img src="uploads/<%= r.getImage() %>" class="recipe-img" alt="<%= r.getTitle() %>">
                        </div>
                        <div class="card-body p-4">
                            <h5 class="fw-bold mb-3" style="color: #1a202c;"><%= r.getTitle() %></h5>
                            <p class="small text-muted mb-3" id="short-desc-<%= r.getRecipesid() %>">
                                <%= r.getContent().length() > 90 ? r.getContent().substring(0, 90) + "..." : r.getContent() %>
                            </p>
                            <div id="full-desc-<%= r.getRecipesid() %>" style="display: none; transition: 0.5s;">
                                <p class="small text-muted"><%= r.getContent() %></p>
                            </div>
                            <div class="d-flex justify-content-between align-items-center mt-4">
                                <span class="fw-bold text-primary small">#<%= r.getTag() %></span>
                                <button onclick="toggleDetails(<%= r.getRecipesid() %>, this)" class="btn btn-read">Read More</button>
                            </div>
                        </div>
                    </div>
                </div>
                <% } } else { %>
                    <div class="col-12 text-center py-5">
                        <img src="https://cdn-icons-png.flaticon.com/512/6134/6134065.png" width="100" class="mb-3 opacity-50">
                        <h5 class="text-muted">No recipes found in your kitchen.</h5>
                    </div>
                <% } %>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="sidebar-card">
                <h6 class="section-title mb-4">Search Masterpiece</h6>
                <form action="RecipeController" method="get">
                    <div class="input-group">
                        <input type="text" name="search" class="form-control border-0 bg-light p-3" placeholder="Find recipe..." style="border-radius: 15px 0 0 15px;">
                        <button type="submit" class="btn btn-primary px-4" style="border-radius: 0 15px 15px 0; background: #667eea; border: none;">
                            <i class="fa-solid fa-magnifying-glass"></i>
                        </button>
                    </div>
                </form>
            </div>

            <div class="sidebar-card">
                <h6 class="section-title mb-4">Trending Now</h6>
                <% if (list != null) {
                    int limit = Math.min(list.size(), 4);
                    for(int i=0; i < limit; i++) { %>
                    <div class="d-flex align-items-center mb-4">
                        <img src="uploads/<%= list.get(i).getImage() %>" class="recent-thumb me-3 shadow-sm">
                        <div>
                            <a href="RecipeController?search=<%= list.get(i).getTitle() %>" class="text-decoration-none text-dark fw-bold small d-block mb-1">
                                <%= list.get(i).getTitle() %>
                            </a>
                            <span class="text-muted" style="font-size: 11px;">#<%= list.get(i).getTag() %></span>
                        </div>
                    </div>
                <% } } %>
            </div>

            <div class="sidebar-card">
                <h6 class="section-title mb-4">Cuisine Tags</h6>
                <div class="d-flex flex-wrap gap-2">
                    <a href="RecipeController?search=Veg" class="badge-tag">Veg</a>
                    <a href="RecipeController?search=Non-Veg" class="badge-tag">Non-Veg</a>
                    <a href="RecipeController?search=Dessert" class="badge-tag">Dessert</a>
                    <a href="RecipeController?search=Healthy" class="badge-tag">Healthy</a>
                </div>
            </div>
        </div>
    </div> 
</div>

<footer class="bg-white py-5 mt-5 border-top text-center">
    <div class="container">
        <p class="text-muted small mb-0 fw-bold">© 2026 SIMPLEBLOG • CRAFTED FOR FOODIES</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
function toggleDetails(id, btn) {
    var full = document.getElementById("full-desc-" + id);
    var short = document.getElementById("short-desc-" + id);
    if (full.style.display === "none") {
        full.style.display = "block"; short.style.display = "none";
        btn.innerText = "Close View";
        btn.style.background = "#2d3748";
    } else {
        full.style.display = "none"; short.style.display = "block";
        btn.innerText = "Read More";
        btn.style.background = "linear-gradient(135deg, #667eea 0%, #764ba2 100%)";
    }
}
</script>
</body>
</html>