import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'models/MemberModel.dart';
import 'models/CountryModel.dart';
import 'models/StateModel.dart';
import 'models/CityModel.dart';
import 'database/DatabaseHelper.dart';

class MemberAddForm extends StatefulWidget {
  final Member? member;
  const MemberAddForm({super.key, this.member});

  @override
  State<MemberAddForm> createState() => MemberAddFormState();
}

class MemberAddFormState extends State<MemberAddForm> {
  var formKey = GlobalKey<FormState>();

  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var dobController = TextEditingController();

  String? selectedCountry;
  String? selectedState;
  String? selectedCity;
  String selectedGender = 'Male';

  List<Country> countries = [];
  List<StateModel> states = [];
  List<City> cities = [];

  List<Map<String, dynamic>> hobbies = [
    {'Hobby': 'Cricket', 'isSelected': false},
    {'Hobby': 'Singing', 'isSelected': false},
    {'Hobby': 'Traveling', 'isSelected': false},
    {'Hobby': 'Reading', 'isSelected': false},
    {'Hobby': 'Cooking', 'isSelected': false},
  ];

  final DatabaseHelper databaseHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    initFormData();
  }

  Future<void> initFormData() async {
    final c = await databaseHelper.getCountries();
    if (!mounted) return;
    setState(() {
      countries = c;
    });

    if (widget.member != null) {
      nameController.text = widget.member!.name;
      emailController.text = widget.member!.email;
      phoneController.text = widget.member!.phone;
      dobController.text = widget.member!.dob;
      selectedCountry = widget.member!.country;
      selectedState = widget.member!.state;
      selectedCity = widget.member!.city;
      selectedGender = widget.member!.gender;

      List<String> savedHobbies = widget.member!.hobbies.split(', ');
      for (var h in hobbies) {
        if (savedHobbies.contains(h['Hobby'])) {
          h['isSelected'] = true;
        }
      }

      if (selectedCountry != null) {
        var cObj = countries.firstWhere(
          (item) => item.name == selectedCountry,
          orElse: () => Country(name: ''),
        );
        if (cObj.id != null) {
          final s = await databaseHelper.getStatesByCountry(cObj.id!);
          if (!mounted) return;
          setState(() {
            states = s;
          });

          if (selectedState != null) {
            var sObj = states.firstWhere(
              (item) => item.name == selectedState,
              orElse: () => StateModel(countryId: 0, name: ''),
            );
            if (sObj.id != null) {
              final ci = await databaseHelper.getCitiesByState(sObj.id!);
              if (!mounted) return;
              setState(() {
                cities = ci;
              });
            }
          }
        }
      }
    }
  }

  Future<void> selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        dobController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.member == null ? "Member Registration" : "Edit Member"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Full Name", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please Enter Name";
                  }
                  if (value.length < 5) {
                    return "Minimum 5 char Required";
                  }
                  if (RegExp(r"[0-9~!@#$%^&*?><]").hasMatch(value)) {
                    return "Digit and Special Characters not allowed";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person, color: Color(0xFFD81B60)),
                  hintText: "Enter a Name",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              Text("Email Address", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please Enter Email";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email, color: Color(0xFFD81B60)),
                  hintText: "Enter a Email",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              Text("Country", style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField<String>(
                value: countries.any((c) => c.name == selectedCountry) ? selectedCountry : null,
                hint: Text("Select Country"),
                items: countries.map((c) => DropdownMenuItem(value: c.name, child: Text(c.name))).toList(),
                onChanged: (val) async {
                  setState(() {
                    selectedCountry = val;
                    selectedState = null;
                    selectedCity = null;
                    states = [];
                    cities = [];
                  });
                  if (val != null) {
                    var cObj = countries.firstWhere((c) => c.name == val);
                    if (cObj.id != null) {
                      final s = await databaseHelper.getStatesByCountry(cObj.id!);
                      if (!mounted) return;
                      setState(() {
                        states = s;
                      });
                    }
                  }
                },
                validator: (value) => value == null ? "Please Select Country" : null,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.public, color: Color(0xFFD81B60)),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              Text("State", style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField<String>(
                value: states.any((s) => s.name == selectedState) ? selectedState : null,
                hint: Text(selectedCountry == null ? "Select Country First" : "Select State"),
                items: states.map((s) => DropdownMenuItem(value: s.name, child: Text(s.name))).toList(),
                onChanged: selectedCountry == null
                    ? null
                    : (val) async {
                        setState(() {
                          selectedState = val;
                          selectedCity = null;
                          cities = [];
                        });
                        if (val != null) {
                          var sObj = states.firstWhere((s) => s.name == val);
                          if (sObj.id != null) {
                            final ci = await databaseHelper.getCitiesByState(sObj.id!);
                            setState(() {
                              cities = ci;
                            });
                          }
                        }
                      },
                validator: (value) => value == null ? "Please Select State" : null,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.map, color: Color(0xFFD81B60)),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              Text("City", style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField<String>(
                value: cities.any((ci) => ci.name == selectedCity) ? selectedCity : null,
                hint: Text(selectedState == null ? "Select State First" : "Select City"),
                items: cities.map((ci) => DropdownMenuItem(value: ci.name, child: Text(ci.name))).toList(),
                onChanged: selectedState == null
                    ? null
                    : (val) {
                        setState(() {
                          selectedCity = val;
                        });
                      },
                validator: (value) => value == null ? "Please Select City" : null,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.location_city, color: Color(0xFFD81B60)),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              Text("Mobile Number", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                controller: phoneController,
                keyboardType: TextInputType.phone,
                validator: (value) => value == null || value.isEmpty ? "Please Enter Mobile Number" : null,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.phone, color: Color(0xFFD81B60)),
                  hintText: "Enter Mobile Number",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              Text("Date of Birth", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: dobController,
                readOnly: true,
                onTap: () => selectDate(context),
                validator: (value) => value == null || value.isEmpty ? "Please Select Date" : null,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.calendar_today, color: Color(0xFFD81B60)),
                  hintText: "Select Date",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),

              Text("Gender", style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      value: 'Male',
                      groupValue: selectedGender,
                      title: Text("Male"),
                      onChanged: (v) => setState(() => selectedGender = v ?? 'Male'),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      value: 'Female',
                      groupValue: selectedGender,
                      title: Text("Female"),
                      onChanged: (v) => setState(() => selectedGender = v ?? 'Female'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),

              Text("Hobbies", style: TextStyle(fontWeight: FontWeight.bold)),
              Column(
                children: hobbies.map((h) {
                  return CheckboxListTile(
                    value: h['isSelected'],
                    title: Text(h['Hobby']),
                    activeColor: Color(0xFFD81B60),
                    onChanged: (val) {
                      setState(() {
                        h['isSelected'] = val;
                      });
                    },
                  );
                }).toList(),
              ),
              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFD81B60)),
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      List<String> selectedHobbiesList = [];
                      for (var h in hobbies) {
                        if (h['isSelected'] == true) {
                          selectedHobbiesList.add(h['Hobby']);
                        }
                      }

                      Member formMember = Member(
                        id: widget.member?.id,
                        name: nameController.text,
                        email: emailController.text,
                        phone: phoneController.text,
                        dob: dobController.text,
                        country: selectedCountry,
                        state: selectedState,
                        city: selectedCity,
                        gender: selectedGender,
                        hobbies: selectedHobbiesList.join(', '),
                        isFavorite: widget.member?.isFavorite ?? 0,
                      );

                      if (widget.member == null) {
                        await databaseHelper.insertMember(formMember);
                      } else {
                        await databaseHelper.updateMember(formMember);
                      }

                      if (!mounted) return;
                      Navigator.pop(context, true);
                    }
                  },
                  child: Text(widget.member == null ? "SUBMIT" : "UPDATE", style: TextStyle(color: Colors.white)),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
