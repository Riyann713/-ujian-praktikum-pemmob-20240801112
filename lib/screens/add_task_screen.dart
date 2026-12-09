import 'package:flutter/material.dart';
import '../providers/app_provider.dart';
import '../models/task.dart';
import '../services/location_service.dart';

class AddTaskScreen extends StatefulWidget {
  final AppProvider provider;

  const AddTaskScreen({super.key, required this.provider});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();

  double? _latitude;
  double? _longitude;
  bool _isGettingLocation = false;
  String? _locationStatus;

  @override
  void initState() {
    super.initState();
    _titleController.text = 'Mengerjakan Praktikum Flutter - ${widget.provider.nim}';
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    setState(() {
      _isGettingLocation = true;
      _locationStatus = widget.provider.tr('loadingLocation');
    });

    final loc = await LocationService.getCurrentLocation();

    setState(() {
      _isGettingLocation = false;
      _latitude = loc.latitude;
      _longitude = loc.longitude;
      _locationStatus = loc.message;
    });
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      var title = _titleController.text.trim();

      if (!title.contains(widget.provider.nim)) {
        title = '$title - ${widget.provider.nim}';
      }

      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch,
        title: title,
        completed: false,
        latitude: _latitude ?? LocationService.defaultLat,
        longitude: _longitude ?? LocationService.defaultLng,
      );

      await widget.provider.addTask(newTask);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(widget.provider.tr('taskAddedSuccess'))),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.provider.tr('addTask')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.provider.tr('enterTask'),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: widget.provider.tr('enterTask'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.task),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return widget.provider.tr('enterTask');
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.my_location, color: Colors.indigo),
                          const SizedBox(width: 8),
                          Text(
                            widget.provider.tr('location'),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (_isGettingLocation)
                        const Row(
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                            SizedBox(width: 12),
                            Text('Mengambil lokasi LBS...'),
                          ],
                        )
                      else ...[
                        Text(
                          'Latitude: ${_latitude?.toStringAsFixed(4) ?? "-"}',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          'Longitude: ${_longitude?.toStringAsFixed(4) ?? "-"}',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        if (_locationStatus != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            _locationStatus!,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ],
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: _isGettingLocation ? null : _fetchLocation,
                          icon: const Icon(Icons.refresh),
                          label: Text(widget.provider.tr('getLocation')),
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: widget.provider.isLoading ? null : _submitForm,
                  icon: const Icon(Icons.save),
                  label: Text(
                    widget.provider.tr('saveTask'),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
