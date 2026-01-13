<%@ page language="java" %>
<%@ page import="com.app.dao.CustomerDAO, com.app.model.Customer,java.util.*" %>
<%
    CustomerDAO customerDAO = new CustomerDAO();
    List<Customer> customers = customerDAO.getAllCustomers();
%>
<html>
<head>
    <title>Customer List</title>
</head>
<body>
    <h1>All Customers</h1>
    <a href="add-customer.jsp">Add New Customer</a>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Actions</th>
        </tr>
        <% for (Customer customer : customers) { %>
        <tr>
            <td><%= customer.getId() %></td>
            <td><%= customer.getName() %></td>
            <td><%= customer.getEmail() %></td>
            <td>
                <a href="update-customer.jsp?id=<%= customer.getId() %>">Edit</a> |
                <a href="delete-customer.jsp?id=<%= customer.getId() %>" onclick="return confirm('Are you sure?')">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>
</body>
</html>
