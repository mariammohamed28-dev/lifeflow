// // ignore_for_file: unused_local_variable

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';

// class BloodTypeCardSearch  extends StatelessWidget {
//   const BloodTypeCardSearch({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<QuerySnapshot>(
//       stream: FirebaseFirestore.instance.collection('requests').snapshots(),
//       builder: (context, snapshot) {
//         if(snapshot.connectionState == ConnectionState.waiting){
//           return const Center(child: CircularProgressIndicator());
//         }
//         if(snapshot.hasError || snapshot.data!.docs.isEmpty){
//           return const Center(child: Text('No Matching Blood.'));
//         }
//     final requests = snapshot.data!.docs;
//     return ListView.builder(
//       itemCount: requests.length,
//       itemBuilder: (context, index) {
//         final doc = requests[index];
//         final data = doc.data() as Map<String, dynamic>;

//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
//       child: ListTile(title: Text("Hospital: ${data['hospitalName']}"),

//       subtitle: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Blood Type: ${data['bloodType']}"),
//           Text("Location: ${data['location']}"),
//           Text("Date: ${data['date']}"),
//           if (data['notes'] != null && data['notes'].toString().isNotEmpty)
//             Text("Notes: ${data['notes']}"),
//         ],
//       ),
//       ),
//       );
//       },
//     );
//       },
//     );
//   }
// }
