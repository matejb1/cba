import 'package:cba/service/ImageService.dart';
import 'package:cba/model/LinkModel.dart';
import 'package:cba/service/DatabaseService.dart';
import 'package:cba/util/Helper.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class HomeViewModel {
  ImageService imageService = ImageService.instance;

  TextEditingController nameTFcontroller = TextEditingController();
  TextEditingController urlTFcontroller = TextEditingController();
  String imageContent = "";

  final ValueNotifier<Text> statusNotifier =
      ValueNotifier(const Text('', style: TextStyle(color: Colors.black)));

  final ValueNotifier<List<Widget>> gridNotifier = ValueNotifier([]);

  List<Widget> get widgets {
    return gridNotifier.value;
  }

  Future<void> fetchWidgets() async {
    gridNotifier.value = await imageService.getImagesWidgets();
  }

  Future<void> uploadImage() async {
    imageContent = (await imageService.getImageFromGalleryBase64())!;
  }

  void setUIcomponents(TextEditingController nameTFcontroller,
      TextEditingController urlTFcontroller) {
    this.nameTFcontroller = nameTFcontroller;
    this.urlTFcontroller = urlTFcontroller;
  }

  Future<void> onPressSaveItemCleanupComponets() async {
    final db = await DatabaseService.instance.database;

    LinkModel link = new LinkModel(
        name: nameTFcontroller.text,
        url: urlTFcontroller.text,
        content: imageContent);

    if (isFormDataValid(link)) {
      await db.insert(
        'Links',
        link.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      // refresh
      await fetchWidgets();
      statusNotifier.value =
          const Text('Success', style: TextStyle(color: Colors.green));

      // cleanup
      nameTFcontroller.text = '';
      urlTFcontroller.text = '';
    } else {
      statusNotifier.value = const Text(
          'Error occured. Please enter name and url.',
          style: TextStyle(color: Colors.red));
    }
  }
}
