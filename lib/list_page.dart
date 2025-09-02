import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  List<dynamic> _customers = [];

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('customers');
    setState(() {
      _customers = data != null ? jsonDecode(data) : [];
    });
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _showDetails(Map<String, dynamic> customer) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(customer['customerName']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildRow("เบอร์โทร", customer['phone']),
            _buildRow("อีเมล", customer['email']),
            _buildRow("ที่อยู่", customer['address']),
          ],
        ),
        actions: [
          TextButton(
            child: const Text("ปิด"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String key, String value) {
    return Row(
      children: [
        Text("$key: ", style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(child: Text(value)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("รายชื่อลูกค้า")),
      body: ListView.builder(
        itemCount: _customers.length,
        itemBuilder: (context, index) {
          final customer = _customers[index];
          return ListTile(
            title: Text(customer['customerName']),
            subtitle: Text(customer['phone']),
            onTap: () => _showDetails(Map<String, dynamic>.from(customer)),
          );
        },
      ),
    );
  }
}
