package com.chroma.dao;

import java.util.List;
import com.chroma.model.Wishlist;

public interface WishlistDAO {

    // Add a product to the user's wishlist
    boolean addToWishlist(int userId, int productId);

    // Retrieve all wishlist products for a user
    List<Wishlist> getWishlistByUserId(int userId);

    // Remove a product from the user's wishlist
    boolean removeFromWishlist(int userId, int productId);

    // Check whether a product is already in the wishlist
    boolean isProductInWishlist(int userId, int productId);
}