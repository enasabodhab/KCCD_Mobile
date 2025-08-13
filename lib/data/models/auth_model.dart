class AuthModel {
  String? message;
  User? user;
  String? token;
  String? tokenType;
  List<Roles>? roles;
  List<Null>? permissions;

  AuthModel(
      {this.message,
        this.user,
        this.token,
        this.tokenType,
        this.roles,
        this.permissions});

  AuthModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'];
    tokenType = json['token_type'];
    if (json['roles'] != null) {
      roles = <Roles>[];
      json['roles'].forEach((v) {
        roles!.add(Roles.fromJson(v));
      });
    }
    // if (json['permissions'] != null) {
    //   permissions = <Null>[];
    //   json['permissions'].forEach((v) {
    //     permissions!.add(Null.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['token'] = token;
    data['token_type'] = tokenType;
    if (roles != null) {
      data['roles'] = roles!.map((v) => v.toJson()).toList();
    }
    if (permissions != null) {
      //data['permissions'] = permissions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  int? id;
  int? kCCDProgramID;
  String? firstName;
  String? fatherName;
  String? lastName;
  String? phoneNumber;
  String? email;
  String? emailVerifiedAt;
  String? createdAt;
  String? updatedAt;

  User(
      {this.id,
        this.kCCDProgramID,
        this.firstName,
        this.fatherName,
        this.lastName,
        this.phoneNumber,
        this.email,
        this.emailVerifiedAt,
        this.createdAt,
        this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    kCCDProgramID = json['KCCDProgramID'];
    firstName = json['FirstName'];
    fatherName = json['FatherName'];
    lastName = json['LastName'];
    phoneNumber = json['PhoneNumber'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['KCCDProgramID'] = kCCDProgramID;
    data['FirstName'] = firstName;
    data['FatherName'] = fatherName;
    data['LastName'] = lastName;
    data['PhoneNumber'] = phoneNumber;
    data['email'] = email;
    data['email_verified_at'] = emailVerifiedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Roles {
  int? roleID;
  String? roleName;

  Roles({this.roleID, this.roleName});

  Roles.fromJson(Map<String, dynamic> json) {
    roleID = json['RoleID'];
    roleName = json['RoleName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['RoleID'] = roleID;
    data['RoleName'] = roleName;
    return data;
  }
}
