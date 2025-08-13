class VoluntaryError {
  String? message;
  Errors? errors;

  VoluntaryError({this.message, this.errors});

  VoluntaryError.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    errors =
    json['errors'] != null ? Errors.fromJson(json['errors']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (errors != null) {
      data['errors'] = errors!.toJson();
    }
    return data;
  }
}

class Errors {
  List<String>? firstName;
  List<String>? fatherName;
  List<String>? lastName;
  List<String>? motherFullName;
  List<String>? gender;
  List<String>? birthDate;
  List<String>? placeOfBirth;
  List<String>? detailedAddress;
  List<String>? nationalID;
  List<String>? sectorID;
  List<String>? healthStatus;
  List<String>? educationLevel;
  List<String>? educationField;
  List<String>? previousVolunteerDuration;
  List<String>? skills;
  List<String>? availableTime;
  List<String>? aboutYou;
  List<String>? cV;

  Errors(
      {this.firstName,
        this.fatherName,
        this.lastName,
        this.motherFullName,
        this.gender,
        this.birthDate,
        this.placeOfBirth,
        this.detailedAddress,
        this.nationalID,
        this.sectorID,
        this.healthStatus,
        this.educationLevel,
        this.educationField,
        this.previousVolunteerDuration,
        this.skills,
        this.availableTime,
        this.aboutYou,
        this.cV});

  Errors.fromJson(Map<String, dynamic> json) {
    firstName = json['FirstName'].cast<String>();
    fatherName = json['FatherName'].cast<String>();
    lastName = json['LastName'].cast<String>();
    motherFullName = json['MotherFullName'].cast<String>();
    gender = json['Gender'].cast<String>();
    birthDate = json['BirthDate'].cast<String>();
    placeOfBirth = json['PlaceOfBirth'].cast<String>();
    detailedAddress = json['DetailedAddress'].cast<String>();
    nationalID = json['NationalID'].cast<String>();
    sectorID = json['SectorID'].cast<String>();
    healthStatus = json['HealthStatus'].cast<String>();
    educationLevel = json['EducationLevel'].cast<String>();
    educationField = json['EducationField'].cast<String>();
    previousVolunteerDuration =
        json['PreviousVolunteerDuration'].cast<String>();
    skills = json['Skills'].cast<String>();
    availableTime = json['AvailableTime'].cast<String>();
    aboutYou = json['AboutYou'].cast<String>();
    cV = json['CV'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FirstName'] = firstName;
    data['FatherName'] = fatherName;
    data['LastName'] = lastName;
    data['MotherFullName'] = motherFullName;
    data['Gender'] = gender;
    data['BirthDate'] = birthDate;
    data['PlaceOfBirth'] = placeOfBirth;
    data['DetailedAddress'] = detailedAddress;
    data['NationalID'] = nationalID;
    data['SectorID'] = sectorID;
    data['HealthStatus'] = healthStatus;
    data['EducationLevel'] = educationLevel;
    data['EducationField'] = educationField;
    data['PreviousVolunteerDuration'] = previousVolunteerDuration;
    data['Skills'] = skills;
    data['AvailableTime'] = availableTime;
    data['AboutYou'] = aboutYou;
    data['CV'] = cV;
    return data;
  }
}
