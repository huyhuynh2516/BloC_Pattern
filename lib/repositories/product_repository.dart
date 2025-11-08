import '../models/product_model.dart';

class ProductRepository {
  late final List<Product> _allProducts;

  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [
      Product(id: 1, name: 'Mì hảo hảo sa tế', price: 3900, 
      image: 'assets/images/1.webp', category: 'Mì ăn liền '),
      Product(id: 2, name: 'Mì cung đình', price: 8600, 
      image: 'assets/images/2.webp', category: 'Mì ăn liền '),
      Product(id: 3, name: 'StrongBow chilly', price: 16500, 
      image: 'assets/images/strongbow-chilly.webp', category: 'Đồ Uống có cồn'),
      Product(id: 4, name: 'Bia 333 lon 330 ml', price: 11500, 
      image: 'assets/images/bia333.webp', category: 'Đồ Uống có cồn'),
      Product(id: 5, name: 'Bánh Chocopie 396g', price: 70150, 
      image: 'assets/images/banh-choco-pie-hop.webp', category: 'Bánh'),
      Product(id: 6, name: 'Bánh Cosy dâu', price: 18400, 
      image: 'assets/images/banh-cosy-dau.webp', category: 'Bánh'),
      Product(id: 7, name: 'Bánh Danisa', price: 236000, image: 'assets/images/banh-danisa.webp', category: 'Bánh'),
      Product(id: 8, name: 'Hạt nêm Aji ngon', price: 85000, image: 'assets/images/hatnem.webp', category: 'Gia vị'),
      Product(id: 9, name: 'Dầu hào Maggi', price: 38000, image: 'assets/images/dauhao.webp', category: 'Gia vị'),
      Product(id: 10, name: 'Fanta', price: 11500, image: 'assets/images/fanta.webp', category: 'Nước giải khát'),
    ];
  }

  Future<List<Product>> getAllProducts() async {
    return await fetchProducts();
  }

  Future<List<String>> fetchCategories() async {
    if (_allProducts.isEmpty) await fetchProducts();
    return _allProducts.map((p) => p.category).toSet().toList();
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    final allProducts = await fetchProducts();
    return allProducts
        .where((product) => product.category.toLowerCase() == category.toLowerCase())
        .toList();
  }
}
