class LinkModel {
  int? id;
  String name;
  String url;
  String? content;

  LinkModel({
    this.id,
    required this.name,
    required this.url,
    this.content,
  });

  Map<String, Object?> toMap() {
    return {'id': id, 'name': name, 'url': url, 'content': content};
  }

  @override
  String toString() {
    return 'Link#${this.id}: ${this.name}=${this.url} ... ${this.content}';
  }
}
