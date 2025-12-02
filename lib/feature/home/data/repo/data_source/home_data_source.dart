import 'package:shopping_app/core/network/result_api.dart';
import 'package:shopping_app/feature/home/data/models/category_response_dto.dart';
import 'package:shopping_app/feature/home/data/models/product_response_dto.dart';

abstract class HomeDataSource {
  Future<ResultApi<List<CategoryResponseDto>>> getCategories();
  Future<ResultApi<List<ProductResponseDto>>> getProducts();
}
