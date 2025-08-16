class SubscriptionStatusModel {
  bool? status;
  String? message;
  Subscription? subscription;

  SubscriptionStatusModel({this.status, this.message, this.subscription});

  SubscriptionStatusModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    subscription = json['subscription'] != null
        ? Subscription.fromJson(json['subscription'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (subscription != null) {
      data['subscription'] = subscription!.toJson();
    }
    return data;
  }
}

class Subscription {
  String? subscribedAt;
  String? expiresAt;
  int? remainingDays;
  int? remainingHours;

  Subscription(
      {this.subscribedAt,
        this.expiresAt,
        this.remainingDays,
        this.remainingHours});

  Subscription.fromJson(Map<String, dynamic> json) {
    subscribedAt = json['subscribed_at'];
    expiresAt = json['expires_at'];
    remainingDays = json['remaining_days'];
    remainingHours = json['remaining_hours'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subscribed_at'] = subscribedAt;
    data['expires_at'] = expiresAt;
    data['remaining_days'] = remainingDays;
    data['remaining_hours'] = remainingHours;
    return data;
  }
}
