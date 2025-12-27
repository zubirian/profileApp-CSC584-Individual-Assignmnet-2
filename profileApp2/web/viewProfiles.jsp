<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #6dd5ed, #2193b0);
            padding: 40px;
        }
        .card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            color: #2193b0;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
        }
        th {
            background: #2193b0;
            color: white;
        }
        button {
            padding: 12px;
            background: #2193b0;
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 16px;
            margin-top: 20px;
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="card">
<h2>All Student Profiles</h2>

<table>
<tr>
    <th>Name</th>
    <th>Student ID</th>
    <th>Program</th>
    <th>Email</th>
    <th>Hobbies</th>
    <th>Intro</th>
</tr>

<%
    Class.forName("com.mysql.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/student_profiles",
        "root",
        ""
    );

    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM profile");

    while(rs.next()) {
%>
<tr>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("student_id") %></td>
    <td><%= rs.getString("program") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("hobbies") %></td>
    <td><%= rs.getString("intro") %></td>
</tr>
<%
    }
    conn.close();
%>
</table>

<a href="profileForm.html"><button>Back to Home</button></a>
</div>

</body>
</html>
