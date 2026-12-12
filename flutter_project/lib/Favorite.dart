import 'package:flutter/material.dart';
import 'models/MemberModel.dart';
import 'database/DatabaseHelper.dart';

class Favorite extends StatefulWidget {
  const Favorite({super.key});

  @override
  State<Favorite> createState() => FavoriteState();
}

class FavoriteState extends State<Favorite> {
  final DatabaseHelper databaseHelper = DatabaseHelper();
  List<Member> favoriteList = [];

  @override
  void initState() {
    super.initState();
    getFavoriteMembers();
  }

  Future<void> getFavoriteMembers() async {
    final allMembers = await databaseHelper.getMembers();
    setState(() {
      favoriteList = allMembers
          .where((member) => member.isFavorite == 1)
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Favorite Members"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      body: favoriteList.isEmpty
          ? Center(
              child: Text(
                "No Favorite Members Found",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            )
          : ListView.builder(
              itemCount: favoriteList.length,
              itemBuilder: (context, index) {
                Member user = favoriteList[index];

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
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
                                user.gender == "Male"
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
                                user.name,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Divider(height: 16),
                        Text(
                          "Gender: ${user.gender}  |  Phone: ${user.phone}",
                          style: TextStyle(color: Colors.black87),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "DOB: ${user.dob}",
                          style: TextStyle(color: Colors.black87),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "City: ${user.city ?? 'N/A'}, State: ${user.state ?? 'N/A'}, Country: ${user.country ?? 'N/A'}",
                          style: TextStyle(color: Colors.black87),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Email: ${user.email}",
                          style: TextStyle(color: Colors.black87),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Hobby: ${user.hobbies.isEmpty ? 'Not Selected' : user.hobbies}",
                          style: TextStyle(
                            fontStyle: FontStyle.italic,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'Memberadd.dart';
//
// class Favorite extends StatefulWidget {
//   const Favorite({super.key});
//
//   @override
//   State<Favorite> createState() => FavoriteState();
// }
//
// class FavoriteState extends State<Favorite> {
//   @override
//   Widget build(BuildContext context) {
//     var favoriteList = memberList.where((member) => member['isFavorite'] == true).toList();
//
//     return Scaffold(a
//       appBar: AppBar(
//         title: Text("Favorite Members"),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         centerTitle: true,
//       ),
//       body: favoriteList.isEmpty
//           ? Center(child: Text("No Favorite Members"))
//           : ListView.builder(
//               itemCount: favoriteList.length,
//               itemBuilder: (context, index) {
//                 var user = favoriteList[index];
//                 return ListTile(
//                   leading: Image.asset(globalMemberList[index]['Gender']=="Male"?'assets/images/man image.jpg':'assets/images/women image.jpg', height: 70, width: 70),
//                   title: Row(children: [Text("Name:",style: TextStyle(fontWeight: FontWeight.bold),),SizedBox(width: 10,),Text(globalMemberList[index]["Name"])],),
//                   subtitle: Column(
//                     children: [
//                       Row(
//                         children: [
//                           Text("Gender:",style: TextStyle(fontWeight: FontWeight.bold)),
//                           SizedBox(width: 10,),
//                           Text(globalMemberList[index]["Gender"]),
//                           SizedBox(width: 10,),
//                           Text("Phone Number:",style: TextStyle(fontWeight: FontWeight.bold)),
//                           SizedBox(width: 10,),
//                           Text(globalMemberList[index]["Phone"]),
//                           SizedBox(width: 10,),
//                           Text("DOB:",style: TextStyle(fontWeight: FontWeight.bold)),
//                           SizedBox(width: 10,),
//                           Text(globalMemberList[index]["DOB"]),
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           Text("Country:", style: TextStyle(fontWeight: FontWeight.bold)),
//                           SizedBox(width: 10),
//                           Text(globalMemberList[index]["Country"] ?? "N/A"),
//                           SizedBox(width: 10),
//                           Text("State:", style: TextStyle(fontWeight: FontWeight.bold)),
//                           SizedBox(width: 10),
//                           Text(globalMemberList[index]["State"] ?? "N/A"),
//                           SizedBox(width: 10),
//                           Text("City:", style: TextStyle(fontWeight: FontWeight.bold)),
//                           SizedBox(width: 10),
//                           Text(globalMemberList[index]["City"] ?? "N/A"),
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           Text("Email:",style: TextStyle(fontWeight: FontWeight.bold)),
//                           SizedBox(width: 10,),
//                           Text(globalMemberList[index]["Email"]),
//                         ],
//                       ),
//                       Row(
//                         children: <Widget>[
//                           Text("Hobby:", style: TextStyle(fontWeight: FontWeight.bold)),
//                           SizedBox(width: 10),
//                           Text(globalMemberList[index]["Hobby"] == null
//                               ? (globalMemberList[index]["Hobbies"] ?? "Not Selected")
//                               : globalMemberList[index]["Hobby"].join(", ")),
//                         ],
//                       ),
//
//                     ],
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }
