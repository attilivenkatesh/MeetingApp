package com.dal.servlets;

import javax.servlet.*;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.*;

import com.dal.dbconnection.DatabaseConnection;
import com.dal.model.ContactsResponse;

import java.io.IOException;

public class UpdateContactServlet extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
System.out.print("Hiiii");
String id = request.getParameter("id");
		String pname = request.getParameter("pname");
		String cname = request.getParameter("cname");
		String location = request.getParameter("location");
		String sublocation = request.getParameter("sublocation");
		String pnumber = request.getParameter("pnumber");
		String query = "UPDATE contacts SET pname=?, cname=?, location=?, sublocation=?, pnumber=?, lastupdate=? WHERE id=? AND active='Y'";
		
		try {
	        DatabaseConnection dbConnection = DatabaseConnection.getInstance();
	        Connection conn = dbConnection.getConnection();
	        PreparedStatement stmt = conn.prepareStatement(query);

	        // 3. Set parameters
	        stmt.setString(1, pname);
	        stmt.setString(2, cname);
	        stmt.setString(3, location);
	        stmt.setString(4, sublocation);
	        stmt.setString(5, pnumber);
	        stmt.setDate(6, new java.sql.Date(System.currentTimeMillis()));
	        stmt.setString(7, id);

	        // 4. Execute update
	        int rowsUpdated = stmt.executeUpdate();

	        // 5. Forward or redirect
	        if (rowsUpdated > 0) {
	            request.setAttribute("message", "Contact updated successfully.");
	        } else {
	            request.setAttribute("message", "Update failed or contact not found.");
	        }

	        request.getRequestDispatcher("UpdateServlet").forward(request, response);

	    } catch (Exception e) {
	        e.printStackTrace();
	        request.setAttribute("error", "Database error: " + e.getMessage());
	    }

	}

}