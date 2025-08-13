class SectionModel {
  bool? status;
  List<Data>? data;

  SectionModel({this.status, this.data});

  SectionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? sectionName;
  String? description;
  int? booksCount;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.sectionName,
        this.description,
        this.booksCount,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sectionName = json['SectionName'];
    description = json['description'];
    booksCount = json['books_count'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['SectionName'] = sectionName;
    data['description'] = description;
    data['books_count'] = booksCount;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
