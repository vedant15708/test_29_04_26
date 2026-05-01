class HomeModel {
  String? code;
  String? message;
  Data? data;

  HomeModel({this.code, this.message, this.data});

  HomeModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  User? user;
  List<Services>? services;
  List<ExploreDestinations>? exploreDestinations;
  List<BestOffers>? bestOffers;

  Data({this.user, this.services, this.exploreDestinations, this.bestOffers});

  Data.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    if (json['services'] != null) {
      services = <Services>[];
      json['services'].forEach((v) {
        services!.add(new Services.fromJson(v));
      });
    }
    if (json['explore_destinations'] != null) {
      exploreDestinations = <ExploreDestinations>[];
      json['explore_destinations'].forEach((v) {
        exploreDestinations!.add(new ExploreDestinations.fromJson(v));
      });
    }
    if (json['best_offers'] != null) {
      bestOffers = <BestOffers>[];
      json['best_offers'].forEach((v) {
        bestOffers!.add(new BestOffers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.services != null) {
      data['services'] = this.services!.map((v) => v.toJson()).toList();
    }
    if (this.exploreDestinations != null) {
      data['explore_destinations'] = this.exploreDestinations!
          .map((v) => v.toJson())
          .toList();
    }
    if (this.bestOffers != null) {
      data['best_offers'] = this.bestOffers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class User {
  String? name;
  String? avatar;

  User({this.name, this.avatar});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    avatar = json['avatar'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['avatar'] = this.avatar;
    return data;
  }
}

class Services {
  int? id;
  String? name;
  String? icon;

  Services({this.id, this.name, this.icon});

  Services.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    icon = json['icon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['icon'] = this.icon;
    return data;
  }
}

class ExploreDestinations {
  int? id;
  String? city;
  String? country;
  double? rating;
  String? image;

  ExploreDestinations({
    this.id,
    this.city,
    this.country,
    this.rating,
    this.image,
  });

  ExploreDestinations.fromJson(Map<String, dynamic> json) {
    if (json['id'] != null) {
      if (json['id'] is int) {
        id = json['id'];
      } else if (json['id'] is num) {
        id = (json['id'] as num).toInt();
      } else if (json['id'] is String) {
        id = int.tryParse(json['id'] as String);
      }
    }
    city = json['city'];
    country = json['country'];
    if (json['rating'] != null) {
      if (json['rating'] is num) {
        rating = (json['rating'] as num).toDouble();
      } else if (json['rating'] is String) {
        rating = double.tryParse(json['rating'] as String);
      }
    }
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['city'] = this.city;
    data['country'] = this.country;
    data['rating'] = this.rating;
    data['image'] = this.image;
    return data;
  }
}

class BestOffers {
  int? id;
  String? city;
  String? country;
  int? price;
  String? currency;
  String? image;

  BestOffers({
    this.id,
    this.city,
    this.country,
    this.price,
    this.currency,
    this.image,
  });

  BestOffers.fromJson(Map<String, dynamic> json) {
    if (json['id'] != null) {
      if (json['id'] is int) {
        id = json['id'];
      } else if (json['id'] is num) {
        id = (json['id'] as num).toInt();
      } else if (json['id'] is String) {
        id = int.tryParse(json['id'] as String);
      }
    }
    city = json['city'];
    country = json['country'];
    if (json['price'] != null) {
      if (json['price'] is int) {
        price = json['price'];
      } else if (json['price'] is num) {
        price = (json['price'] as num).toInt();
      } else if (json['price'] is String) {
        price = int.tryParse(json['price'] as String);
      }
    }
    currency = json['currency'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['city'] = this.city;
    data['country'] = this.country;
    data['price'] = this.price;
    data['currency'] = this.currency;
    data['image'] = this.image;
    return data;
  }
}
