import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lab_provider.dart';
import '../utils/formatters.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final lab = context.watch<LabProvider>();
    final filtered = lab.records
        .where((r) =>
            r.parameter.toLowerCase().contains(_query.toLowerCase()) ||
            r.shift.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Data Lab')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Cari parameter atau shift...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('Tidak ada data'))
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (ctx, i) {
                      final r = filtered[i];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: r.value > 95
                                ? Colors.red.shade100
                                : Colors.blue.shade100,
                            child: Icon(
                              Icons.science,
                              color: r.value > 95 ? Colors.red : Colors.blue,
                            ),
                          ),
                          title: Text('${r.parameter} — ${Formatters.number(r.value)}'),
                          subtitle: Text(
                            '${r.shift} • ${Formatters.dateTime(r.createdAt)}\n'
                            'Operator: ${r.operator}',
                          ),
                          isThreeLine: true,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}