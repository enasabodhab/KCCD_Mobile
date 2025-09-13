
class AllDetectionTasksModel {
  bool? success;
  int? totalCount;
  List<Data>? data;
  String? message;

  AllDetectionTasksModel({this.success, this.totalCount, this.data, this.message});

  AllDetectionTasksModel.fromJson(Map<String, dynamic> json) {
    success = json["success"];
    totalCount = json["total_count"];
    data = json["data"] == null ? null : (json["data"] as List).map((e) => Data.fromJson(e)).toList();
    message = json["message"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["success"] = success;
    _data["total_count"] = totalCount;
    if(data != null) {
      _data["data"] = data?.map((e) => e.toJson()).toList();
    }
    _data["message"] = message;
    return _data;
  }
}

class Data {
  int? id;
  String? status;
  String? dueDate;
  int? volunteerTeamCount;
  String? taskType;
  dynamic familyId;
  int? familySponsorshipRequestId;
  dynamic classification;
  TrusteeInformation? trusteeInformation;
  SponsorInformation? sponsorInformation;
  String? sectorName;
  dynamic detectionDate;

  Data({this.id, this.status, this.dueDate, this.volunteerTeamCount, this.taskType, this.familyId, this.familySponsorshipRequestId, this.classification, this.trusteeInformation, this.sponsorInformation, this.sectorName, this.detectionDate});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    status = json["Status"];
    dueDate = json["DueDate"];
    volunteerTeamCount = json["VolunteerTeamCount"];
    taskType = json["TaskType"];
    familyId = json["FamilyID"];
    familySponsorshipRequestId = json["FamilySponsorshipRequestID"];
    classification = json["Classification"];
    trusteeInformation = json["TrusteeInformation"] == null ? null : TrusteeInformation.fromJson(json["TrusteeInformation"]);
    sponsorInformation = json["SponsorInformation"] == null ? null : SponsorInformation.fromJson(json["SponsorInformation"]);
    sectorName = json["SectorName"];
    detectionDate = json["DetectionDate"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["Status"] = status;
    data["DueDate"] = dueDate;
    data["VolunteerTeamCount"] = volunteerTeamCount;
    data["TaskType"] = taskType;
    data["FamilyID"] = familyId;
    data["FamilySponsorshipRequestID"] = familySponsorshipRequestId;
    data["Classification"] = classification;
    if(trusteeInformation != null) {
      data["TrusteeInformation"] = trusteeInformation?.toJson();
    }
    if(sponsorInformation != null) {
      data["SponsorInformation"] = sponsorInformation?.toJson();
    }
    data["SectorName"] = sectorName;
    data["DetectionDate"] = detectionDate;
    return data;
  }
}

class SponsorInformation {
  String? threePartName;
  String? relationshipType;

  SponsorInformation({this.threePartName, this.relationshipType});

  SponsorInformation.fromJson(Map<String, dynamic> json) {
    threePartName = json["ThreePartName"];
    relationshipType = json["RelationshipType"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["ThreePartName"] = threePartName;
    _data["RelationshipType"] = relationshipType;
    return _data;
  }
}

class TrusteeInformation {
  String? threePartName;
  String? relationshipType;
  int? userId;

  TrusteeInformation({this.threePartName, this.relationshipType, this.userId});

  TrusteeInformation.fromJson(Map<String, dynamic> json) {
    threePartName = json["ThreePartName"];
    relationshipType = json["RelationshipType"];
    userId = json["UserID"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["ThreePartName"] = threePartName;
    _data["RelationshipType"] = relationshipType;
    _data["UserID"] = userId;
    return _data;
  }
}