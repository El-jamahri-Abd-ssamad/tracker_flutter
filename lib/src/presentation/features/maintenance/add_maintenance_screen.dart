import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../vehicles/vehicle_controller.dart';
import 'maintenance_controller.dart';

class AddMaintenanceEntryScreen extends ConsumerStatefulWidget {
  final String? vehicleId;
  const AddMaintenanceEntryScreen({super.key, this.vehicleId});

  @override
  ConsumerState<AddMaintenanceEntryScreen> createState() => _AddMaintenanceEntryScreenState();
}

class _AddMaintenanceEntryScreenState extends ConsumerState<AddMaintenanceEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  late String? _selectedVehicleId;
  String? _selectedCategoryId;
  final _descriptionController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _selectedVehicleId = widget.vehicleId;
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_formKey.currentState!.validate() && _selectedVehicleId != null && _selectedCategoryId != null) {
      await ref.read(maintenanceControllerProvider.notifier).addMaintenanceEntry(
            vehicleId: _selectedVehicleId!,
            date: _selectedDate,
            description: _descriptionController.text,
            amount: double.parse(_amountController.text),
            categoryId: _selectedCategoryId!,
          );
      if (mounted) context.pop();
    } else if (_selectedVehicleId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a vehicle')));
    } else if (_selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a category')));
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _showAddCategoryDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Category'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Category name (e.g. Oil Change)'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                ref.read(maintenanceControllerProvider.notifier).addCategory(controller.text);
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vehiclesAsync = ref.watch(vehiclesListProvider);
    final categoriesAsync = ref.watch(maintenanceCategoriesProvider);
    final state = ref.watch(maintenanceControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Maintenance')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              vehiclesAsync.when(
                data: (vehicles) => DropdownButtonFormField<String>(
                  value: _selectedVehicleId,
                  decoration: const InputDecoration(labelText: 'Select Vehicle'),
                  items: vehicles.map((v) => DropdownMenuItem(value: v.id, child: Text(v.name))).toList(),
                  onChanged: (val) => setState(() => _selectedVehicleId = val),
                  validator: (val) => val == null ? 'Required' : null,
                ),
                loading: () => const CircularProgressIndicator(),
                error: (_, __) => const Text('Error loading vehicles'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: categoriesAsync.when(
                      data: (categories) => DropdownButtonFormField<String>(
                        value: _selectedCategoryId,
                        decoration: const InputDecoration(labelText: 'Category'),
                        items: categories.map((c) => DropdownMenuItem(value: c.id, child: Text(c.name))).toList(),
                        onChanged: (val) => setState(() => _selectedCategoryId = val),
                        validator: (val) => val == null ? 'Required' : null,
                      ),
                      loading: () => const CircularProgressIndicator(),
                      error: (_, __) => const Text('Error'),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: _showAddCategoryDialog,
                    tooltip: 'Add new category',
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListTile(
                title: Text('Date: ${DateFormat('yyyy-MM-dd').format(_selectedDate)}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (val) => val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(labelText: 'Amount', suffixText: 'DH'),
                keyboardType: TextInputType.number,
                validator: (val) => val == null || double.tryParse(val) == null ? 'Invalid' : null,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: state.isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: state.isLoading ? const CircularProgressIndicator() : const Text('Save Maintenance'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
