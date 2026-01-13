package com.app.servlet;

import com.app.dao.CustomerDAO;
import com.app.model.Customer;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class SaveCustomerServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");

        Customer customer = new Customer();
        customer.setName(name);
        customer.setEmail(email);

        CustomerDAO customerDAO = new CustomerDAO();
        customerDAO.saveCustomer(customer);

        response.sendRedirect("list-customers.jsp");
    }
}
