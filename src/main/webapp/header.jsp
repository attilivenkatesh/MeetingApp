<style>
.sidebar {
  width: 150px;
  background-color: #2c3e50;
  color: white;
  padding: 20px;
  display: flex;
  flex-direction: column;
}

.sidebar h2 {
  margin-bottom: 20px;
  text-align: center;
}

.sidebar a {
  text-decoration: none;
  color: white;
  padding: 10px 15px;
  margin: 5px 0;
  border-radius: 5px;
  display: block;
  transition: background 0.3s;
}

.sidebar a:hover {
  background-color: #34495e;
}
</style>

<!-- header.jsp -->
<div class="sidebar">
  <h2>Meeting App</h2>
  <a href="HomeServlet">Home</a>
  <a href="SearchContactServlet">Search</a>
  <a href="UpdateServlet">Update</a>
  <a href="LogoutServlet">Logout</a>
</div>