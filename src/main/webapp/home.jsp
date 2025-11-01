<%@ page import="java.util.*" %>
<%@ page import="com.dal.model.ContactsResponse" %> 
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Dashboard</title>
  <script src="script.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
  padding: 10px;
}

    .main-content {
      display: flex;
      gap: 0;
      width: 80%;
    }

    .tile {
      background: #ffffff;
      border-radius: 10px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 20px;
      margin: 10px;
      text-align: center;
      width: 300px;
      transition: transform 0.2s ease-in-out;
    }

    .tile:hover {
      transform: translateY(-5px);
    }

    .tile h2 {
      font-size: 24px;
      color: #333;
      margin-bottom: 10px;
    }

    .tile p {
      font-size: 20px;
      color: #013220;
    }

    .tile.gray { background: linear-gradient(to right, #43e97b, #38f9d7);}
    .tile.blue { background: linear-gradient(to left, #a8dadc, #457b9d);}
    .tile.teal { background: linear-gradient(to left, #8e2de2, #a8dadc);}
    
    

    .pie-chart {
      width: 200px;
      height: 200px;
      border-radius: 50%;
      background: conic-gradient(#457b9d 0% 60%, #a8dadc 60% 100%);
      display: flex;
      justify-content: center;
      align-items: center;
      margin: 20px auto;
    }

    .legend {
      display: flex;
      justify-content: center;
      margin-top: 10px;
    }

    .legend div {
      margin: 0 10px;
      display: flex;
      align-items: center;
    }

    .legend div span {
      width: 15px;
      height: 15px;
      display: inline-block;
      margin-right: 5px;
    }

    .legend .category1 span { background-color: #457b9d; }
    .legend .category2 span { background-color: #a8dadc; }

    .box {
      flex: 1;
      padding: 10px;
    }
  </style>
</head>

<body>
  <div class="layout">
    <%@ include file="header.jsp" %>
    <div class="container">
      <!-- Dashboard content -->
     
    <h1>Welcome to the Dashboard</h1>
    <div class="main-content">
      <div class="box">
        <div class="tile gray">
          <h2>Total Contacts</h2>
          <p><%
  List<ContactsResponse> dataList = (List<ContactsResponse>) request.getAttribute("dataList");
  int metCount = 0;
  int notVisitedCount = 0;

  if (dataList != null) {
    for (ContactsResponse contact : dataList) {
      if ("Met".equalsIgnoreCase(contact.getAction())) {
        metCount++;
      } else {
        notVisitedCount++;
      }
    }
  }

  int total = metCount + notVisitedCount;
  int metPercent = total > 0 ? (metCount * 100 / total) : 0;
  int notVisitedPercent = 100 - metPercent;
  out.print(total);
%></p>
        </div>
        <div class="tile blue">
          <h2>Met</h2>
          <p><% 
          out.print(metCount);   
            %></p>
        </div>
        <div class="tile teal">
          <h2>Not Visited</h2>
          <p><% 
          out.print(notVisitedCount);
            %></p>
        </div>
      </div>
      <div class="box">
        <div class="pie-chart" id="pieChart"></div>
       <div class="legend">
  <div class="category1"><span></span>Met (<%= metCount %>)</div>
  <div class="category2"><span></span>Not Visited (<%= notVisitedCount %>)</div>
</div>
      </div>
      </div>
      </div>
    </div>
  <%@ include file="footer.jsp" %>
</body>

<script>
  const chart = document.getElementById('pieChart');
  chart.style.background = `conic-gradient(
	    #457b9d 0% <%= metPercent %>%,
	    #a8dadc <%= metPercent %>% 100%
	  )`;
</script>
</html>
