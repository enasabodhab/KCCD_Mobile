class OneBookModel {
  bool? status;
  Book? book;

  OneBookModel({this.status, this.book});

  OneBookModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    book = json['book'] != null ? Book.fromJson(json['book']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (book != null) {
      data['book'] = book!.toJson();
    }
    return data;
  }
}

class Book {
  int? id;
  String? title;
  String? author;
  String? description;
  int? pageCount;
  String? status;
  String? physicalState;
  String? coverPhoto;
  List<Sections>? sections;

  Book(
      {this.id,
        this.title,
        this.author,
        this.description,
        this.pageCount,
        this.status,
        this.physicalState,
        this.coverPhoto,
        this.sections});

  Book.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['Title'];
    author = json['Author'];
    description = json['Description'];
    pageCount = json['PageCount'];
    status = json['Status'];
    physicalState = json['PhysicalState'];
    coverPhoto = json['CoverPhoto'];
    if (json['sections'] != null) {
      sections = <Sections>[];
      json['sections'].forEach((v) {
        sections!.add(Sections.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['Title'] = title;
    data['Author'] = author;
    data['Description'] = description;
    data['PageCount'] = pageCount;
    data['Status'] = status;
    data['PhysicalState'] = physicalState;
    data['CoverPhoto'] = coverPhoto;
    if (sections != null) {
      data['sections'] = sections!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Sections {
  int? id;
  String? sectionName;
  String? description;

  Sections({this.id, this.sectionName, this.description});

  Sections.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sectionName = json['SectionName'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['SectionName'] = sectionName;
    data['description'] = description;
    return data;
  }
}
