<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.dal.model.ContactsResponse" %> <!-- Replace with your actual package and class -->
<!DOCTYPE html>
<html>
<head>
    <title>Search Contacts</title>
    <style>
body {
  font-family: Arial, sans-serif;
  margin: 0;
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.layout {
  display: flex;
  flex: 1;
}

.container {
  flex: 1;
  background-color: #ecf0f1;
  padding: 0px;
}

.search-content {
  max-height: calc(100vh - 120px);
  overflow-y: auto;
}


table {
  border-collapse: collapse;
  table-layout: fixed;
}

thead {
  position: sticky;
  top: 0px;
  z-index: 2;
}

thead th {
padding: 8px;
  background-color: #436981;
  color: #ffffff;
}


tbody td {
  padding: 8px;
  border: 1px solid #ddd;
  background-color: #f4f4f4;
}


button {
  padding: 5px 10px;
  cursor: pointer;
  border: none;
  border-radius: 5px;
}

.modal {
  display: none;
  position: fixed;
  z-index: 999;
  left: 0;
  top: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(0,0,0,0.5);
}

.modal-content {
  background-color: #fff;
  margin: 5% auto;
  padding: 20px;
  border-radius: 8px;
  width: 300px;
  text-align: center;
}

.modal-content form {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
}

.modal-content label {
  margin-top: 0px;
  font-weight: bold;
}

.modal-content input[type="text"] {
  width: 100%;
  padding: 5px;
  margin-top: 0px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

.modal-buttons {
  display: flex;
  gap: 10px;
  margin-top: 15px;
}

.modal-buttons button {
  padding: 8px 16px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
}

.modal-buttons button[type="submit"] {
  background-color: #4E82A5;
  color: white;
}

.modal-buttons button[type="button"] {
  background-color: #ccc;
}

    
    </style>
</head>
<body>



<div class="layout">
    <%@ include file="header.jsp" %>
    <div class="container">
    <h1>Welcome to the Search Contacts</h1>
 <div class="search-content">
  <table>
        <thead>
        <tr>
    <th>Principal Name</th>
    <th>School/College Name</th>
    <th>Location</th>
    <th>Sub Location</th>
    <th>Phone Number</th>
    <th>Action</th>
  </tr>
  <tr>
    <th><input type="text" placeholder="Principal Name" onkeyup="filterTable(0)"></th>
    <th><input type="text" placeholder="School/College Name" onkeyup="filterTable(1)"></th>
    <th><input type="text" placeholder="Location" onkeyup="filterTable(2)"></th>
    <th><input type="text" placeholder="Sub Location" onkeyup="filterTable(3)"></th>
    <th><input type="text" placeholder="Phone Number" onkeyup="filterTable(4)"></th>
    <th><input type="text" placeholder="Met / Not Met" onkeyup="filterTable(5)"></th>
  </tr>
  
</thead>
        <tbody>
            <% 
                // Assume 'dataList' is passed as a request attribute containing a list of objects
               List<ContactsResponse> dataList = (List<ContactsResponse>) request.getAttribute("dataList");
               
                if (dataList != null && !dataList.isEmpty()) {
                    for (ContactsResponse data : dataList) {
            %>
            <tr>
                <td><%= data.getPname() %></td>
                <td><%= data.getCname() %></td>
                <td><%= data.getLocation() %></td>
                <td><%= data.getSublocation() %></td>
                <td><%= data.getPnumber() %></td>
                <td>
    			<!-- Update Button -->
                    <form action="UpdateContactServlet" method="post" style="display:inline;""  onsubmit="return showCustomAlert(this)">
                        <input type="hidden" name="id" value="<%= data.getId() %>">
                        <button type="submit" style="background-color:#3e96d1">Update</button>
                    </form>
                    <!-- Delete Button -->
                    <form action="deleteServlet" method="post" style="display:inline;">
                        <input type="hidden" name="id" value="<%= data.getId() %>">
                        <button type="submit" style="background-color: #c82121; color: white;">Delete</button>
                    </form>
                </td>
            </tr>
            <% 
                    }
                } else { 
            %>
            <tr>
                <td colspan="4">No data available</td>
            </tr>
            <% } %>
        </tbody>
    </table>
  </div>
    </div>
    </div>
     <%@ include file="footer.jsp" %>
    
   <div id="updateModal" class="modal">
  <div class="modal-content">
    <h3>Edit Contact</h3>
    <form id="modalForm" method="post" action="UpdateContactServlet">
      <input type="hidden" name="id" id="modalId">

      <label>Principal Name:</label>
      <input type="text" name="pname" id="modalPname"><br>

      <label>College Name:</label>
      <input type="text" name="cname" id="modalCname"><br>

      <label>Location:</label>
      <input type="text" name="location" id="modalLocation"><br>

      <label>Sub Location:</label>
      <input type="text" name="sublocation" id="modalSublocation"><br>

      <label>Phone Number:</label>
      <input type="text" name="pnumber" id="modalPnumber"><br><br>

      <div class="modal-buttons">
  <button type="submit" onclick="confirmYes()">Update</button>
  <button type="button" onclick="confirmNo()">Cancel</button>
</div>
    </form>
  </div>
</div>
   
</body>
<script>
function filterTable(colIndex) {
	const input = document.querySelectorAll("thead tr")[1].querySelectorAll("input")[colIndex];
  const filter = input.value.toLowerCase();
  const table = document.querySelector("table");
  const rows = table.querySelectorAll("tbody tr");

  rows.forEach(row => {
    const cell = row.cells[colIndex];
    if (cell) {
      const text = cell.textContent.toLowerCase();
      row.style.display = text.includes(filter) ? "" : "none";
    }
  });
}


function showCustomAlert(form) {
	  const row = form.closest('tr');
	  const cells = row.querySelectorAll('td');

	  document.getElementById('modalId').value = form.querySelector('input[name="id"]').value;
	  document.getElementById('modalPname').value = cells[0].textContent.trim();
	  document.getElementById('modalCname').value = cells[1].textContent.trim();
	  document.getElementById('modalLocation').value = cells[2].textContent.trim();
	  document.getElementById('modalSublocation').value = cells[3].textContent.trim();
	  document.getElementById('modalPnumber').value = cells[4].textContent.trim();

	  document.getElementById('updateModal').style.display = 'block';
	  return false;
	}


function confirmYes() {
  if (formToSubmit) formToSubmit.submit();
  closeAlert();
}

function confirmNo() {
  closeAlert();
}

function closeAlert() {
  document.getElementById("updateModal").style.display = "none";
  formToSubmit = null;
}

</script>
</html>