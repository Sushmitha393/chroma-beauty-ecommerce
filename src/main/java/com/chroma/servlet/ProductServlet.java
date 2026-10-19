package com.chroma.servlet;

import java.io.IOException;
import java.util.List;

import com.chroma.dao.ProductDAO;
import com.chroma.dao.impl.ProductDAOImpl;
import com.chroma.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = {"/products", "/home"})
public class ProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ProductDAO productDAO;

    @Override
    public void init() throws ServletException {
        productDAO = new ProductDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

    	List<Product> products = productDAO.getAllProducts();

    	request.setAttribute("products", products);

    	String path = request.getServletPath();

    	if ("/home".equals(path)) {
    	    request.getRequestDispatcher("/index.jsp")
    	           .forward(request, response);
    	} else {
    	    request.getRequestDispatcher("/products.jsp")
    	           .forward(request, response);
    	}
    }
}