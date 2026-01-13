<%@ page language="java" %>
<%@ page import="com.app.dao.CustomerDAO" %>
<%
    String idParam = request.getParameter("id");
    if (idParam != null) {
        int id = Integer.parseInt(idParam);
        CustomerDAO customerDAO = new CustomerDAO();
        customerDAO.deleteCustomer(id);
    }
    response.sendRedirect("list-customers.jsp");
%>
