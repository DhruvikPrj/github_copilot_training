import 'package:flutter/material.dart';
import '../widgets/button.dart';
import '../widgets/modal.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  bool showReportModal = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            AppButton(
              label: 'Open Report',
              onPressed: () => setState(() => showReportModal = true),
            ),
            AppModal(
              isOpen: showReportModal,
              onClose: () => setState(() => showReportModal = false),
              child: const Text('Report Content'),
            ),
          ],
        ),
      ),
    );
  }
}
