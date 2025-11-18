import 'package:cba/model/LinkModel.dart';
import 'package:cba/service/DatabaseService.dart';

class LinkRepository {
  static final LinkRepository instance = LinkRepository._constructor();
  LinkRepository._constructor();

  Future<List<LinkModel>> getAll() async {
    final db = await DatabaseService.instance.database;
    final List<Map<String, Object?>> data = await db.query('Links');

    return [
      for (final {
            'id': id as int,
            'name': name as String,
            'url': url as String,
            'content': content as String?
          } in data)
        LinkModel(id: id, name: name, url: url, content: content),
    ];
  }
}
