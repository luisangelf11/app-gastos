import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gastos_app/components/expense_chart_pie.dart';
import 'package:gastos_app/components/icon_type.dart';
import 'package:gastos_app/core/helpers/month.dart';
import 'package:gastos_app/data/models/category.dart';
import 'package:gastos_app/data/models/expense.dart';
import 'package:gastos_app/provider/auth_provider.dart';
import 'package:gastos_app/services/category_service.dart';
import 'package:gastos_app/services/expense_service.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ExpenseModel> _expenses = [];
  List<CategoryModel> _categories = [];
  bool _isLoading = true;
  String valueSelect = "1";
  final _titleController = TextEditingController();
  final _balanceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchExpenses();
    _fetchCategories();
  }

  //Methods
  String getTotalExpenses() {
    double x = 0;
    for (var el in _expenses) {
      x += el.balance;
    }
    return x.toStringAsFixed(2);
  }

  Map<String, double> groupByCategory() {
    final Map<String, double> totalByCategory = {};
    for (var exp in _expenses) {
      if (totalByCategory.containsKey(exp.category.name)) {
        totalByCategory[exp.category.name] =
            totalByCategory[exp.category.name]! + exp.balance;
      } else {
        totalByCategory[exp.category.name] = exp.balance;
      }
    }

    return totalByCategory;
  }

  //Actions async
  Future<void> _fetchCategories() async {
    final categoryService = context.read<CategoryService>();
    final result = await categoryService.getCategories();
    if (result.success) {
      _categories = result.data ?? [];
    }
  }

  Future<void> _fetchExpenses() async {
    setState(() {
      _isLoading = true;
    });

    final expenseService = context.read<ExpenseService>();
    final result = await expenseService.getExpenses(DateTime.now());
    if (result.success && result.data != null) {
      _expenses = result.data ?? [];
    }

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _saveExpense() async {
    if (_titleController.text.isEmpty || _balanceController.text.isEmpty) {
      Fluttertoast.showToast(msg: "Necesitas completar todos los campos.");
      return;
    }
    final expenseService = context.read<ExpenseService>();
    final res = await expenseService.createExpense(
      _titleController.text,
      double.parse(_balanceController.text),
      int.parse(valueSelect),
    );

    if (res.success) {
      Fluttertoast.showToast(msg: "Gasto guardado");
      _balanceController.clear();
      _titleController.clear();
      valueSelect = "1";
      await _fetchExpenses();
    } else {
      Fluttertoast.showToast(msg: "No se ha podido guardar el gasto.");
    }
  }

  Future<void> _deleteExpense(int id) async {
    final expenseService = context.read<ExpenseService>();
    final res = await expenseService.deleteExpense(id);
    if (res.success) {
      Fluttertoast.showToast(msg: "Gasto eliminado");
    }
    await _fetchExpenses();
  }

  Future<bool?> _showConfirmationDialog(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmación'),
          content: const Text(
            '¿Estás seguro de que quieres eliminar este gasto?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.red),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text(
                'Confirmar',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ],
        );
      },
    );
  }

  //Tabs Screen

  Widget _buildHomeTab(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final session = authProvider.user;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                session != null ? "Hola, ${session.fullName}" : "Hola",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF383838),
                ),
              ),
              Text(
                'Resumen de Gastos del mes de ${Month.fromNumber(DateTime.now().month).displayName}',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Row(
                  children: [
                    Icon(Icons.monetization_on, color: Colors.blue),
                    SizedBox(width: 5),
                    Text(
                      "Total gastado: \$${getTotalExpenses()}",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(),

        Expanded(
          child: _isLoading
              ? Center(child: CircularProgressIndicator(color: Colors.blue))
              : _expenses.isEmpty
              ? Center(child: Text("No hay gastos registrados en este mes."))
              : ListView.builder(
                  padding: EdgeInsets.only(bottom: 16.0),
                  itemCount: _expenses.length,
                  itemBuilder: (context, index) {
                    final exp = _expenses[index];
                    return ListTile(
                      leading: IconType(idCategory: exp.category.id),
                      title: Text(exp.title),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            exp.category.name,
                            style: TextStyle(fontSize: 12),
                          ),
                          Text(
                            exp.createdAt.split("T")[0],
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      trailing: Text(
                        '-\$${exp.balance.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () async {
                        final confirmed = await _showConfirmationDialog(
                          context,
                        );
                        if (confirmed == true) {
                          await _deleteExpense(exp.id);
                        }
                      },
                    );
                  },
                ),
        ),
        ExpenseChartPie(expenseGroup: groupByCategory()),
      ],
    );
  }

  Widget _buildProfileTab(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final session = authProvider.user;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: const Color(0xFF5992F3),
            child: Text(
              session != null ? session.fullName[0].toUpperCase() : "U",
              style: const TextStyle(fontSize: 40, color: Colors.white),
            ),
          ),
          const SizedBox(height: 20),
          // Email
          Text(
            session != null
                ? session.username.toLowerCase()
                : "Default".toLowerCase(),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(session != null ? session.fullName : "Default"),
          const Divider(height: 30),
          Container(
            padding: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.white, width: 1.0),

              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 24.0,
                    right: 24.0,
                    top: 16.0,
                    bottom: 4.0,
                  ),
                  child: Text(
                    "CUENTA",
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Ajustes de la Cuenta'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Fluttertoast.showToast(msg: "Aún esta vista no existe. App en fase demo.");
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.security),
                  title: const Text('Cambiar Contraseña'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Fluttertoast.showToast(msg: "Aún esta vista no existe. App en fase demo.");
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.notifications),
                  title: const Text('Notificaciones'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Fluttertoast.showToast(msg: "Aún esta vista no existe. App en fase demo.");
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Container(
            padding: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.white, width: 1.0),

              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 24.0,
                    right: 24.0,
                    top: 16.0,
                    bottom: 4.0,
                  ),
                  child: Text(
                    "SOPORTE",
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.help),
                  title: const Text('Ayuda y soporte'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    context.go("/help");
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.text_fields),
                  title: const Text('Terminos y condiciones'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Fluttertoast.showToast(msg: "Aún esta vista no existe. App en fase demo.");
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => authProvider.logout(),
              icon: const Icon(Icons.logout),
              label: const Text(
                'Cerrar Sesión',
                style: TextStyle(fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade400,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewtab(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text(
                "Agregar nuevo gasto",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text(
                "Registra tus gastos de maner rápida y fácil🚀",
                style: TextStyle(fontSize: 14),
              ),
            ),
            Divider(),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/img/expense.png", height: 200,),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: const Text(
                "Título:",
                style: TextStyle(
                  color: Color(0xFF5E8CDB),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Título',
                  labelStyle: TextStyle(fontSize: 15),
                  floatingLabelBehavior: FloatingLabelBehavior.never,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      style: BorderStyle.solid,
                      color: Colors.grey,
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 2.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: Colors.grey.shade400,
                      width: 1.0,
                    ),
                  ),
                ),
                keyboardType: TextInputType.text,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Monto:",
                style: TextStyle(
                  color: Color(0xFF5E8CDB),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                controller: _balanceController,
                decoration: InputDecoration(
                  labelText: 'Monto',
                  labelStyle: TextStyle(fontSize: 15),
                  floatingLabelBehavior: FloatingLabelBehavior.never,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      style: BorderStyle.solid,
                      color: Colors.grey,
                      width: 1.0,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 2.0,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide(
                      color: Colors.grey.shade400,
                      width: 1.0,
                    ),
                  ),
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Selecciona una categoría:",
                style: TextStyle(
                  color: Color(0xFF5E8CDB),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InputDecorator(
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 8.0,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          style: BorderStyle.solid,
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 2.0,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                          color: Colors.grey.shade400,
                          width: 1.0,
                        ),
                      ),
                    ),
                    isEmpty:
                        valueSelect.isEmpty ||
                        (_categories.isNotEmpty &&
                            !_categories.any(
                              (el) => el.id.toString() == valueSelect,
                            )),

                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        menuWidth: double.infinity,

                        items: (_categories.isNotEmpty)
                            ? _categories.map<DropdownMenuItem<String>>((el) {
                                return DropdownMenuItem(
                                  value: el.id.toString(),
                                  child: Text(el.name),
                                );
                              }).toList()
                            : [],
                        value:
                            (_categories.isNotEmpty &&
                                _categories.any(
                                  (el) => el.id.toString() == valueSelect,
                                ))
                            ? valueSelect
                            : null,

                        icon: Icon(Icons.arrow_downward),
                        onChanged: (value) {
                          setState(() {
                            valueSelect = value.toString();
                          });
                        },
                        hint: Text(
                          _categories.isEmpty
                              ? "No hay categorías disponibles"
                              : "Seleccione una opción",
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await _saveExpense();
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    backgroundColor: const Color.fromARGB(255, 64, 130, 230),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text("Crear"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Balanza",
            style: TextStyle(
              color: Colors.blueAccent,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          backgroundColor: Colors.white,
        ),
        backgroundColor: const Color(0xFFF3F3F3),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(
                color: Color.fromARGB(255, 255, 255, 255),
                width: 1.0,
              ),
            ),
          ),
          child: TabBar(
            labelColor: Colors.blueAccent,
            indicatorColor: Colors.blueAccent,
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Inicio"),
              Tab(icon: Icon(Icons.add), text: "Nuevo"),
              Tab(icon: Icon(Icons.people), text: "Perfil"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildHomeTab(context),
            _buildNewtab(context),
            _buildProfileTab(context),
          ],
        ),
      ),
    );
  }
}
