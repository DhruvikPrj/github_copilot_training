import 'package:flutter/material.dart';
import '../widgets/input.dart';
import '../widgets/button.dart';
import '../widgets/modal.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showModal = false;
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            AppInput(label: 'Name', controller: _nameController),
            const SizedBox(height: 20),
            AppButton(
              label: 'Submit',
              onPressed: () => setState(() => showModal = true),
            ),
            AppModal(
              isOpen: showModal,
              onClose: () => setState(() => showModal = false),
              child: const Text('Hello World!'),
            ),
          ],
        ),
      ),
    );
  }
}
