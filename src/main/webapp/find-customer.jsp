<%@ page language="java" %>
<%@ page import="com.app.dao.CustomerDAO, com.app.model.Customer" %>
<%
    CustomerDAO customerDAO = new CustomerDAO();
    Customer customer = null;

    String idParam = request.getParameter("id");
    if (idParam != null) {
        int id = Integer.parseInt(idParam);
        customer = customerDAO.findById(id);
    }
%>
<html>
<head>
    <title>Find Customer</title>
</head>
<body>
    <h1>Find Customer</h1>
    <form action="find-customer.jsp" method="get">
        Enter Customer ID: <input type="text" name="id" required />
        <input type="submit" value="Search" />
    </form>
    <% if (customer != null) { %>
    <h2>Customer Details</h2>
    <p>ID: <%= customer.getId() %></p>
    <p>Name: <%= customer.getName() %></p>
    <p>Email: <%= customer.getEmail() %></p>
    <a href="update-customer.jsp?id=<%= customer.getId() %>">Edit</a>
    <% } else if (idParam != null) { %>
    <p>Customer not found!</p>
    <% } %>
</body>
</html>
