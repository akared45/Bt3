import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.grey),
      home: const ListManagementScreen(),
    );
  }
}

class ListManagementScreen extends StatefulWidget {
  const ListManagementScreen({super.key});

  @override
  State<ListManagementScreen> createState() => _ListManagementScreenState();
}

class _ListManagementScreenState extends State<ListManagementScreen> {
  List<Map<String, String>> users = [
    {"id": "01", "name": "Nguyen An", "age": "22", "email": "an@gmail.com"},
    {"id": "02", "name": "Tran Binh", "age": "25", "email": "binh@gmail.com"},
  ];

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final emailController = TextEditingController();

  void _showCreateDialog() {
    nameController.clear(); ageController.clear(); emailController.clear();
    showDialog(
      context: context,
      builder: (context) => _buildBaseDialog(
        title: "----------- CREATE ITEM -----------",
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildInputRow("Name", nameController),
            _buildInputRow("Age", ageController),
            _buildInputRow("Email", emailController),
          ],
        ),
        onConfirm: () {
          setState(() {
            users.add({
              "id": (users.length + 1).toString().padLeft(2, '0'),
              "name": nameController.text,
              "age": ageController.text,
              "email": emailController.text,
            });
          });
          Navigator.pop(context);
        },
        confirmLabel: "[ Save ]",
      ),
    );
  }

  void _showUpdateDialog(Map<String, String> user, int index) {
    nameController.text = user['name']!;
    ageController.text = user['age']!;
    emailController.text = user['email']!;

    showDialog(
      context: context,
      builder: (context) => _buildBaseDialog(
        title: "----------- UPDATE ITEM -----------",
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("ID : ${user['id']}", style: const TextStyle(fontWeight: FontWeight.bold)),
            _buildInputRow("Name", nameController),
            _buildInputRow("Age", ageController),
            _buildInputRow("Email", emailController),
          ],
        ),
        onConfirm: () {
          setState(() {
            users[index] = {
              "id": user['id']!,
              "name": nameController.text,
              "age": ageController.text,
              "email": emailController.text,
            };
          });
          Navigator.pop(context);
        },
        confirmLabel: "[ Update ]",
      ),
    );
  }

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => _buildBaseDialog(
        title: "------- DELETE CONFIRMATION -------",
        content: Text("Are you sure you want to delete item ID: ${users[index]['id']} ?", textAlign: TextAlign.center),
        onConfirm: () {
          setState(() => users.removeAt(index));
          Navigator.pop(context);
        },
        confirmLabel: "[ Yes ]",
        cancelLabel: "[ No ]",
      ),
    );
  }

  Widget _buildBaseDialog({required String title, required Widget content, required VoidCallback onConfirm, String confirmLabel = "[ OK ]", String cancelLabel = "[ Cancel ]"}) {
    return AlertDialog(
      shape: const RoundedRectangleBorder(side: BorderSide(color: Colors.black)),
      title: Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
      content: content,
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton(onPressed: onConfirm, child: Text(confirmLabel, style: const TextStyle(color: Colors.black))),
            TextButton(onPressed: () => Navigator.pop(context), child: Text(cancelLabel, style: const TextStyle(color: Colors.black))),
          ],
        )
      ],
    );
  }

  Widget _buildInputRow(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 50, child: Text("$label :")),
          Expanded(child: TextField(controller: controller, decoration: const InputDecoration(isDense: true))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateDialog,
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(border: Border.all(color: Colors.black)),
                child: const Text('LIST MANAGEMENT SYSTEM', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 20),
              // Phần Table
              Table(
                border: TableBorder.all(color: Colors.black),
                columnWidths: const {0: FlexColumnWidth(1), 1: FlexColumnWidth(3), 2: FlexColumnWidth(1), 3: FlexColumnWidth(3), 4: FlexColumnWidth(2)},
                children: [
                  const TableRow(children: [
                    _Cell("ID", isHeader: true), _Cell("Name", isHeader: true), _Cell("Age", isHeader: true), _Cell("Email", isHeader: true), _Cell("Action", isHeader: true),
                  ]),
                  for (int i = 0; i < users.length; i++)
                    TableRow(children: [
                      _Cell(users[i]["id"]!), _Cell(users[i]["name"]!), _Cell(users[i]["age"]!), _Cell(users[i]["email"]!),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(icon: const Icon(Icons.edit, size: 16), onPressed: () => _showUpdateDialog(users[i], i)),
                          IconButton(icon: const Icon(Icons.delete, size: 16), onPressed: () => _showDeleteDialog(i)),
                        ],
                      )
                    ]),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  final String text; final bool isHeader;
  const _Cell(this.text, {this.isHeader = false});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.all(8.0), child: Text(text, style: TextStyle(fontWeight: isHeader ? FontWeight.bold : FontWeight.normal)));
}