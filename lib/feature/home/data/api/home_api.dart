import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shopping_app/core/constants/app_apis.dart';
import 'package:shopping_app/core/network/result_api.dart';
import 'package:shopping_app/feature/home/data/models/category_response_dto.dart';
import 'package:shopping_app/feature/home/data/models/product_response_dto.dart';

class HomeAPi {
 Future<ResultApi<List<CategoryResponseDto>>> getCategories() async {
    try{
       Uri url = Uri.https(AppApis.baseUrl, AppApis.categories);
    var response = await http.get(url);
    var responseBody = response.body;
    List<dynamic> json = jsonDecode(responseBody);
    List<CategoryResponseDto> categories = json
        .map<CategoryResponseDto>(
          (category) => CategoryResponseDto.fromJson(category),
        )
        .toList();
        return SuccessApi<List<CategoryResponseDto>>(categories);
    } catch (e){
      return ErrorApi<List<CategoryResponseDto>>(e.toString());

    }
   
  }

  Future<ResultApi<List<ProductResponseDto>>> getProducts() async {
    try{
       Uri url = Uri.https(AppApis.baseUrl, AppApis.products);
    var response = await http.get(url);
    var responseBody = response.body;
    List<dynamic> json = jsonDecode(responseBody);
    List<ProductResponseDto> products = json
        .map<ProductResponseDto>(
          (product) => ProductResponseDto.fromJson(product),
        )
        .toList();
        return SuccessApi<List<ProductResponseDto>>(products);
    } catch (e){
      return ErrorApi<List<ProductResponseDto>>(e.toString());

    }
   
  }
}
