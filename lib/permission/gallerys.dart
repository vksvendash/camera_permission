// import 'dart:io';
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// void main(){
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Gallery(),
//     );
//   }
// }
// class Gallery extends StatefulWidget {
//   const Gallery({super.key});
//
//   @override
//   State<Gallery> createState() => _GalleryState();
// }
//
// class _GalleryState extends State<Gallery> {
//   final galleryPicker = ImagePicker();
//   XFile? _pickedImage;
//
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(
//               left: 15.0,
//               right: 15.0,
//               bottom: 15.0,
//               top: 80.0,
//             ),
//             child: Container(
//               width: 300,
//               height: 200,
//               color: Colors.grey,
//               child: Column(
//                 children: [
//                   SizedBox(height: 25),
//                   Container(
//                     width: 150,
//                     height: 150,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Color(0x5a65b9ac), width: 1.5),
//                       borderRadius: BorderRadius.circular(100.0),
//                     ),
//                     child: CircleAvatar(
//                       backgroundColor: Colors.white,
//                       backgroundImage:
//                       _pickedImage == null
//                           ? AssetImage('images/profile.png')
//                           : FileImage(File(_pickedImage!.path)),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: 25),
//           ElevatedButton(
//             onPressed: () async {
//               final galleryPermission = Permission.photos;
//               if (await galleryPermission.isDenied) {
//                 galleryPermission.request();
//               }
//               if (await galleryPermission.isGranted) {
//                 final image = await galleryPicker.pickImage(
//                   source: ImageSource.gallery,
//                 );
//                 if (image != null) {
//                   setState(() {
//                     _pickedImage = image;
//                   });
//                 }
//               } else {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text(
//                       'Permission denied!',
//                       style: TextStyle(color: Colors.black),
//                     ),
//                   ),
//                 );
//               }
//             },
//             child: Text('Gallery', style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
