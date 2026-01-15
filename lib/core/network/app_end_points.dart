class AppEndPoints {
  static const baseUrl = "https://dummyjson.com/";
  static const login = "auth/login";
  // static const signup = "users";
  static const getAllProducts = "products";
  static const getAllCategories = "products/category-list";
  static const getProductsByCategory = "products/category";
  static const  getPopularProducts = "products?sortBy=rating&order=desc";
  static const  productsByCategory = "products/category";

  static const  searchProducts = "products/search";
  static const  addToCart = "carts/add";
  static const  getCarts = "carts/user/5";

}