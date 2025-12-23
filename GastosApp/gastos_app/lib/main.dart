import 'package:flutter/material.dart';
import 'package:gastos_app/core/api_client.dart';
import 'package:gastos_app/core/routes/routing_app.dart';
import 'package:gastos_app/provider/auth_provider.dart';
import 'package:gastos_app/services/category_service.dart';
import 'package:gastos_app/services/expense_service.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final apiClient = ApiClient("http://10.0.2.2:5103");
  final authProvider = AuthProvider(apiClient);
  apiClient.onAuthFailed = authProvider.forceLogout;
  await authProvider.initializeAuth();

  runApp(
    MultiProvider(
      providers: [
        Provider<ApiClient>(create: (_) => apiClient),

        Provider<ExpenseService>(
          create: (context) {
            final client = context.read<ApiClient>();
            return ExpenseService(client);
          },
        ),

        Provider<CategoryService>(
          create: (context) {
            final client = context.read<ApiClient>();
            return CategoryService(client);
          },
        ),

        ChangeNotifierProvider<AuthProvider>.value(value: authProvider),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Expense App",
      theme: ThemeData.light(),
      routerConfig: setupRouter(context),
    );
  }
}
