// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
//
// void main(){
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget{
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context){
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MyCameraApp(),
//     );
//   }
// }
//
// class MyCameraApp extends StatefulWidget{
//   const MyCameraApp({super.key});
//   @override
//   State<MyCameraApp> createState()=>_MyCameraAppState();
// }
//
// class _MyCameraAppState extends State<MyCameraApp>{
//   var ImagePic=ImagePicker();
//   XFile?_pickedImage;
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("My Camera Permission"),
//         centerTitle: true,
//         backgroundColor: Colors.green,
//       ),
//       body: Column(
//         children: [
//           CircleAvatar(
//             radius: 50,
//             backgroundImage: _pickedImage==null ? AssetImage("assetName") : FileImage(File(_pickedImage!.path)),
//           ),
//
//           ElevatedButton(onPressed: () async{
//             var cameraPermission=Permission.camera;
//
//             if(await cameraPermission.isDenied){
//               cameraPermission.request();
//             }
//
//             if(await cameraPermission.isGranted){
//               // final image = await galleryPicker.pickImage(
//               //     source: ImageSource.gallery,
//
//               final image=cameraPermission.pickImage(source:)
//             }
//           }, child: Text("Camera"))
//         ],
//       ),
//     );
//   }
// }





import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

void main(){
  runApp(MyCameraApp());
}

class MyCameraApp extends StatelessWidget{
  const MyCameraApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyFirstCameraApp(),
    );
  }
}

class MyFirstCameraApp extends StatefulWidget{
  const MyFirstCameraApp({super.key});

  @override
  State<MyFirstCameraApp> createState()=>_MyFirstCameraAppState();
}

class _MyFirstCameraAppState extends State<MyFirstCameraApp>{
  var imagePic=ImagePicker();
  XFile?_pickedImage;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("My Camera App"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundImage: _pickedImage==null ? AssetImage("assetName") : FileImage(File(_pickedImage!.path)),
          ),


          ElevatedButton(onPressed: () async{
            var cameraPermission=Permission.camera;

            if(await cameraPermission.isDenied){
              cameraPermission.request();
            }

            if(await cameraPermission.isGranted){
              final image=imagePic.pickImage(source: ImageSource.camera);                  
            }

          }, child: Text("vikas"),style: ElevatedButton.styleFrom(backgroundColor: Colors.green,shape: RoundedRectangleBorder()),)
        ],
      ),
    );
  }
}








