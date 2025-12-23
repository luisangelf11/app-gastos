import 'package:gastos_app/core/api_client.dart';
import 'package:gastos_app/data/models/api_response.dart';
import 'package:gastos_app/data/models/category.dart';

class CategoryService {
  final ApiClient _apiClient;

  CategoryService(this._apiClient);

  Future<ApiResponse<List<CategoryModel>>> getCategories() async {
    return await _apiClient.get("/category/GetAll", null, (jsonList) {
      final List<dynamic> list = jsonList as List<dynamic>;
      return list.map((item) => CategoryModel.fromJson(item)).toList();
    });
  }
}
