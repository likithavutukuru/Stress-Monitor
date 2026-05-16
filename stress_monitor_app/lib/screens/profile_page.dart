import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'home_page.dart';

class ProfilePage extends StatefulWidget {
  final int userId;

  ProfilePage({required this.userId});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  // 🔹 Controllers
  TextEditingController ageController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();

  // 🔹 Gender Dropdown (0 = Male, 1 = Female)
  int selectedGender = 0;

  bool isLoading = false;

  // ✅ LOAD PROFILE ON PAGE OPEN
  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  void loadProfile() async {
    var profile = await ApiService.getProfile(widget.userId);

    if (profile["age"] != null) {
      setState(() {
        ageController.text = profile["age"].toString();
        heightController.text = profile["height"].toString();
        weightController.text = profile["weight"].toString();
        selectedGender = profile["gender"] ?? 0;
      });
    }
  }

  // ✅ SAVE PROFILE
  void saveProfile() async {

    if (ageController.text.isEmpty ||
        heightController.text.isEmpty ||
        weightController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    var response = await ApiService.updateProfile(
      widget.userId,
      int.parse(ageController.text),
      selectedGender,
      double.parse(heightController.text),
      double.parse(weightController.text),
    );

    setState(() {
      isLoading = false;
    });

    if (response.containsKey("message")) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(userId: widget.userId),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving profile")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            buildField("Age", ageController),

            // ✅ Gender Dropdown
            Padding(
              padding: EdgeInsets.only(bottom: 15),
              child: DropdownButtonFormField<int>(
                value: selectedGender,
                decoration: InputDecoration(
                  labelText: "Gender",
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(value: 0, child: Text("Male")),
                  DropdownMenuItem(value: 1, child: Text("Female")),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedGender = value!;
                  });
                },
              ),
            ),

            buildField("Height (cm)", heightController),
            buildField("Weight (kg)", weightController),

            SizedBox(height: 20),

            isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: saveProfile,
                    child: Text("Save Profile"),
                  ),
          ],
        ),
      ),
    );
  }

  // ✅ Reusable Input Field
  Widget buildField(String label, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}