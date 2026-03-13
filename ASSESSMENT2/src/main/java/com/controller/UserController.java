package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import com.dao.userdao;
import com.model.UserModel;

@WebServlet("/UserController")
public class UserController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        /* ================= REGISTER ================= */
        if ("Register".equalsIgnoreCase(action)) {
            UserModel rmodel = new UserModel();
            rmodel.setFirstname(request.getParameter("fname"));
            rmodel.setLastname(request.getParameter("lname"));
            rmodel.setEmail(request.getParameter("email"));
            rmodel.setAddress(request.getParameter("address"));
            rmodel.setContact(request.getParameter("contact"));
            rmodel.setPassword(request.getParameter("password"));

            int x = new userdao().userregistration(rmodel);

            if (x > 0) {
                response.sendRedirect("login.jsp");
            } else {
                response.sendRedirect("registration.jsp");
            }
        }

        /* ================= LOGIN ================= */
        else if ("Login".equalsIgnoreCase(action)) {
            UserModel lmodel = new UserModel();
            
          
            String email = request.getParameter("email"); 
            String pass = request.getParameter("password");

           
            System.out.println("Trying Login with: " + email);

            lmodel.setEmail(email);
            lmodel.setPassword(pass);

            UserModel model = new userdao().UserLogin(lmodel);

            if (model != null) {
               
                HttpSession session = request.getSession(true);
                session.setAttribute("user", model);
                
                System.out.println("Login Success! Redirecting to index.jsp");
                response.sendRedirect("index.jsp");
            } else {
                
                System.out.println("Login Failed! User not found.");
                request.setAttribute("msg", "Invalid Email or Password!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        }
    }
}
      