// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:get/get.dart';
// import '../../../../data/repositories/authentication/repositories_authentication.dart';
//
// class NotificationsScreen extends StatelessWidget {
//   final CollectionReference notifications = FirebaseFirestore.instance.collection('notifications');
//
//   @override
//   Widget build(BuildContext context) {
//     final AuthenticationRepository authRepo = AuthenticationRepository.instance;
//     final userId = authRepo.authUser?.uid;
//
//     if (userId == null) {
//       return Scaffold(
//         appBar: AppBar(
//           title: const Text('Notifications'),
//         ),
//         body: const Center(
//           child: Text('User not authenticated'),
//         ),
//       );
//     }
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Notifications'),
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: notifications.where('userId', isEqualTo: userId).snapshots(),
//         builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
//           if (snapshot.hasError) {
//             return const Center(
//               child: Text('Something went wrong. Please try again.'),
//             );
//           }
//
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           final notificationDocs = snapshot.data?.docs ?? [];
//
//           if (notificationDocs.isEmpty) {
//             return const Center(child: Text('No notifications available.'));
//           }
//
//           return ListView.builder(
//             itemCount: notificationDocs.length,
//             itemBuilder: (context, index) {
//               final notification = notificationDocs[index];
//               return ListTile(
//                 title: Text(notification['message']),
//                 subtitle: Text(notification['timestamp'].toDate().toString()),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }