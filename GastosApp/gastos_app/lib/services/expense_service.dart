import 'package:gastos_app/core/api_client.dart';
import 'package:gastos_app/data/models/api_response.dart';
import 'package:gastos_app/data/models/expense.dart';
import 'package:gastos_app/data/request/create_expense_request.dart';

class ExpenseService {
  final ApiClient _apiClient;

  ExpenseService(this._apiClient);

  Future<ApiResponse<List<ExpenseModel>>> getExpenses(DateTime date) async {
    final Map<String, dynamic> query = {
      'date': date.toIso8601String().substring(0, 10),
    };

    return await _apiClient.get('/expense/GetAllByDate', query, (jsonList) {
      final List<dynamic> list = jsonList as List<dynamic>;

      return list
          .map((json) => ExpenseModel.fromJson(json as Map<String, dynamic>))
          .toList();
    });
  }

  Future<ApiResponse> deleteExpense(int id) async {
    return await _apiClient.delete("/expense/DeleteExpense/$id", null);
  }

  Future<ApiResponse<ExpenseCreateModel>> createExpense(
    String title,
    double balance,
    int idCategory,
  ) async {
    final request = CreateExpenseRequest(
      title: title,
      balance: balance,
      idCategory: idCategory,
    );

    return await _apiClient.post(
      "/expense/CreateExpense",
      request.toJson(),
      (json) => ExpenseCreateModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
