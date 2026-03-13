package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.util.List;
import com.dao.RecipesDao;
import com.model.RecipesModel;

@WebServlet("/RecipeController")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2) // ૨MB સુધીની ફાઈલ હેન્ડલિંગ
public class RecipeController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    //delete
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        RecipesDao dao = new RecipesDao();
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.deleteRecipe(id);
        }

       //search
        String search = request.getParameter("search");
        List<RecipesModel> list;

        if (search != null && !search.isEmpty()) 
        {
            list = dao.searchRecipes(search); 
        } else {
            list = dao.getAllRecipes(); 
        }
        request.getSession().setAttribute("recipesList", list);
        response.sendRedirect("index.jsp");
    }
    
    
    
//file upload
   
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RecipesDao dao = new RecipesDao();
        RecipesModel rmodel = new RecipesModel();
        String action = request.getParameter("action");

        
        rmodel.setTitle(request.getParameter("title"));
        rmodel.setContent(request.getParameter("content"));
        rmodel.setTag(request.getParameter("tags"));
        rmodel.setCategory(request.getParameter("category"));
 
        
        
        String uid = request.getParameter("userid");
        rmodel.setUserid(uid != null ? Integer.parseInt(uid) : 1);
        Part part = request.getPart("image");
        String fileName = part.getSubmittedFileName();
        
        if (fileName != null && !fileName.isEmpty()) 
        {
            String path = getServletContext().getRealPath("/") + "uploads";
            File uploadDir = new File(path);
            if (!uploadDir.exists()) uploadDir.mkdir(); 
            
            part.write(path + File.separator + fileName);
            rmodel.setImage(fileName);
        } 
        else
        {
            
            rmodel.setImage(request.getParameter("old_image"));
        }

       //add recipe
        
        
        
        
        if ("AddRecipe".equals(action)) {
            dao.addRecipe(rmodel);
        } else if ("UpdateRecipe".equals(action)) {
            rmodel.setRecipesid(Integer.parseInt(request.getParameter("recipesid")));
            dao.updateRecipe(rmodel);
        }

        
        request.getSession().setAttribute("recipesList", dao.getAllRecipes());
        response.sendRedirect("index.jsp?msg=success");
    }
}