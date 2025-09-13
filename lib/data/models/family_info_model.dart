
class FamilyInfoModel {
  bool? success;
  Data? data;
  String? message;

  FamilyInfoModel({this.success, this.data, this.message});

  FamilyInfoModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  DetectionInfo? detectionInfo;
  FamilyInfo1? familyInfo;
  List<FamilyMembers>? familyMembers;
  List<Children>? children;
  List<Documents>? documents;
  RejectionReasons? rejectionReasons;
  RelatedUsers? relatedUsers;
  SectorInfo? sectorInfo;

  Data({this.id, this.detectionInfo, this.familyInfo, this.familyMembers, this.children, this.documents, this.rejectionReasons, this.relatedUsers, this.sectorInfo});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    detectionInfo = json["detection_info"] == null ? null : DetectionInfo.fromJson(json["detection_info"]);
    familyInfo = json["family_info"] == null ? null : FamilyInfo1.fromJson(json["family_info"]);
    familyMembers = json["family_members"] == null ? null : (json["family_members"] as List).map((e) => FamilyMembers.fromJson(e)).toList();
    children = json["children"] == null ? null : (json["children"] as List).map((e) => Children.fromJson(e)).toList();
    documents = json["documents"] == null ? null : (json["documents"] as List).map((e) => Documents.fromJson(e)).toList();
    rejectionReasons = json["rejection_reasons"] == null ? null : RejectionReasons.fromJson(json["rejection_reasons"]);
    relatedUsers = json["related_users"] == null ? null : RelatedUsers.fromJson(json["related_users"]);
    sectorInfo = json["sector_info"] == null ? null : SectorInfo.fromJson(json["sector_info"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    if(detectionInfo != null) {
      _data["detection_info"] = detectionInfo?.toJson();
    }
    if(familyInfo != null) {
      _data["family_info"] = familyInfo?.toJson();
    }
    if(familyMembers != null) {
      _data["family_members"] = familyMembers?.map((e) => e.toJson()).toList();
    }
    if(children != null) {
      _data["children"] = children?.map((e) => e.toJson()).toList();
    }
    if(documents != null) {
      _data["documents"] = documents?.map((e) => e.toJson()).toList();
    }
    if(rejectionReasons != null) {
      _data["rejection_reasons"] = rejectionReasons?.toJson();
    }
    if(relatedUsers != null) {
      _data["related_users"] = relatedUsers?.toJson();
    }
    if(sectorInfo != null) {
      _data["sector_info"] = sectorInfo?.toJson();
    }
    return _data;
  }
}

class SectorInfo {
  int? id;
  dynamic name;
  dynamic code;

  SectorInfo({this.id, this.name, this.code});

  SectorInfo.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    code = json["code"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["code"] = code;
    return _data;
  }
}

class RelatedUsers {
  DetectedBy? detectedBy;
  ActivatedBy? activatedBy;

  RelatedUsers({this.detectedBy, this.activatedBy});

  RelatedUsers.fromJson(Map<String, dynamic> json) {
    detectedBy = json["detected_by"] == null ? null : DetectedBy.fromJson(json["detected_by"]);
    activatedBy = json["activated_by"] == null ? null : ActivatedBy.fromJson(json["activated_by"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(detectedBy != null) {
      _data["detected_by"] = detectedBy?.toJson();
    }
    if(activatedBy != null) {
      _data["activated_by"] = activatedBy?.toJson();
    }
    return _data;
  }
}

class ActivatedBy {
  int? id;
  dynamic name;
  dynamic email;

  ActivatedBy({this.id, this.name, this.email});

  ActivatedBy.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    email = json["email"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["email"] = email;
    return _data;
  }
}

class DetectedBy {
  int? id;
  dynamic name;
  dynamic email;

  DetectedBy({this.id, this.name, this.email});

  DetectedBy.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    email = json["email"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["name"] = name;
    _data["email"] = email;
    return _data;
  }
}

class RejectionReasons {
  List<dynamic>? familyReasons;
  List<dynamic>? childReasons;

  RejectionReasons({this.familyReasons, this.childReasons});

  RejectionReasons.fromJson(Map<String, dynamic> json) {
    familyReasons = json["family_reasons"] ?? [];
    childReasons = json["child_reasons"] ?? [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(familyReasons != null) {
      _data["family_reasons"] = familyReasons;
    }
    if(childReasons != null) {
      _data["child_reasons"] = childReasons;
    }
    return _data;
  }
}

class Documents {
  int? id;
  dynamic documentType;
  dynamic filePath;
  dynamic uploadDate;

  Documents({this.id, this.documentType, this.filePath, this.uploadDate});

  Documents.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    documentType = json["document_type"];
    filePath = json["file_path"];
    uploadDate = json["upload_date"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["document_type"] = documentType;
    _data["file_path"] = filePath;
    _data["upload_date"] = uploadDate;
    return _data;
  }
}

class Children {
  int? id;
  dynamic childId;
  String? threePartName;
  String? birthDate;
  int? age;
  String? ageText;
  String? grade;
  int? gradeLevel;
  String? gender;
  dynamic sponsorshipType;
  String? healthStatus;
  String? educationStatus;
  String? approvalStatus;
  bool? availableForSponsorship;
  bool? isEligible;
  List<dynamic>? rejectionReasons;

  Children({this.id, this.childId, this.threePartName, this.birthDate, this.age, this.ageText, this.grade, this.gradeLevel, this.gender, this.sponsorshipType, this.healthStatus, this.educationStatus, this.approvalStatus, this.availableForSponsorship, this.isEligible, this.rejectionReasons});

  Children.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    childId = json["child_id"];
    threePartName = json["three_part_name"];
    birthDate = json["birth_date"];
    age = json["age"];
    ageText = json["age_text"];
    grade = json["grade"];
    gradeLevel = json["grade_level"];
    gender = json["gender"];
    sponsorshipType = json["sponsorship_type"];
    healthStatus = json["health_status"];
    educationStatus = json["education_status"];
    approvalStatus = json["approval_status"];
    availableForSponsorship = json["available_for_sponsorship"];
    isEligible = json["is_eligible"];
    rejectionReasons = json["rejection_reasons"] == null ? null : List<dynamic>.from(json["rejection_reasons"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["child_id"] = childId;
    _data["three_part_name"] = threePartName;
    _data["birth_date"] = birthDate;
    _data["age"] = age;
    _data["age_text"] = ageText;
    _data["grade"] = grade;
    _data["grade_level"] = gradeLevel;
    _data["gender"] = gender;
    _data["sponsorship_type"] = sponsorshipType;
    _data["health_status"] = healthStatus;
    _data["education_status"] = educationStatus;
    _data["approval_status"] = approvalStatus;
    _data["available_for_sponsorship"] = availableForSponsorship;
    _data["is_eligible"] = isEligible;
    if(rejectionReasons != null) {
      _data["rejection_reasons"] = rejectionReasons;
    }
    return _data;
  }
}

class FamilyMembers {
  int? id;
  dynamic familyMemberId;
  String? relationshipType;
  String? threePartName;
  String? nationalNumber;
  String? maritalStatus;
  String? healthStatus;
  dynamic causeOfDeath;
  int? sponsor;
  int? trustee;

  FamilyMembers({this.id, this.familyMemberId, this.relationshipType, this.threePartName, this.nationalNumber, this.maritalStatus, this.healthStatus, this.causeOfDeath, this.sponsor, this.trustee});

  FamilyMembers.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    familyMemberId = json["family_member_id"];
    relationshipType = json["relationship_type"];
    threePartName = json["three_part_name"];
    nationalNumber = json["national_number"];
    maritalStatus = json["marital_status"];
    healthStatus = json["health_status"];
    causeOfDeath = json["cause_of_death"];
    sponsor = json["sponsor"];
    trustee = json["trustee"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["family_member_id"] = familyMemberId;
    _data["relationship_type"] = relationshipType;
    _data["three_part_name"] = threePartName;
    _data["national_number"] = nationalNumber;
    _data["marital_status"] = maritalStatus;
    _data["health_status"] = healthStatus;
    _data["cause_of_death"] = causeOfDeath;
    _data["sponsor"] = sponsor;
    _data["trustee"] = trustee;
    return _data;
  }
}

class FamilyInfo1 {
  dynamic familyId;
  String? address;
  String? housingType;
  String? housingCondition;
  String? landLineNumber;
  int? numberOfChildren;
  dynamic totalBalance;
  int? familyBookNumber;
  dynamic classification;

  FamilyInfo1({this.familyId, this.address, this.housingType, this.housingCondition, this.landLineNumber, this.numberOfChildren, this.totalBalance, this.familyBookNumber, this.classification});

  FamilyInfo1.fromJson(Map<String, dynamic> json) {
    familyId = json["family_id"];
    address = json["address"];
    housingType = json["housing_type"];
    housingCondition = json["housing_condition"];
    landLineNumber = json["land_line_number"];
    numberOfChildren = json["number_of_children"];
    totalBalance = json["total_balance"];
    familyBookNumber = json["family_book_number"];
    classification = json["classification"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["family_id"] = familyId;
    _data["address"] = address;
    _data["housing_type"] = housingType;
    _data["housing_condition"] = housingCondition;
    _data["land_line_number"] = landLineNumber;
    _data["number_of_children"] = numberOfChildren;
    _data["total_balance"] = totalBalance;
    _data["family_book_number"] = familyBookNumber;
    _data["classification"] = classification;
    return _data;
  }
}

class DetectionInfo {
  int? userId;
  int? activatedByUserId;
  int? sectorId;
  String? detectionDate;
  String? detectionStatus;
  String? classificationSnapshot;
  String? priority;
  dynamic notes;

  DetectionInfo({this.userId, this.activatedByUserId, this.sectorId, this.detectionDate, this.detectionStatus, this.classificationSnapshot, this.priority, this.notes});

  DetectionInfo.fromJson(Map<String, dynamic> json) {
    userId = json["user_id"];
    activatedByUserId = json["activated_by_user_id"];
    sectorId = json["sector_id"];
    detectionDate = json["detection_date"];
    detectionStatus = json["detection_status"];
    classificationSnapshot = json["classification_snapshot"];
    priority = json["priority"];
    notes = json["notes"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["user_id"] = userId;
    _data["activated_by_user_id"] = activatedByUserId;
    _data["sector_id"] = sectorId;
    _data["detection_date"] = detectionDate;
    _data["detection_status"] = detectionStatus;
    _data["classification_snapshot"] = classificationSnapshot;
    _data["priority"] = priority;
    _data["notes"] = notes;
    return _data;
  }
}