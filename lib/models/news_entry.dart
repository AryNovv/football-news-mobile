
import 'dart:convert';

List<NewsEntry> newsEntryFromJson(String str) => List<NewsEntry>.from(json.decode(str).map((x) => NewsEntry.fromJson(x)));

String newsEntryToJson(List<NewsEntry> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class NewsEntry {
    String model;
    String pk;
    Fields fields;

    NewsEntry({
        required this.model,
        required this.pk,
        required this.fields,
    });

    factory NewsEntry.fromJson(Map<String, dynamic> json) => NewsEntry(
        model: json["model"],
        pk: json["pk"],
        fields: Fields.fromJson(json["fields"]),
    );

    Map<String, dynamic> toJson() => {
        "model": model,
        "pk": pk,
        "fields": fields.toJson(),
    };

    // Convenience getters
    String get title => fields.title;
    String get content => fields.content;
    String get category => fields.category;
    String get thumbnail => fields.thumbnail;
    bool get isFeatured => fields.isFeatured;
    DateTime get createdAt => fields.createdAt;
    int get newsViews => fields.newsViews;
}

class Fields {
    int user;
    String title;
    String content;
    String category;
    String thumbnail;
    bool isFeatured;
    DateTime createdAt;
    int newsViews;

    Fields({
        required this.user,
        required this.title,
        required this.content,
        required this.category,
        required this.thumbnail,
        required this.isFeatured,
        required this.createdAt,
        required this.newsViews,
    });

    factory Fields.fromJson(Map<String, dynamic> json) => Fields(
        user: json["user"],
        title: json["title"],
        content: json["content"],
        category: json["category"],
        thumbnail: json["thumbnail"],
        isFeatured: json["is_featured"],
        createdAt: DateTime.parse(json["created_at"]),
        newsViews: json["news_views"],
    );

    Map<String, dynamic> toJson() => {
        "user": user,
        "title": title,
        "content": content,
        "category": category,
        "thumbnail": thumbnail,
        "is_featured": isFeatured,
        "created_at": createdAt.toIso8601String(),
        "news_views": newsViews,
    };
}