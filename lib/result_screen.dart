import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String crop;
  final String soil;
  final String farmSize;
  final String previousCrop;
  final String rainfall;

  const ResultScreen({
    super.key,
    required this.crop,
    required this.soil,
    required this.farmSize,
    required this.previousCrop,
    required this.rainfall,
  });

  // Simple fertilizer recommendation logic (can be expanded)
  Map<String, String> getRecommendation() {
    String fertilizer = "NPK 23:23:0";
    String amount = "50kg per acre";
    String applicationTime = "2 weeks after planting";
    String advice = "Ensure soil is well prepared before planting.";

    // Example logic: adjust fertilizer based on soil type
    if (soil == "Sandy") {
      fertilizer = "NPK 20:20:0";
      amount = "60kg per acre";
      applicationTime = "1 week after planting";
      advice = "Sandy soil needs more frequent irrigation.";
    } else if (soil == "Clay") {
      fertilizer = "NPK 25:10:5";
      amount = "45kg per acre";
      applicationTime = "3 weeks after planting";
      advice = "Ensure proper drainage to prevent waterlogging.";
    }

    return {
      "fertilizer": fertilizer,
      "amount": amount,
      "applicationTime": applicationTime,
      "advice": advice,
    };
  }

  @override
  Widget build(BuildContext context) {
    final recommendation = getRecommendation();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Fertilizer Recommendation"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Farm Details",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Crop: $crop"),
            Text("Soil: $soil"),
            Text("Farm Size: $farmSize acres"),
            Text("Previous Crop: $previousCrop"),
            Text("Rainfall: $rainfall"),
            const Divider(height: 32, thickness: 2),

            const Text(
              "Recommendation",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Recommended Fertilizer: ${recommendation['fertilizer']}"),
            Text("Amount: ${recommendation['amount']}"),
            Text("Application Time: ${recommendation['applicationTime']}"),
            const SizedBox(height: 8),
            Text("Advice: ${recommendation['advice']}"),

            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Back to dashboard
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                child: const Text("Back to Dashboard"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}