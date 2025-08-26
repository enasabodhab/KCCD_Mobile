class RegisterModel {
  String? message;
  User? user;
  String? token;
  String? tokenType;
  Role? role;

  RegisterModel(
      {this.message, this.user, this.token, this.tokenType, this.role});

  RegisterModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'];
    tokenType = json['token_type'];
    role = json['role'] != null ? Role.fromJson(json['role']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['token'] = token;
    data['token_type'] = tokenType;
    if (role != null) {
      data['role'] = role!.toJson();
    }
    return data;
  }
}

class User {
  String? firstName;
  String? fatherName;
  String? lastName;
  String? phoneNumber;
  String? email;
  String? updatedAt;
  String? createdAt;
  int? id;

  User(
      {this.firstName,
        this.fatherName,
        this.lastName,
        this.phoneNumber,
        this.email,
        this.updatedAt,
        this.createdAt,
        this.id});

  User.fromJson(Map<String, dynamic> json) {
    firstName = json['FirstName'];
    fatherName = json['FatherName'];
    lastName = json['LastName'];
    phoneNumber = json['PhoneNumber'];
    email = json['email'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['FirstName'] = firstName;
    data['FatherName'] = fatherName;
    data['LastName'] = lastName;
    data['PhoneNumber'] = phoneNumber;
    data['email'] = email;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}

class Role {
  int? roleID;
  String? roleName;

  Role({this.roleID, this.roleName});

  Role.fromJson(Map<String, dynamic> json) {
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
