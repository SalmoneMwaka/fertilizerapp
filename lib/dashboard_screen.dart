import 'package:flutter/material.dart';
import 'result_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _farmSizeController = TextEditingController();

  // Dropdown selections
  String? _selectedCrop;
  String? _selectedSoil;
  String? _previousCrop;
  String? _rainfall;

  final List<String> crops = ['Maize', 'Wheat', 'Rice', 'Beans'];
  final List<String> soils = ['Loamy', 'Sandy', 'Clay', 'Silty'];
  final List<String> previousCrops = ['None', 'Maize', 'Wheat', 'Beans'];
  final List<String> rainfallLevels = ['Low', 'Medium', 'High'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Enter your farm details",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Crop Type
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Crop Type",
                  border: OutlineInputBorder(),
                ),
                value: _selectedCrop,
                items: crops
                    .map((crop) => DropdownMenuItem(
                          value: crop,
                          child: Text(crop),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedCrop = val;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a crop" : null,
              ),
              const SizedBox(height: 16),

              // Soil Type
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Soil Type",
                  border: OutlineInputBorder(),
                ),
                value: _selectedSoil,
                items: soils
                    .map((soil) => DropdownMenuItem(
                          value: soil,
                          child: Text(soil),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedSoil = val;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select soil type" : null,
              ),
              const SizedBox(height: 16),

              // Farm Size
              TextFormField(
                controller: _farmSizeController,
                decoration: const InputDecoration(
                  labelText: "Farm Size (acres)",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter farm size";
                  }
                  if (double.tryParse(value) == null) {
                    return "Enter a valid number";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Previous Crop
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Previous Crop",
                  border: OutlineInputBorder(),
                ),
                value: _previousCrop,
                items: previousCrops
                    .map((crop) => DropdownMenuItem(
                          value: crop,
                          child: Text(crop),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _previousCrop = val;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select previous crop" : null,
              ),
              const SizedBox(height: 16),

              // Rainfall Level
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Rainfall Level",
                  border: OutlineInputBorder(),
                ),
                value: _rainfall,
                items: rainfallLevels
                    .map((level) => DropdownMenuItem(
                          value: level,
                          child: Text(level),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _rainfall = val;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select rainfall level" : null,
              ),
              const SizedBox(height: 24),

              // Submit button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Navigate to ResultScreen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(
                            crop: _selectedCrop!,
                            soil: _selectedSoil!,
                            farmSize: _farmSizeController.text,
                            previousCrop: _previousCrop!,
                            rainfall: _rainfall!,
                          ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text("Get Fertilizer Recommendation"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}