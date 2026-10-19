package com.chroma.dao;

import java.util.List;
import com.chroma.model.Product;

public interface ProductDAO {

    List<Product> getAllProducts();

    Product getProductById(int productId);

    boolean addProduct(Product product);

    boolean updateProduct(Product product);

    boolean deleteProduct(int productId);
}
