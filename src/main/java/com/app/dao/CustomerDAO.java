package com.app.dao;

import com.app.model.Customer;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;


import java.util.List;

public class CustomerDAO {
	
	private static SessionFactory factory;

    static {
        factory = new Configuration()
                .configure("hibernate.cfg.xml")
                .addAnnotatedClass(Customer.class)
                .buildSessionFactory();
    }

    public void saveCustomer(Customer customer) {
        Session session = factory.openSession();

        session.beginTransaction();


        session.saveOrUpdate(customer);

        session.getTransaction().commit();
        session.close();
    }

    public List<Customer> getAllCustomers() {
        Session session = factory.openSession();
        List<Customer> customers = session.createQuery("from Customer", Customer.class).getResultList();
        session.close();
        return customers;
    }
    
    public Customer findById(int customerId) {
        Session session = factory.openSession();
        Customer customer = session.get(Customer.class, customerId);
        session.close();
        return customer;
    }

    public void deleteCustomer(int customerId) {
        Session session = factory.openSession();
        Transaction transaction = session.beginTransaction();

        Customer customer = session.get(Customer.class, customerId);
        if (customer != null) {
            session.delete(customer);
        }

        transaction.commit();
        session.close();
    }
}
