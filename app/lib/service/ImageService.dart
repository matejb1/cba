import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:cba/model/LinkModel.dart';
import 'package:cba/repository/LinkRepository.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

class ImageService {
  static final ImageService instance = ImageService._constructor();
  ImageService._constructor();

  LinkRepository linkRepository = LinkRepository.instance;

  Future<String?> getImageFromGalleryBase64() async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file == null) return null;

    Uint8List bytes = await file!.readAsBytes();
    return base64.encode(bytes);
  }

  Future<List<Widget>> getImagesWidgets() async {
    List<LinkModel> data = await linkRepository.getAll();
    List<Widget> widgets = [];

    for (LinkModel item in data) {
      ListView widget = createSingleGridWidget(item);
      widgets.add(widget);
    }

    return widgets;
  }

  ListView createSingleGridWidget(LinkModel item) {
    var image = item.content != null
        ? Image.memory(base64.decode(item.content ?? ""))
        : Container();
    GestureDetector gestureDetector = GestureDetector(
      onTap: () async {
        final uri = Uri.parse(item.url);
        launchUrl(uri, mode: LaunchMode.inAppBrowserView);
        // MOBILE workaround
        // https://pub.dev/packages/url_launcher
        // https://www.youtube.com/watch?v=wI1IroOdVvE
      },
      child: image,
    );

    ListView listView = ListView(
      padding: const EdgeInsets.all(4.0),
      children: [
        Container(
          child: gestureDetector,
          padding: const EdgeInsets.all(2.0),
          margin: const EdgeInsets.all(10.0),
        ),
        Text(
          item.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
          ),
        ),
      ],
    );
    return listView;
  }
}
