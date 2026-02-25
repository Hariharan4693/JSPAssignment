<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="jakarta.servlet.RequestDispatcher" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String course = request.getParameter("course");
    String marksStr = request.getParameter("marks");

    int marks = 0;

    try {
        marks = Integer.parseInt(marksStr);

        if (marks < 0 || marks > 100) {
            request.setAttribute("error", "Marks must be between 0 and 100");
            RequestDispatcher rd = request.getRequestDispatcher("registration.jsp");
            rd.forward(request, response);
            return;
        }

    } catch (Exception e) {
        request.setAttribute("error", "Invalid Marks Value");
        RequestDispatcher rd = request.getRequestDispatcher("registration.jsp");
        rd.forward(request, response);
        return;
    }
%>

<h2>Student Details Submitted Successfully</h2>

<table border="1">
<tr>
    <th>Name</th>
    <th>Email</th>
    <th>Course</th>
    <th>Marks</th>
</tr>
<tr>
    <td><%= name %></td>
    <td><%= email %></td>
    <td><%= course %></td>
    <td><%= marks %></td>
</tr>
</table>
</body>
</html>