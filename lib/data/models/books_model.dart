
class BooksModel {
  bool? status;
  Section? section;
  List<BookModel>? books;

  BooksModel({this.status, this.section, this.books});

  BooksModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    section = json['section'] != null
        ? Section.fromJson(json['section'])
        : null;
    if (json['books'] != null) {
      books = <BookModel>[];
      json['books'].forEach((v) {
        books!.add(BookModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (section != null) {
      data['section'] = section!.toJson();
    }
    if (books != null) {
      data['books'] = books!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Section {
  int? id;
  String? name;
  String? description;
  int? booksCount;

  Section({this.id, this.name, this.description, this.booksCount});

  Section.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    booksCount = json['books_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['books_count'] = booksCount;
    return data;
  }
}

class BookModel {
  int? id;
  String? title;
  String? author;
  String? description;
  String? status;
  String? physicalState;
  String? coverPhoto;

  BookModel({
    this.id,
    this.title,
    this.author,
    this.description,
    this.status,
    this.physicalState,
    this.coverPhoto,
  });

  BookModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['Title'];
    author = json['Author'];
    description = json['Description'];
    status = json['Status'];
    physicalState = json['PhysicalState'];
    coverPhoto = json['CoverPhoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['Title'] = title;
    data['Author'] = author;
    data['Description'] = description;
    data['Status'] = status;
    data['PhysicalState'] = physicalState;
    data['CoverPhoto'] = coverPhoto;
    return data;
  }
}
