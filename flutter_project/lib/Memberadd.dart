import 'package:flutter/material.dart';
import 'MemberAddForm.dart';
import 'Profilepage.dart';
import 'Favorite.dart';
import 'Login.dart';

import 'models/MemberModel.dart';
import 'models/UserModel.dart';
import 'database/DatabaseHelper.dart';

class Memberadd extends StatefulWidget {
  final UserModel? loggedInUser;
  const Memberadd({super.key, this.loggedInUser});

  @override
  State<Memberadd> createState() => MemberaddState();
}

class MemberaddState extends State<Memberadd> {
  int pageIndex = 0;
  TextEditingController searchController = TextEditingController();
  String selectedGender = 'All';

  final DatabaseHelper databaseHelper = DatabaseHelper();
  List<Member> memberList = [];
  UserModel? currentUser;

  @override
  void initState() {
    super.initState();
    currentUser = widget.loggedInUser ?? DatabaseHelper.currentUser;
    getMembersFromDb();

    searchController.addListener(() {
      setState(() {});
    });
  }

  Future<void> getMembersFromDb() async {
    final data = await databaseHelper.getMembers();
    setState(() {
      memberList = data;
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Logout"),
        content: Text("Are you sure you want to logout?"),
        actions: [
          ElevatedButton(
            onPressed: () {
              DatabaseHelper.currentUser = null;
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const Loginpage(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text(
              "Logout",
              style: TextStyle(color: Colors.white),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: pageIndex == 0
          ? AppBar(
              title: Text('Member List'),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              centerTitle: true,
              actions: [
                IconButton(
                  onPressed: () async {
                    var isAdded = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MemberAddForm()),
                    );
                    if (isAdded == true) {
                      getMembersFromDb();
                    }
                  },
                  icon: Icon(
                    Icons.add_circle,
                    color: Color(0xFFD81B60),
                    size: 30,
                  ),
                ),
                IconButton(
                  onPressed: showLogoutConfirmation,
                  icon: Icon(Icons.logout, color: Colors.black87, size: 28),
                ),
              ],
            )
          : (pageIndex == 2
                ? AppBar(
                    title: Text('Search Member'),
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    centerTitle: true,
                  )
                : (pageIndex == 3
                    ? AppBar(
                        title: Text('My Profile'),
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        centerTitle: true,
                        actions: [
                          IconButton(
                            onPressed: showLogoutConfirmation,
                            icon: Icon(Icons.logout, color: Colors.red, size: 28),
                          ),
                        ],
                      )
                    : null)),
      body: getpage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pageIndex,
        onTap: (index) {
          setState(() {
            pageIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.lightBlue,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget getpage() {
    if (pageIndex == 0) {
      return buildHome();
    } else if (pageIndex == 1) {
      return Favorite();
    } else if (pageIndex == 2) {
      return buildSearch();
    } else if (pageIndex == 3) {
      return buildUserProfile();
    } else {
      return Center(child: Text("Page Under Construction"));
    }
  }

  Widget buildHome() {
    List<Member> filteredList = [];

    for (var member in memberList) {
      bool genderMatch =
          selectedGender == 'All' || member.gender == selectedGender;
      if (genderMatch) {
        filteredList.add(member);
      }
    }

    return Column(
      children: [
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  selectedGender = 'All';
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedGender == 'All'
                    ? Colors.lightBlue
                    : Colors.white,
                foregroundColor: selectedGender == 'All'
                    ? Colors.white
                    : Colors.black,
              ),
              child: Text('All'),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  selectedGender = 'Male';
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedGender == 'Male'
                    ? Colors.lightBlue
                    : Colors.white,
                foregroundColor: selectedGender == 'Male'
                    ? Colors.white
                    : Colors.black,
              ),
              child: Text('Male'),
            ),
            SizedBox(width: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  selectedGender = 'Female';
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: selectedGender == 'Female'
                    ? Colors.lightBlue
                    : Colors.white,
                foregroundColor: selectedGender == 'Female'
                    ? Colors.white
                    : Colors.black,
              ),
              child: Text('Female'),
            ),
          ],
        ),
        SizedBox(height: 10),
        Expanded(
          child: filteredList.isEmpty
              ? Center(
                  child: Text(
                    "No Member Found",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    return buildMemberCard(filteredList[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget buildSearch() {
    String searchText = searchController.text.toLowerCase().trim();

    List<Member> searchList = [];
    for (var member in memberList) {
      if (searchText.isEmpty) {
        searchList.add(member);
      } else {
        bool searchMatch =
            member.name.toLowerCase().contains(searchText) ||
            member.email.toLowerCase().contains(searchText) ||
            member.phone.toLowerCase().contains(searchText) ||
            (member.city ?? '').toLowerCase().contains(searchText);
        if (searchMatch) {
          searchList.add(member);
        }
      }
    }

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(10),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'Search member...',
              prefixIcon: Icon(Icons.search),
              suffixIcon: searchController.text.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        searchController.clear();
                      },
                      icon: Icon(Icons.clear),
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.lightBlue, width: 2),
              ),
            ),
          ),
        ),
        Expanded(
          child: searchList.isEmpty
              ? Center(
                  child: Text(
                    "No Member Found",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: searchList.length,
                  itemBuilder: (context, index) {
                    return buildMemberCard(searchList[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget buildUserProfile() {
    final user = currentUser ?? DatabaseHelper.currentUser;

    if (user == null) {
      return Center(
        child: Text(
          "No User Profile Found",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(60),
              child: Image.asset(
                user.gender == 'Female'
                    ? 'assets/images/women image.jpg'
                    : 'assets/images/man image.jpg',
                height: 120,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            user.name,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            user.email,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          Divider(height: 30),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.person, color: Color(0xFFD81B60)),
                  title: Text("Full Name"),
                  subtitle: Text(user.name),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.email, color: Color(0xFFD81B60)),
                  title: Text("Email"),
                  subtitle: Text(user.email),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.phone, color: Color(0xFFD81B60)),
                  title: Text("Phone"),
                  subtitle: Text(user.phone),
                ),
                if ((user.dob ?? '').isNotEmpty) ...[
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.cake, color: Color(0xFFD81B60)),
                    title: Text("Date of Birth"),
                    subtitle: Text(user.dob!),
                  ),
                ],
                if ((user.gender ?? '').isNotEmpty) ...[
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.wc, color: Color(0xFFD81B60)),
                    title: Text("Gender"),
                    subtitle: Text(user.gender!),
                  ),
                ],
                if ((user.city ?? '').isNotEmpty || (user.state ?? '').isNotEmpty || (user.country ?? '').isNotEmpty) ...[
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.location_on, color: Color(0xFFD81B60)),
                    title: Text("Location"),
                    subtitle: Text(
                      [
                        if ((user.city ?? '').isNotEmpty) user.city,
                        if ((user.state ?? '').isNotEmpty) user.state,
                        if ((user.country ?? '').isNotEmpty) user.country,
                      ].join(", "),
                    ),
                  ),
                ],
                if ((user.hobbies ?? '').isNotEmpty) ...[
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.favorite, color: Color(0xFFD81B60)),
                    title: Text("Hobbies"),
                    subtitle: Text(user.hobbies!),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 25),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: showLogoutConfirmation,
              icon: Icon(Icons.logout, color: Colors.white),
              label: Text(
                "LOGOUT",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMemberCard(Member member) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    member.gender == "Male"
                        ? 'assets/images/man image.jpg'
                        : 'assets/images/women image.jpg',
                    height: 50,
                    width: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    member.name,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  constraints: BoxConstraints(),
                  padding: EdgeInsets.all(6),
                  onPressed: () async {
                    var updated = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Profilepage(member: member),
                      ),
                    );
                    if (updated == true) {
                      getMembersFromDb();
                    }
                  },
                  icon: Icon(Icons.edit, color: Colors.green),
                ),
                IconButton(
                  constraints: BoxConstraints(),
                  padding: EdgeInsets.all(6),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text("Delete Member"),
                        content: Text(
                          "Are you sure you want to delete this member?",
                        ),
                        actions: [
                          ElevatedButton(
                            onPressed: () async {
                              if (member.id != null) {
                                await databaseHelper.deleteMember(member.id!);
                                getMembersFromDb();
                              }
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            child: Text(
                              "Delete",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("No"),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
                IconButton(
                  constraints: BoxConstraints(),
                  padding: EdgeInsets.all(6),
                  onPressed: () async {
                    if (member.id != null) {
                      await databaseHelper.toggleFavorite(
                        member.id!,
                        member.isFavorite,
                      );
                      getMembersFromDb();
                    }
                  },
                  icon: Icon(
                    member.isFavorite == 1
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Color(0xFFD81B60),
                  ),
                ),
              ],
            ),
            Divider(height: 16),
            Text(
              "Gender: ${member.gender}  |  Phone: ${member.phone}",
              style: TextStyle(color: Colors.black87),
            ),
            SizedBox(height: 4),
            Text("DOB: ${member.dob}", style: TextStyle(color: Colors.black87)),
            SizedBox(height: 4),
            Text(
              "City: ${member.city ?? 'N/A'}, State: ${member.state ?? 'N/A'}, Country: ${member.country ?? 'N/A'}",
              style: TextStyle(color: Colors.black87),
            ),
            SizedBox(height: 4),
            Text(
              "Email: ${member.email}",
              style: TextStyle(color: Colors.black87),
            ),
            SizedBox(height: 4),
            Text(
              "Hobby: ${member.hobbies.isEmpty ? 'Not Selected' : member.hobbies}",
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'MemberAddForm.dart';
// import 'Profilepage.dart';
// import 'Favorite.dart';
//
// List<Map<String, dynamic>> globalMemberList = [
//   {
//     'Name': 'Jainish Patel',
//     'Gender': 'Male',
//     'Phone': '9876543210',
//     'DOB': '15/08/1995',
//     'Country': 'India',
//     'State': 'Gujarat',
//     'City': 'Ahmedabad',
//     'Hobby': ['Reading', 'Traveling'],
//     'isFavorite': false,
//     'Email': 'jainish@gmail.com',
//   },
//   {
//     'Name': 'Yashvi Patel',
//     'Gender': 'Female',
//     'Phone': '9123456789',
//     'DOB': '20/05/1998',
//     'Country': 'India',
//     'State': 'Gujarat',
//     'City': 'Surat',
//     'Hobby': ['Reading', 'Traveling'],
//     'isFavorite': true,
//     'Email': 'Yashvi@gmail.com',
//   },
// ];
//
// class Memberadd extends StatefulWidget {
//   const Memberadd({super.key});
//
//   @override
//   State<Memberadd> createState() => MemberaddState();
// }
//
// class MemberaddState extends State<Memberadd> {
//   int pageIndex = 0;
//   TextEditingController searchController = TextEditingController();
//   String selectedGender = 'All';
//
//   @override
//   void initState() {
//     super.initState();
//
//     searchController.addListener(() {
//       setState(() {});
//     });
//   }
//
//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: pageIndex == 0
//           ? AppBar(
//               title: Text('Member List'),
//               backgroundColor: Colors.white,
//               foregroundColor: Colors.black,
//               centerTitle: true,
//               actions: [
//                 IconButton(
//                   onPressed: () async {
//                     var data = await Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => MemberAddForm()),
//                     );
//                     if (data != null) {
//                       setState(() {
//                         data['isFavorite'] = false;
//                         globalMemberList.add(data);
//                       });
//                     }
//                   },
//                   icon: Icon(
//                     Icons.add_circle,
//                     color: Color(0xFFD81B60),
//                     size: 30,
//                   ),
//                 ),
//               ],
//             )
//           : null,
//       body: getpage(),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: pageIndex,
//         onTap: (index) {
//           setState(() {
//             pageIndex = index;
//           });
//         },
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: Colors.lightBlue,
//         unselectedItemColor: Colors.grey,
//         items: [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.favorite),
//             label: 'Favorite',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//       ),
//     );
//   }
//
//   Widget getpage() {
//     if (pageIndex == 0) {
//       return buildHome();
//     } else if (pageIndex == 1) {
//       return Favorite();
//     } else {
//       return Center(child: Text("Page Under Construction"));
//     }
//   }
//
//   Widget buildHome() {
//     String searchText = searchController.text.toLowerCase().trim();
//
//     List<int> filteredIndex = [];
//
//     for (int i = 0; i < globalMemberList.length; i++) {
//       var member = globalMemberList[i];
//
//       bool genderMatch =
//           selectedGender == 'All' ||
//           member['Gender'].toString() == selectedGender;
//
//       bool searchMatch = member.values.any((value) {
//         if (value is List) {
//           return value.join(" ").toLowerCase().contains(searchText);
//         }
//
//         return value.toString().toLowerCase().contains(searchText);
//       });
//
//       if (genderMatch && searchMatch) {
//         filteredIndex.add(i);
//       }
//     }
//
//     return Column(
//       children: [
//         Padding(
//           padding: EdgeInsets.all(10),
//           child: TextField(
//             controller: searchController,
//             decoration: InputDecoration(
//               hintText: 'Search member...',
//               prefixIcon: Icon(Icons.search),
//               suffixIcon: searchController.text.isNotEmpty
//                   ? IconButton(
//                       onPressed: () {
//                         searchController.clear();
//                       },
//                       icon: Icon(Icons.clear),
//                     )
//                   : null,
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide.none,
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide.none,
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(10),
//                 borderSide: BorderSide(color: Colors.lightBlue, width: 2),
//               ),
//             ),
//           ),
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   selectedGender = 'All';
//                 });
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: selectedGender == 'All'
//                     ? Colors.lightBlue
//                     : Colors.white,
//                 foregroundColor: selectedGender == 'All'
//                     ? Colors.white
//                     : Colors.black,
//               ),
//               child: Text('All'),
//             ),
//             SizedBox(width: 10),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   selectedGender = 'Male';
//                 });
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: selectedGender == 'Male'
//                     ? Colors.lightBlue
//                     : Colors.white,
//                 foregroundColor: selectedGender == 'Male'
//                     ? Colors.white
//                     : Colors.black,
//               ),
//               child: Text('Male'),
//             ),
//             SizedBox(width: 10),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   selectedGender = 'Female';
//                 });
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: selectedGender == 'Female'
//                     ? Colors.lightBlue
//                     : Colors.white,
//                 foregroundColor: selectedGender == 'Female'
//                     ? Colors.white
//                     : Colors.black,
//               ),
//               child: Text('Female'),
//             ),
//           ],
//         ),
//         SizedBox(height: 10),
//         Expanded(
//           child: filteredIndex.isEmpty
//               ? Center(
//                   child: Text(
//                     "No Member Found",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 )
//               : ListView.builder(
//                   itemCount: filteredIndex.length,
//                   itemBuilder: (context, index) {
//                     int memberIndex = filteredIndex[index];
//
//                     return ListTile(
//                       leading: Image.asset(
//                         globalMemberList[memberIndex]['Gender'] == "Male"
//                             ? 'assets/images/man image.jpg'
//                             : 'assets/images/women image.jpg',
//                         height: 70,
//                         width: 70,
//                       ),
//                       title: Row(
//                         children: [
//                           Text(
//                             "Name:",
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           SizedBox(width: 10),
//                           Text(globalMemberList[memberIndex]["Name"]),
//                         ],
//                       ),
//                       trailing: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           IconButton(
//                             onPressed: () async {
//                               var updateddata = await Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) {
//                                     return Profilepage(
//                                       member: globalMemberList[memberIndex],
//                                     );
//                                   },
//                                 ),
//                               );
//                               if (updateddata != null) {
//                                 setState(() {
//                                   globalMemberList[memberIndex] = updateddata;
//                                 });
//                               }
//                             },
//                             icon: Icon(Icons.edit, color: Colors.green),
//                           ),
//                           IconButton(
//                             onPressed: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (context) => AlertDialog(
//                                   title: Text("Delete Member"),
//                                   content: Text(
//                                     "Are you sure you want to delete this member?",
//                                   ),
//                                   actions: [
//                                     ElevatedButton(
//                                       onPressed: () {
//                                         setState(() {
//                                           globalMemberList.removeAt(
//                                             memberIndex,
//                                           );
//                                         });
//                                         Navigator.pop(context);
//                                       },
//                                       style: ElevatedButton.styleFrom(
//                                         backgroundColor: Colors.red,
//                                       ),
//                                       child: Text(
//                                         "Delete",
//                                         style: TextStyle(color: Colors.white),
//                                       ),
//                                     ),
//                                     TextButton(
//                                       onPressed: () {
//                                         Navigator.pop(context);
//                                       },
//                                       child: Text("No"),
//                                     ),
//                                   ],
//                                 ),
//                               );
//                             },
//                             icon: Icon(Icons.delete, color: Colors.red),
//                           ),
//                           IconButton(
//                             onPressed: () {
//                               setState(() {
//                                 globalMemberList[memberIndex]['isFavorite'] =
//                                     !(globalMemberList[memberIndex]['isFavorite'] ??
//                                         false);
//                               });
//                             },
//                             icon: Icon(
//                               globalMemberList[memberIndex]['isFavorite'] ==
//                                       true
//                                   ? Icons.favorite
//                                   : Icons.favorite_border,
//                               color: Color(0xFFD81B60),
//                             ),
//                           ),
//                         ],
//                       ),
//                       subtitle: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Text(
//                                 "Gender:",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(width: 10),
//                               Text(globalMemberList[memberIndex]["Gender"]),
//                               SizedBox(width: 10),
//                               Text(
//                                 "Phone Number:",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(width: 10),
//                               Text(globalMemberList[memberIndex]["Phone"]),
//                               SizedBox(width: 10),
//                               Text(
//                                 "DOB:",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(width: 10),
//                               Text(globalMemberList[memberIndex]["DOB"]),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Text(
//                                 "Country:",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(width: 10),
//                               Text(
//                                 globalMemberList[memberIndex]["Country"] ??
//                                     "N/A",
//                               ),
//                               SizedBox(width: 10),
//                               Text(
//                                 "State:",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(width: 10),
//                               Text(
//                                 globalMemberList[memberIndex]["State"] ?? "N/A",
//                               ),
//                               SizedBox(width: 10),
//                               Text(
//                                 "City:",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(width: 10),
//                               Text(
//                                 globalMemberList[memberIndex]["City"] ?? "N/A",
//                               ),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Text(
//                                 "Email:",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(width: 10),
//                               Text(globalMemberList[memberIndex]["Email"]),
//                             ],
//                           ),
//                           Row(
//                             children: <Widget>[
//                               Text(
//                                 "Hobby:",
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               SizedBox(width: 10),
//                               Text(
//                                 globalMemberList[memberIndex]["Hobby"] == null
//                                     ? (globalMemberList[memberIndex]["Hobbies"] ??
//                                           "Not Selected")
//                                     : globalMemberList[memberIndex]["Hobby"]
//                                           .join(", "),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//         ),
//       ],
//     );
//   }
// }
//
//
//
//
// //
// // import 'package:flutter/material.dart';
// // import 'MemberAddForm.dart';
// // import 'Profilepage.dart';
// // import 'Favorite.dart';
// //
// // List<Map<String, dynamic>> globalMemberList = [
// //   {
// //     'Name': 'Jainish Patel',
// //     'Gender': 'Male',
// //     'Phone': '9876543210',
// //     'DOB': '15/08/1995',
// //     'Country': 'India',
// //     'State': 'Gujarat',
// //     'City': 'Ahmedabad',
// //     'Hobby':['Reading','Traveling'],
// //     'isFavorite': false,
// //     'Email':'jainish@gmail.com'
// //   },
// //   {
// //     'Name': 'Yashvi Patel',
// //     'Gender': 'Female',
// //     'Phone': '9123456789',
// //     'DOB': '20/05/1998',
// //     'Country': 'India',
// //     'State': 'Gujarat',
// //     'City': 'Surat',
// //     'Hobby':['Reading','Traveling'],
// //     'isFavorite': true,
// //     'Email':'Yashvi@gmail.com',
// //   },
// // ];
// //
// // class Memberadd extends StatefulWidget {
// //   const Memberadd({super.key});
// //
// //   @override
// //   State<Memberadd> createState() => MemberaddState();
// // }
// //
// // class MemberaddState extends State<Memberadd> {
// //   int pageIndex = 0;
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.grey[100],
// //       appBar: pageIndex == 0
// //           ? AppBar(
// //         title: Text('Member List'),
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black,
// //         centerTitle: true,
// //         actions: [
// //           IconButton(
// //             onPressed: () async {
// //               var data = await Navigator.push(
// //                 context,
// //                 MaterialPageRoute(builder: (context) => MemberAddForm()),
// //               );
// //               if (data != null) {
// //                 setState(() {
// //                   data['isFavorite'] = false;
// //                   globalMemberList.add(data);
// //                 });
// //               }
// //             },
// //             icon: Icon(Icons.add_circle, color: Color(0xFFD81B60), size: 30),
// //           ),
// //         ],
// //       )
// //           : null,
// //       body: getpage(),
// //       bottomNavigationBar: BottomNavigationBar(
// //         currentIndex: pageIndex,
// //         onTap: (index) {
// //           setState(() {
// //             pageIndex = index;
// //           });
// //         },
// //         type: BottomNavigationBarType.fixed,
// //         selectedItemColor: Colors.lightBlue,
// //         unselectedItemColor: Colors.grey,
// //         items: [
// //           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
// //           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'),
// //           BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
// //           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget getpage() {
// //     if (pageIndex == 0) {
// //       return buildHome();
// //     } else if (pageIndex == 1) {
// //       return Favorite();
// //     } else {
// //       return Center(child: Text("Page Under Construction"));
// //     }
// //   }
// //
// //
// //   Widget buildHome(){
// //     return ListView.builder(
// //       itemCount: globalMemberList.length,
// //       itemBuilder: (context, index) {
// //         return ListTile(
// //           leading: Image.asset(globalMemberList[index]['Gender']=="Male"?'assets/images/man image.jpg':'assets/images/women image.jpg', height: 70, width: 70),
// //           title: Row(children: [Text("Name:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(globalMemberList[index]["Name"])],),
// //           trailing: Row(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               IconButton(onPressed: () async {
// //                 var updateddata= await Navigator.push(
// //                     context,
// //                     MaterialPageRoute(builder: (context) {
// //                       return Profilepage(member: globalMemberList[index],);
// //                     },)
// //                 );
// //                 if(updateddata!=null){
// //                   setState(() {
// //                     globalMemberList[index]=updateddata;
// //                   });
// //                 }
// //               }, icon: Icon(Icons.edit,color:Colors.green,)),
// //               IconButton(
// //                 onPressed: () {
// //                   showDialog(
// //                     context: context,
// //                     builder: (context) => AlertDialog(
// //                       title: Text("Delete Member"),
// //                       content: Text("Are you sure you want to delete this member?"),
// //                       actions: [
// //                         ElevatedButton(
// //                           onPressed: () {
// //                             setState(() {
// //                               globalMemberList.removeAt(index);
// //                             });
// //                             Navigator.pop(context);
// //                           },
// //                           child: Text("Delete",style: TextStyle(color: Colors.white),),
// //                           style: ElevatedButton.styleFrom(
// //                             backgroundColor: Colors.red,
// //                           ),
// //                         ),
// //                         TextButton(
// //                           onPressed: () {
// //                             Navigator.pop(context);
// //                           },
// //                           child: Text("No"),
// //                         ),
// //                       ],
// //                     ),
// //                   );
// //                 },
// //                 icon: Icon(Icons.delete, color: Colors.red),
// //               ),
// //               IconButton(onPressed: () {
// //                 setState(() {
// //                   globalMemberList[index]['isFavorite'] = !(globalMemberList[index]['isFavorite'] ?? false);
// //                 });
// //               },icon: Icon(globalMemberList[index]['isFavorite'] == true ? Icons.favorite : Icons.favorite_border, color: Color(0xFFD81B60)),)
// //             ],
// //           ),
// //           subtitle: Column(
// //             children: [
// //               Row(
// //                 children: [
// //                   Text("Gender:",style: TextStyle(fontWeight: FontWeight.bold)),
// //                   SizedBox(width: 10,),
// //                   Text(globalMemberList[index]["Gender"]),
// //                   SizedBox(width: 10,),
// //                   Text("Phone Number:",style: TextStyle(fontWeight: FontWeight.bold)),
// //                   SizedBox(width: 10,),
// //                   Text(globalMemberList[index]["Phone"]),
// //                   SizedBox(width: 10,),
// //                   Text("DOB:",style: TextStyle(fontWeight: FontWeight.bold)),
// //                   SizedBox(width: 10,),
// //                   Text(globalMemberList[index]["DOB"]),
// //                 ],
// //               ),
// //               Row(
// //                 children: [
// //                   Text("Country:", style: TextStyle(fontWeight: FontWeight.bold)),
// //                   SizedBox(width: 10),
// //                   Text(globalMemberList[index]["Country"] ?? "N/A"),
// //                   SizedBox(width: 10),
// //                   Text("State:", style: TextStyle(fontWeight: FontWeight.bold)),
// //                   SizedBox(width: 10),
// //                   Text(globalMemberList[index]["State"] ?? "N/A"),
// //                   SizedBox(width: 10),
// //                   Text("City:", style: TextStyle(fontWeight: FontWeight.bold)),
// //                   SizedBox(width: 10),
// //                   Text(globalMemberList[index]["City"] ?? "N/A"),
// //                 ],
// //               ),
// //               Row(
// //                 children: [
// //                   Text("Email:",style: TextStyle(fontWeight: FontWeight.bold)),
// //                   SizedBox(width: 10,),
// //                   Text(globalMemberList[index]["Email"]),
// //                 ],
// //               ),
// //               Row(
// //                 children: <Widget>[
// //                   Text("Hobby:", style: TextStyle(fontWeight: FontWeight.bold)),
// //                   SizedBox(width: 10),
// //                   Text(globalMemberList[index]["Hobby"] == null
// //                       ? (globalMemberList[index]["Hobbies"] ?? "Not Selected")
// //                       : globalMemberList[index]["Hobby"].join(", ")),
// //                 ],
// //               ),
// //
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }
// // }
