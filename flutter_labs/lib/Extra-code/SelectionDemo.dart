import 'package:flutter/material.dart';

class Selection extends StatefulWidget {
  const Selection({super.key});

  @override
  State<Selection> createState() => _SelectionState();
}

class _SelectionState extends State<Selection> {
  String selectedGender = "Male";

  bool cricket = false;
  bool hockey = false;
  bool football = false;
  bool tennis = false;

  List<String> cities = ["Rajkot", "Morbi", "Ahmedabad", "Surat", "Vadodara"];
  String? selectedCity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Practice"), backgroundColor: Colors.blue),
      body: Column(
        children: [
          //region RADIO BUTTON
          Text(
            "Select Gender",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          RadioGroup(
            groupValue: selectedGender,
            onChanged: (value) {
              setState(() {
                selectedGender = value!;
              });
            },
            child: Column(
              children: [
                RadioListTile(value: "Male", title: Text("Male")),
                RadioListTile(value: "Female", title: Text("Female")),
              ],
            ),
          ),

          Text(
            "Selected Gender : $selectedGender",
            style: TextStyle(fontSize: 18),
          ),

          Divider(thickness: 2),

          //endregion

          //region CHECKBOX
          Text(
            "Select Sports",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          CheckboxListTile(
            value: cricket,
            title: Text("Cricket"),
            onChanged: (value) {
              setState(() {
                cricket = value!;
              });
            },
          ),

          CheckboxListTile(
            value: hockey,
            title: Text("Hockey"),
            onChanged: (value) {
              setState(() {
                hockey = value!;
              });
            },
          ),

          CheckboxListTile(
            value: football,
            title: Text("Football"),
            onChanged: (value) {
              setState(() {
                football = value!;
              });
            },
          ),

          CheckboxListTile(
            value: tennis,
            title: Text("Tennis"),
            onChanged: (value) {
              setState(() {
                tennis = value!;
              });
            },
          ),

          Text(
            "Selected Sports",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),

          Text(
            "${cricket ? "Cricket " : ""}"
            "${hockey ? "Hockey " : ""}"
            "${football ? "Football " : ""}"
            "${tennis ? "Tennis" : ""}",
          ),

          Divider(thickness: 2),

          //endregion

          //region DROPDOWN
          Text(
            "Select City",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          DropdownButton(
            value: selectedCity,
            hint: Text("Select City"),
            isExpanded: true,

            items: cities.map((city) {
              return DropdownMenuItem(value: city, child: Text(city));
            }).toList(),

            onChanged: (value) {
              setState(() {
                selectedCity = value;
              });
            },
          ),

          SizedBox(height: 10),

          Text(
            "Selected City : ${selectedCity ?? "None"}",
            style: TextStyle(fontSize: 18),
          ),

          Divider(thickness: 2),

          //endregion
        ],
      ),
    );
  }
}
