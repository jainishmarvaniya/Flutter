import 'package:flutter/material.dart';

//region DEPARTMENT SCREEN

//region MASTER CLASS
class DepartmentScreen extends StatefulWidget {
  const DepartmentScreen({super.key});

  @override
  State<DepartmentScreen> createState() =>
      _DepartmentScreenState();
}
//endregion

//region SLAVE CLASS
class _DepartmentScreenState
    extends State<DepartmentScreen> {
  //region GLOBAL VARIABLES 10.0.0
  List<String> departments = [
    "Computer",
    "IT",
    "Civil",
    "Mechanical",
  ];

  List<Map<String, dynamic>> hobbies = [
    {'Hobby': 'Cricket', 'isSelected': false},
    {'Hobby': 'Singing', 'isSelected': false},
    {'Hobby': 'FootBall', 'isSelected': false},
    {'Hobby': 'Traveling', 'isSelected': false},
    {'Hobby': 'Reading', 'isSelected': false},
    {'Hobby': 'Gaming', 'isSelected': false},
    {'Hobby': 'Music', 'isSelected': false},
    {'Hobby': 'Cooking', 'isSelected': false},
  ];

  List<Map<String, dynamic>> studentList = [];

  String? selectedDepartment;
  String? selectedGender = 'Male';

  bool isListScreen = false;

  var nameController = TextEditingController();

  //endregion

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Registration'),
        actions: [
          isListScreen
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      isListScreen = !isListScreen;
                    });
                  },
                  icon: Icon(Icons.add),
                )
              : SizedBox(),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: isListScreen
            ? ListView.builder(
                itemCount: studentList.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(
                      studentList[index]['Gender'] == 'Male'
                          ? Icons.male
                          : Icons.female,
                      color:
                          studentList[index]['Gender'] ==
                              'Male'
                          ? Colors.blue
                          : Colors.pink,
                      size: 50,
                    ),
                    title: Text(
                      studentList[index]['StudentName']
                          .toString(),
                      style: TextStyle(fontSize: 50),
                    ),
                    subtitle: Text(
                      studentList[index]['Department']
                          .toString(),
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey,
                      ),
                    ),
                  );
                },
              )
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    getHeaderText('Student Name'),
                    TextFormField(
                      controller: nameController,
                      decoration: InputDecoration(
                        hintText: 'Enter Name',
                        labelText: 'Enter Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Department',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 2,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(
                          5,
                        ),
                      ),
                      child: DropdownButton(
                        isExpanded: true,
                        underline: SizedBox(),
                        value: selectedDepartment,
                        hint: Text('Select Department'),
                        items: departments.map((e) {
                          return DropdownMenuItem(
                            child: Text(e.toString()),
                            value: e,
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedDepartment = value;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Gender',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    RadioGroup(
                      groupValue: selectedGender,
                      onChanged: (value) {
                        setState(() {
                          selectedGender = value;
                        });
                      },
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: RadioListTile(
                              value: 'Male',
                              title: Text('Male'),
                            ),
                          ),
                          Expanded(
                            child: RadioListTile(
                              value: 'Female',
                              title: Text('Female'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Select Hobbies',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: hobbies.map((e) {
                        return CheckboxListTile(
                          value: e['isSelected'],
                          title: Text(e['Hobby']),
                          onChanged: (value) {
                            setState(() {
                              e['isSelected'] = value;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          Map<String, dynamic> map = {};
                          map['StudentName'] =
                              nameController.text
                                  .toString();
                          map['Department'] =
                              selectedDepartment;
                          map['Gender'] = selectedGender;
                          map['SelectedHobbies'] =
                              getSelectedHobbies();
                          studentList.add(map);
                          resetForm();
                          setState(() {
                            isListScreen = !isListScreen;
                          });
                        },
                        child: Text(
                          'Submit',
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  List<Map<String, dynamic>> getSelectedHobbies() {
    List<Map<String, dynamic>> selectedHobbyList = [];
    hobbies.forEach((element) {
      if (element['isSelected']) {
        selectedHobbyList.add(element);
      }
    });
    return selectedHobbyList;
  }

  void resetForm() {
    nameController.text = '';
    selectedDepartment = null;
    selectedGender = 'Male';
    for (int i = 0; i < hobbies.length; i++) {
      hobbies[i]['isSelected'] = false;
    }
  }

  Text getHeaderText(text) {
    return Text(
      text,
      style: TextStyle(fontWeight: FontWeight.bold),
    );
  }
}

//endregion
//endregion
