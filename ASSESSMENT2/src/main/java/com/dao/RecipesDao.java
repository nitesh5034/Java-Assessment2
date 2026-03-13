package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import com.model.RecipesModel;
import com.util.DBUtil;

public class RecipesDao {
    Connection cn = null;

    // 1. Add New Recipe
    public int addRecipe(RecipesModel r) {
        int x = 0;
        cn = new DBUtil().getConnection();
        String qry = "insert into recipes(title, content, tags, category, image, userid) values(?,?,?,?,?,?)";
        
        try {
            PreparedStatement st = cn.prepareStatement(qry);
            st.setString(1, r.getTitle());   
            st.setString(2, r.getContent());
            st.setString(3, r.getTag());     
            st.setString(4, r.getCategory());
            st.setString(5, r.getImage());   
            st.setInt(6, r.getUserid()); 
            
            x = st.executeUpdate();
            cn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return x;
    }
   
    // 2. Fetch All Recipes 
    public List<RecipesModel> getAllRecipes() {
        List<RecipesModel> list = new ArrayList<>();
        cn = new DBUtil().getConnection();
        String qry = "select * from recipes order by recipesid desc";
        try {
            Statement st = cn.createStatement();
            ResultSet rs = st.executeQuery(qry);
            while (rs.next()) {
                RecipesModel r = new RecipesModel();
                r.setRecipesid(rs.getInt("recipesid"));
                r.setUserid(rs.getInt("userid"));
                r.setTitle(rs.getString("title"));
                r.setContent(rs.getString("content"));
                r.setTag(rs.getString("tags"));
                r.setCategory(rs.getString("category"));
                r.setImage(rs.getString("image"));
                list.add(r);
            }
            cn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // 3. Search Recipes 
    public List<RecipesModel> searchRecipes(String query) {
        List<RecipesModel> list = new ArrayList<>();
        cn = new DBUtil().getConnection();
        String qry = "SELECT * FROM recipes WHERE title REGEXP ? OR category REGEXP ? OR tags REGEXP ?";
        
        try {
            PreparedStatement st = cn.prepareStatement(qry);
            String regexQuery = "[[:<:]]" + query + "[[:>:]]"; 
            
            st.setString(1, regexQuery);
            st.setString(2, regexQuery);
            st.setString(3, regexQuery);
            
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                RecipesModel r = new RecipesModel();
                r.setRecipesid(rs.getInt("recipesid"));
                r.setUserid(rs.getInt("userid")); 
                r.setTitle(rs.getString("title"));
                r.setCategory(rs.getString("category"));
                r.setTag(rs.getString("tags"));
                r.setImage(rs.getString("image"));
                r.setContent(rs.getString("content"));
                list.add(r);
            }
            cn.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
    // 4. Fetch Recipes for  User 
    public List<RecipesModel> getRecipesByUserId(int userId) {
        List<RecipesModel> list = new ArrayList<>();
        try {
            cn = new DBUtil().getConnection();
            String qry = "select * from recipes where userid=?";
            PreparedStatement st = cn.prepareStatement(qry);
            st.setInt(1, userId);
            ResultSet rs = st.executeQuery();
            
            while (rs.next()) {
                RecipesModel r = new RecipesModel();
                r.setRecipesid(rs.getInt("recipesid"));
                r.setUserid(rs.getInt("userid")); // Mapped userid
                r.setTitle(rs.getString("title"));
                r.setCategory(rs.getString("category"));
                r.setTag(rs.getString("tags"));
                r.setImage(rs.getString("image"));
                r.setContent(rs.getString("content"));
                list.add(r);
            }
            cn.close();
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 5. Fetch Single Recipe by ID 
    public RecipesModel getRecipeById(int id) {
        RecipesModel r = null;
        try {
            cn = new DBUtil().getConnection();
            String qry = "select * from recipes where recipesid=?";
            PreparedStatement st = cn.prepareStatement(qry);
            st.setInt(1, id);
            ResultSet rs = st.executeQuery();
            
            if (rs.next()) {
                r = new RecipesModel();
                r.setRecipesid(rs.getInt("recipesid"));
                r.setUserid(rs.getInt("userid"));
                r.setTitle(rs.getString("title"));
                r.setContent(rs.getString("content"));
                r.setTag(rs.getString("tags"));
                r.setCategory(rs.getString("category"));
                r.setImage(rs.getString("image"));
            }
            cn.close();
        } catch (Exception e) { e.printStackTrace(); }
        return r;
    }
     
    // 6. Update Existing Recipe
    public int updateRecipe(RecipesModel r) {
        int x = 0;
        cn = new DBUtil().getConnection();
        String qry = "update recipes set title=?, content=?, tags=?, category=?, image=? where recipesid=?";
        try {
            PreparedStatement st = cn.prepareStatement(qry);
            st.setString(1, r.getTitle());      
            st.setString(2, r.getContent());    
            st.setString(3, r.getTag());        
            st.setString(4, r.getCategory());  
            st.setString(5, r.getImage());      
            st.setInt(6, r.getRecipesid());    
            
            x = st.executeUpdate();
            cn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return x;
    }
    
    // 7. Delete Recipe
    public int deleteRecipe(int id) {
        int x = 0;
        cn = new DBUtil().getConnection();
        String qry = "delete from recipes where recipesid=?";
        try {
            PreparedStatement st = cn.prepareStatement(qry);
            st.setInt(1, id);
            x = st.executeUpdate();
            cn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return x;
    }

    // 8. Get Post Count for Profile
    public int getPostCountByUserId(int userId) {
        int count = 0;
        cn = new DBUtil().getConnection();
        String qry = "select count(*) from recipes where userid=?";
        try {
            PreparedStatement st = cn.prepareStatement(qry);
            st.setInt(1, userId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                count = rs.getInt(1);
            }
            cn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }
}