<%@ page import="com.profile.model.ProfileBean" %>
<%
    ProfileBean p = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Search Result</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #6dd5ed, #2193b0);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .card {
            background: white;
            width: 500px;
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
            margin-top: 20px;
        }
        td {
            padding: 8px;
        }
        button {
            width: 100%;
            padding: 12px;
            margin-top: 10px;
            background: #2193b0;
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="card">
    <h2>Search Result</h2>

<%
    if (p == null) {
%>
    <p style="color:red; text-align:center;">No profile found.</p>
<%
    } else {
%>
    <table>
        <tr><td>Name</td><td><%= p.getName() %></td></tr>
        <tr><td>Student ID</td><td><%= p.getStudentId() %></td></tr>
        <tr><td>Program</td><td><%= p.getProgram() %></td></tr>
        <tr><td>Email</td><td><%= p.getEmail() %></td></tr>
        <tr><td>Hobbies</td><td><%= p.getHobbies() %></td></tr>
        <tr><td>Intro</td><td><%= p.getIntro() %></td></tr>
    </table>
<%
    }
%>

    <a href="search.html"><button>Search Again</button></a>
    <a href="profileForm.html"><button>Back to Home</button></a>
</div>

</body>
</html>
