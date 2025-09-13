
class TaskByIdModel {
  bool? success;
  Data? data;
  String? message;

  TaskByIdModel({this.success, this.data, this.message});

  TaskByIdModel.fromJson(Map<String, dynamic> json) {
    success = json["success"];
    data = json["data"] == null ? null : Data.fromJson(json["data"]);
    message = json["message"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["success"] = success;
    if(data != null) {
      _data["data"] = data?.toJson();
    }
    _data["message"] = message;
    return _data;
  }
}

class Data {
  int? taskId;
  String? taskStatus;
  String? taskType;
  dynamic familyId;
  int? familySponsorshipRequestId;
  dynamic classification;
  String? taskDescription;
  String? dueDate;
  String? assignedAt;
  dynamic startedAt;
  dynamic completedAt;
  dynamic detectionDate;
  String? sectorName;
  String? notes;
  TrusteeInformation? trusteeInformation;
  SponsorInformation? sponsorInformation;
  DetectionResponsibleVolunteer? detectionResponsibleVolunteer;
  List<TheRestOfVolunteerTeamMembers>? theRestOfVolunteerTeamMembers;

  Data({this.taskId, this.taskStatus, this.taskType, this.familyId, this.familySponsorshipRequestId, this.classification, this.taskDescription, this.dueDate, this.assignedAt, this.startedAt, this.completedAt, this.detectionDate, this.sectorName, this.notes, this.trusteeInformation, this.sponsorInformation, this.detectionResponsibleVolunteer, this.theRestOfVolunteerTeamMembers});

  Data.fromJson(Map<String, dynamic> json) {
    taskId = json["TaskID"];
    taskStatus = json["TaskStatus"];
    taskType = json["TaskType"];
    familyId = json["FamilyID"];
    familySponsorshipRequestId = json["FamilySponsorshipRequestID"];
    classification = json["Classification"];
    taskDescription = json["TaskDescription"];
    dueDate = json["DueDate"];
    assignedAt = json["assigned_at"];
    startedAt = json["started_at"];
    completedAt = json["completed_at"];
    detectionDate = json["DetectionDate"];
    sectorName = json["SectorName"];
    notes = json["Notes"];
    trusteeInformation = json["TrusteeInformation"] == null ? null : TrusteeInformation.fromJson(json["TrusteeInformation"]);
    sponsorInformation = json["SponsorInformation"] == null ? null : SponsorInformation.fromJson(json["SponsorInformation"]);
    detectionResponsibleVolunteer = json["DetectionResponsibleVolunteer"] == null ? null : DetectionResponsibleVolunteer.fromJson(json["DetectionResponsibleVolunteer"]);
    theRestOfVolunteerTeamMembers = json["TheRestOfVolunteerTeamMembers"] == null ? null : (json["TheRestOfVolunteerTeamMembers"] as List).map((e) => TheRestOfVolunteerTeamMembers.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["TaskID"] = taskId;
    _data["TaskStatus"] = taskStatus;
    _data["TaskType"] = taskType;
    _data["FamilyID"] = familyId;
    _data["FamilySponsorshipRequestID"] = familySponsorshipRequestId;
    _data["Classification"] = classification;
    _data["TaskDescription"] = taskDescription;
    _data["DueDate"] = dueDate;
    _data["assigned_at"] = assignedAt;
    _data["started_at"] = startedAt;
    _data["completed_at"] = completedAt;
    _data["DetectionDate"] = detectionDate;
    _data["SectorName"] = sectorName;
    _data["Notes"] = notes;
    if(trusteeInformation != null) {
      _data["TrusteeInformation"] = trusteeInformation?.toJson();
    }
    if(sponsorInformation != null) {
      _data["SponsorInformation"] = sponsorInformation?.toJson();
    }
    if(detectionResponsibleVolunteer != null) {
      _data["DetectionResponsibleVolunteer"] = detectionResponsibleVolunteer?.toJson();
    }
    if(theRestOfVolunteerTeamMembers != null) {
      _data["TheRestOfVolunteerTeamMembers"] = theRestOfVolunteerTeamMembers?.map((e) => e.toJson()).toList();
    }
    return _data;
  }
}

class TheRestOfVolunteerTeamMembers {
  int? volunteerId;
  String? threePartName;
  String? gender;
  String? sector;

  TheRestOfVolunteerTeamMembers({this.volunteerId, this.threePartName, this.gender, this.sector});

  TheRestOfVolunteerTeamMembers.fromJson(Map<String, dynamic> json) {
    volunteerId = json["VolunteerID"];
    threePartName = json["ThreePartName"];
    gender = json["Gender"];
    sector = json["Sector"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["VolunteerID"] = volunteerId;
    _data["ThreePartName"] = threePartName;
    _data["Gender"] = gender;
    _data["Sector"] = sector;
    return _data;
  }
}

class DetectionResponsibleVolunteer {
  int? volunteerId;
  String? threePartName;
  String? gender;
  String? sector;

  DetectionResponsibleVolunteer({this.volunteerId, this.threePartName, this.gender, this.sector});

  DetectionResponsibleVolunteer.fromJson(Map<String, dynamic> json) {
    volunteerId = json["VolunteerID"];
    threePartName = json["ThreePartName"];
    gender = json["Gender"];
    sector = json["Sector"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["VolunteerID"] = volunteerId;
    _data["ThreePartName"] = threePartName;
    _data["Gender"] = gender;
    _data["Sector"] = sector;
    return _data;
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