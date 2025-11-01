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
public class MetContactServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");
        List<ContactsResponse> modelList = new ArrayList<>();
        
        DatabaseConnection dbConnection = DatabaseConnection.getInstance();
        Connection conn = dbConnection.getConnection();
        PreparedStatement stmt;
        ResultSet rs;
		try {
			stmt = conn.prepareStatement("UPDATE contacts SET action = ?, lastupdate=? WHERE id = ?");
			java.sql.Date currentDate = new java.sql.Date(System.currentTimeMillis());
	        stmt.setString(1, "Y");
	        stmt.setDate(2, currentDate);
	        stmt.setString(3, id);
	        int rowsUpdated = stmt.executeUpdate();
	        if (rowsUpdated > 0 ) {
	        	request.setAttribute("updateResponse", "SUCCESS");
	        } else {
	        	request.setAttribute("updateResponse", "FAIL");
	        }
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			request.setAttribute("updateResponse", "SUCCESS");
		}
        request.getRequestDispatcher("SearchContactServlet").forward(request, response);
    }
}