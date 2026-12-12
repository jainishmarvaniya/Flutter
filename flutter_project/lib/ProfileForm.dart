import 'package:flutter/material.dart';
import 'models/MemberModel.dart';
import 'models/CountryModel.dart';
import 'models/StateModel.dart';
import 'models/CityModel.dart';
import 'database/DatabaseHelper.dart';

class ProfileForm extends StatefulWidget {
  final Member member;
  const ProfileForm({super.key, required this.member});

  @override
  State<ProfileForm> createState() => ProfileFormState();
}

class ProfileFormState extends State<ProfileForm> {
  var formKey = GlobalKey<FormState>();
  var nameController = TextEditingController();
  var phoneController = TextEditingController();
  var dobController = TextEditingController();
  var emailController = TextEditingController();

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
    nameController.text = widget.member.name;
    phoneController.text = widget.member.phone;
    dobController.text = widget.member.dob;
    emailController.text = widget.member.email;

    for (var mHobby in widget.member.hobbies.split(',')) {
      String trimmed = mHobby.trim();
      if (trimmed.isNotEmpty) {
        var existing = hobbies.firstWhere(
          (h) => h['Hobby'].toString().toLowerCase() == trimmed.toLowerCase(),
          orElse: () => {},
        );
        if (existing.isNotEmpty) {
          existing['isSelected'] = true;
        } else {
          hobbies.add({'Hobby': trimmed, 'isSelected': true});
        }
      }
    }

    selectedCountry = widget.member.country;
    selectedState = widget.member.state;
    selectedCity = widget.member.city;
    selectedGender = widget.member.gender;

    initFormData();
  }

  Future<void> initFormData() async {
    final c = await databaseHelper.getCountries();
    if (!mounted) return;
    setState(() {
      countries = c;
    });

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

  Future<void> selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Profile"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Name", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
              SizedBox(height: 15),

              Text("Email", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(border: OutlineInputBorder()),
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
                      setState(() {
                        states = s;
                      });
                    }
                  }
                },
                decoration: InputDecoration(border: OutlineInputBorder()),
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
                decoration: InputDecoration(border: OutlineInputBorder()),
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
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
              SizedBox(height: 15),

              Text("Phone", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: phoneController,
                decoration: InputDecoration(border: OutlineInputBorder()),
              ),
              SizedBox(height: 15),

              Text("DOB", style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: dobController,
                readOnly: true,
                onTap: () => selectDate(context),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.calendar_today, color: Color(0xFFD81B60)),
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
                      String hobbiesStr = selectedHobbiesList.join(", ");

                      Member updatedMember = Member(
                        id: widget.member.id,
                        name: nameController.text,
                        email: emailController.text,
                        phone: phoneController.text,
                        dob: dobController.text,
                        country: selectedCountry,
                        state: selectedState,
                        city: selectedCity,
                        gender: selectedGender,
                        hobbies: hobbiesStr,
                        isFavorite: widget.member.isFavorite,
                      );

                      await databaseHelper.updateMember(updatedMember);

                      if (context.mounted) {
                        Navigator.pop(context, true);
                      }
                    }
                  },
                  child: Text("SAVE", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
