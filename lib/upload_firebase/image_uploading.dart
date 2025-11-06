import 'dart:io';
import 'package:firebase/custom_widgets/rounded_Button.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageUploadingScreen extends StatelessWidget {
  const ImageUploadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.grey, useMaterial3: true),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool loading = false;

  File? _image;

  var image_picker = ImagePicker();

  Future pickGalleryImage() async {
    final pickedImage = await image_picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (pickedImage != null) {
      _image = File(pickedImage.path);
    } else {
      debugPrint('No image selected');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Image Uploading Screen',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 1,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: InkWell(
              onTap: () {
                pickGalleryImage();
              },
              child: Container(
                height: 200,
                width: 200,
                decoration: BoxDecoration(
                  // color: Colors.amber,
                  border: Border.all(color: Colors.black),
                ),
                child:
                    _image != null
                        ? Image.file(
                          _image!.absolute,
                          fit: BoxFit.cover,
                        )
                        : Center(child: Icon(Icons.image)),
              ),
            ),
          ),
          SizedBox(height: 50),
          RoundedButton(
            title: 'Upload',
            loading: loading,
            onTap: () {
              // setState(() {
              //   loading = true;
              // });
              debugPrint('Hello');
            },
          ),
        ],
      ),
    );
  }
}

// Future uploadImage() async{
//   await
// }
