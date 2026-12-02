import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/lab_record.dart';
import '../providers/auth_provider.dart';
import '../providers/lab_provider.dart';
import '../utils/formatters.dart';

class InputDataScreen extends StatefulWidget {
  const InputDataScreen({super.key});

  @override
  State<InputDataScreen> createState() => _InputDataScreenState();
}

class _InputDataScreenState extends State<InputDataScreen> {
  final _formKey = GlobalKey<FormState>();
  final _valueCtrl = TextEditingController();
  String _parameter = 'pH';
  String _shift = 'Shift A';
  bool _saving = false;

  final _params = ['pH', 'Turbidity', 'Temperature', 'Viscosity'];
  final _shifts = ['Shift A', 'Shift B', 'Shift C'];

  @override
  void dispose() {
    _valueCtrl.dispose();
    super.dispose();
  }

  Future<void> _confirmAndSave() async {
    if (!_formKey.currentState!.validate()) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Simpan'),
        content: Text(
          'Simpan data berikut?\n\n'
          'Parameter: $_parameter\n'
          'Nilai: ${_valueCtrl.text}\n'
          'Shift: $_shift',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 600));

    final lab = context.read<LabProvider>();
    final auth = context.read<AuthProvider>();
    await lab.addRecord(LabRecord(
      id: 'REC-${DateTime.now().millisecondsSinceEpoch}',
      parameter: _parameter,
      value: double.parse(_valueCtrl.text.replaceAll(',', '.')),
      shift: _shift,
      createdAt: DateTime.now(),
      operator: auth.username ?? 'Unknown',
    ));

    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Data berhasil disimpan!'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Data Lab')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _parameter,
                decoration: const InputDecoration(
                  labelText: 'Parameter Lab',
                  prefixIcon: Icon(Icons.science),
                ),
                items: _params
                    .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                    .toList(),
                onChanged: (v) => setState(() => _parameter = v ?? 'pH'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _valueCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Nilai (desimal / integer)',
                  prefixIcon: Icon(Icons.numbers),
                  hintText: 'Contoh: 92.75',
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Nilai tidak boleh kosong';
                  }
                  final parsed = double.tryParse(v.replaceAll(',', '.'));
                  if (parsed == null) return 'Format angka tidak valid';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _shift,
                decoration: const InputDecoration(
                  labelText: 'Shift',
                  prefixIcon: Icon(Icons.access_time),
                ),
                items: _shifts
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _shift = v ?? 'Shift A'),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: _saving
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('SIMPAN DATA'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: _saving ? null : _confirmAndSave,
              ),
              const SizedBox(height: 8),
              Text(
                'Terakhir diinput: ${Formatters.dateTime(DateTime.now())}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}