class SubscriptionRequestModel {
  bool? status;
  String? message;
  Data? data;

  SubscriptionRequestModel({this.status, this.message, this.data});

  SubscriptionRequestModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? requestId;
  String? requestedAt;
  String? expiresAt;

  Data({this.requestId, this.requestedAt, this.expiresAt});

  Data.fromJson(Map<String, dynamic> json) {
    requestId = json['request_id'];
    requestedAt = json['requested_at'];
    expiresAt = json['expires_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['request_id'] = requestId;
    data['requested_at'] = requestedAt;
    data['expires_at'] = expiresAt;
    return data;
  }
}
