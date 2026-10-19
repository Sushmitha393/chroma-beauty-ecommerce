package com.chroma.dao;

import java.util.List;
import com.chroma.model.Category;

public interface CategoryDAO {

    List<Category> getAllCategories();

    Category getCategoryById(int categoryId);

    boolean addCategory(Category category);

    boolean updateCategory(Category category);

    boolean deleteCategory(int categoryId);
}