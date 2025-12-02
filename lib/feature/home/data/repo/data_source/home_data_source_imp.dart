import 'package:shopping_app/core/network/result_api.dart';
import 'package:shopping_app/feature/home/data/api/home_api.dart';
import 'package:shopping_app/feature/home/data/models/category_response_dto.dart';
import 'package:shopping_app/feature/home/data/models/product_response_dto.dart';
import 'package:shopping_app/feature/home/data/repo/data_source/home_data_source.dart';

class HomeDataSourceImp implements HomeDataSource {
  HomeDataSourceImp(this._api);
  final HomeAPi _api;

  @override
  Future<ResultApi<List<CategoryResponseDto>>> getCategories()async {
    final result=await _api.getCategories();
    switch(result){
      case SuccessApi<List<CategoryResponseDto>>():
        return SuccessApi<List<CategoryResponseDto>>(result.data);
      case ErrorApi<List<CategoryResponseDto>>():
        return ErrorApi<List<CategoryResponseDto>>(result.messageError);
    }
  }

  @override
  Future<ResultApi<List<ProductResponseDto>>> getProducts() async {
    final result=await  _api.getProducts();
    switch(result){
      case SuccessApi<List<ProductResponseDto>>():
        return SuccessApi<List<ProductResponseDto>>(result.data);
      case ErrorApi<List<ProductResponseDto>>():
        return ErrorApi<List<ProductResponseDto>>(result.messageError);
    }
  }
}