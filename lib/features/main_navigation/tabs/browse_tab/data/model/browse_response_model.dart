import 'browse_data_model.dart';

class BrowseResponseModel {
  BrowseResponseModel({
    this.status,
    this.statusMessage,
    this.data,
  });

  BrowseResponseModel.fromJson(dynamic json) {
    status = json['status'];
    statusMessage = json['status_message'];
    data = json['data'] != null
        ? BrowseDataModel.fromJson(json['data'])
        : null;
  }

  String? status;
  String? statusMessage;
  BrowseDataModel? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    map['status'] = status;
    map['status_message'] = statusMessage;

    if (data != null) {
      map['data'] = data?.toJson();
    }

    return map;
  }
}