<%@ page language="java" %>
<%@ page import="com.app.dao.CustomerDAO, com.app.model.Customer" %>

<html>
<head>
    <title>Add Customer</title>
</head>
<body>
<%
    if (request.getParameter("name") != null) {
        String name = request.getParameter("name");
        String email = request.getParameter("email");

        Customer customer = new Customer();
        customer.setName(name);
        customer.setEmail(email);

        CustomerDAO customerDAO = new CustomerDAO();
        customerDAO.saveCustomer(customer);

        response.sendRedirect("list-customers.jsp");
    }
%>
    <h1>Add New Customer</h1>
    <form action="add-customer.jsp" method="post">
        Name: <input type="text" name="name" required /><br />
        Email: <input type="email" name="email" required /><br />
        <input type="submit" value="Add Customer" />
    </form>
</body>
</html>
