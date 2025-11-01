package com.dal.servlets;
import javax.servlet.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.http.*;

import com.dal.dbconnection.DatabaseConnection;

import java.io.IOException;
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        if(checkUser(username, password))
        {
        	 RequestDispatcher rs = request.getRequestDispatcher("HomeServlet");
             rs.forward(request, response);
        }
        else
        {
        	request.setAttribute("errorMessage", "Invalid username or password!!!");
        	RequestDispatcher rs = request.getRequestDispatcher("login.jsp");
            rs.forward(request, response);
        }
        
    }
    
    public boolean checkUser(String username,String password) 
    {
        boolean st =false;
        try {

        	DatabaseConnection dbConnection = DatabaseConnection.getInstance();
            Connection con = dbConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("select * from login where username=? and password=?");
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs =ps.executeQuery();
            st = rs.next();
        }
        catch(Exception e) {
            e.printStackTrace();
        }
        
        return st;                 
    } 
}