package com.dal.servlets;
import javax.servlet.*;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.*;

import com.dal.dbconnection.DatabaseConnection;
import com.dal.model.ContactsResponse;
import java.time.LocalDateTime;

import java.io.IOException;
public class SearchContactServlet extends HttpServlet {
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
		
		List<ContactsResponse> modelList = new ArrayList<>();

        String query = "SELECT id, pname, cname, location, sublocation, pnumber, action, active, lastupdate FROM contacts where active='Y'";
        
        DatabaseConnection dbConnection = DatabaseConnection.getInstance();
        Connection conn = dbConnection.getConnection();
        PreparedStatement stmt;
        ResultSet rs;
		try {
			stmt = conn.prepareStatement(query);
			rs = stmt.executeQuery();
			while (rs.next()) {
	            String id = rs.getString("id");
	            String pname = rs.getString("pname");
	            String cname = rs.getString("cname");
	            String location = rs.getString("location");
	            String sublocation = rs.getString("sublocation") == null ? "--" :  rs.getString("sublocation");
	            String pnumber = rs.getString("pnumber");
	            String action = rs.getString("action").equals("Y") ? "Met" : "Not Visited";
	            String active = rs.getString("active");
	            Date lastupdate = rs.getDate("lastupdate");
	            ContactsResponse model = new ContactsResponse(id, pname, cname, pnumber, location, sublocation, action, active, lastupdate);
	            modelList.add(model);
	        }
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
        
		request.setAttribute("dataList", modelList);
        // Print the list
        modelList.forEach(System.out::println);
        // Your logic here
        request.getRequestDispatcher("search.jsp").forward(request, response);
    }
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
	    doGet(request, response); // or handle POST separately
	}
}