<%@ page language="java" %>
<%@ page import="com.app.dao.CustomerDAO, com.app.model.Customer" %>
<%
    CustomerDAO customerDAO = new CustomerDAO();
    Customer customer = null;

    String idParam = request.getParameter("id");
    String nameParam = request.getParameter("name");
    String emailParam = request.getParameter("email");

    if (idParam != null && nameParam == null) {
        int id = Integer.parseInt(idParam);
        customer = customerDAO.findById(id);
    } else if (idParam != null && nameParam != null && emailParam != null) {
        int id = Integer.parseInt(idParam);
        customer = customerDAO.findById(id);
        if (customer != null) {
            customer.setName(nameParam);
            customer.setEmail(emailParam);
            customerDAO.saveCustomer(customer);
            response.sendRedirect("list-customers.jsp");
            return;
        }
    }
%>
<html>
<head>
    <title>Update Customer</title>
</head>
<body>
    <h1>Update Customer</h1>
    <% if (customer != null) { %>
    <form action="update-customer.jsp" method="post">
        <input type="hidden" name="id" value="<%= customer.getId() %>" />
        Name: <input type="text" name="name" value="<%= customer.getName() %>" /><br />
        Email: <input type="email" name="email" value="<%= customer.getEmail() %>" /><br />
        <input type="submit" value="Update" />
    </form>
    <% } else { %>
    <p>Customer not found!</p>
    <% } %>
</body>
</html>
