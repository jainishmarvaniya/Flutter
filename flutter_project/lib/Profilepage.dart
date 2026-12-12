import 'package:flutter/material.dart';
import 'ProfileForm.dart';
import 'models/MemberModel.dart';

class Profilepage extends StatefulWidget {
  final Member member;
  const Profilepage({super.key, required this.member});

  @override
  State<Profilepage> createState() => ProfilepageState();
}

class ProfilepageState extends State<Profilepage> {
  late Member currentMember;

  @override
  void initState() {
    super.initState();
    currentMember = widget.member;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Details"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              var updated = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfileForm(member: currentMember),
                ),
              );
              if (updated == true) {
                if (mounted) Navigator.pop(context, true);
              }
            },
            icon: Icon(Icons.edit, color: Colors.blue),
          ),
        ],
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Center(
              child: Image.asset(
                currentMember.gender == 'Male'
                    ? 'assets/images/man image.jpg'
                    : 'assets/images/women image.jpg',
                height: 120,
                width: 120,
              ),
            ),
            SizedBox(height: 20),
            Text("Name", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(currentMember.name, style: TextStyle(fontSize: 24)),
            Divider(),
            ListTile(
              leading: Icon(Icons.public, color: Color(0xFFD81B60)),
              title: Text("Country"),
              subtitle: Text(currentMember.country ?? "N/A"),
            ),
            ListTile(
              leading: Icon(Icons.map, color: Color(0xFFD81B60)),
              title: Text("State"),
              subtitle: Text(currentMember.state ?? "N/A"),
            ),
            ListTile(
              leading: Icon(Icons.location_city, color: Color(0xFFD81B60)),
              title: Text("City"),
              subtitle: Text(currentMember.city ?? "N/A"),
            ),
            ListTile(
              leading: Icon(Icons.phone, color: Color(0xFFD81B60)),
              title: Text("Phone"),
              subtitle: Text(currentMember.phone),
            ),
            ListTile(
              leading: Icon(Icons.cake, color: Color(0xFFD81B60)),
              title: Text("DOB"),
              subtitle: Text(currentMember.dob),
            ),
            ListTile(
              leading: Icon(Icons.person, color: Color(0xFFD81B60)),
              title: Text("Gender"),
              subtitle: Text(currentMember.gender),
            ),
            ListTile(
              leading: Icon(Icons.favorite, color: Color(0xFFD81B60)),
              title: Text("Hobbies"),
              subtitle: Text(
                currentMember.hobbies.isEmpty
                    ? "Not Selected"
                    : currentMember.hobbies,
              ),
            ),
            ListTile(
              leading: Icon(Icons.email, color: Color(0xFFD81B60)),
              title: Text("Email"),
              subtitle: Text(currentMember.email),
            ),
          ],
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'ProfileForm.dart';
//
// class Profilepage extends StatefulWidget {
//   final Map<String, dynamic> member;
//   const Profilepage({super.key, required this.member});
//
//   @override
//   State<Profilepage> createState() => ProfilepageState();
// }
//
// class ProfilepageState extends State<Profilepage> {
//   Map<String, dynamic>? userData;
//
//   @override
//   void initState() {
//     super.initState();
//     userData = widget.member;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Profile Details"),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         centerTitle: true,
//         actions: [
//           IconButton(
//             onPressed: () async {
//               var updated = await Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => ProfileForm(member: userData!)),
//               );
//               if (updated != null) {
//                 setState(() => userData = updated);
//               }
//             },
//             icon: Icon(Icons.edit, color: Colors.blue),
//           ),
//         ],
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context,userData),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Center(child: Image.asset(userData!['Gender'] == 'Male' ? 'assets/images/man image.jpg' : 'assets/images/women image.jpg', height: 120, width: 120)),
//             SizedBox(height: 20),
//             Text("Name", style: TextStyle(fontWeight: FontWeight.bold)),
//             Text(userData!['Name'], style: TextStyle(fontSize: 24,)),
//             Divider(),
//             ListTile(leading: Icon(Icons.public, color: Color(0xFFD81B60)), title: Text("Country"), subtitle: Text(userData!['Country'] ?? "N/A")),
//             ListTile(leading: Icon(Icons.map, color: Color(0xFFD81B60)), title: Text("State"), subtitle: Text(userData!['State'] ?? "N/A")),
//             ListTile(leading: Icon(Icons.location_city, color: Color(0xFFD81B60)), title: Text("City"), subtitle: Text(userData!['City'] ?? "N/A")),
//             ListTile(leading: Icon(Icons.phone, color: Color(0xFFD81B60)), title: Text("Phone"), subtitle: Text(userData!['Phone'])),
//             ListTile(leading: Icon(Icons.cake, color: Color(0xFFD81B60)), title: Text("DOB"), subtitle: Text(userData!['DOB'])),
//             ListTile(leading: Icon(Icons.person, color: Color(0xFFD81B60)), title: Text("Gender"), subtitle: Text(userData!['Gender'])),
//             ListTile(
//               leading: Icon(Icons.favorite, color: Color(0xFFD81B60)),
//               title: Text("Hobbies"),
//               subtitle: Text(
//                 userData!['Hobby'] == null
//                     ? (userData!['Hobbies'] ?? "Not Selected")
//                     : (userData!['Hobby'] is List
//                         ? userData!['Hobby'].join(", ")
//                         : userData!['Hobby'].toString()),
//               ),
//             ),
//             ListTile(leading: Icon(Icons.email, color: Color(0xFFD81B60)), title: Text("Email"), subtitle: Text(userData!['Email'] ?? "N/A")),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
