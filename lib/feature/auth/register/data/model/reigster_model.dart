class RegisterModel {
  String? fullName;
  String? email;
  String? mobile;
  String? password;

  RegisterModel({this.fullName, this.email, this.mobile, this.password});

  RegisterModel.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    email = json['email'];
    mobile = json['mobile'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['full_name'] = this.fullName;
    data['email'] = this.email;
    data['mobile'] = this.mobile;
    data['password'] = this.password;
    return data;
  }
}
