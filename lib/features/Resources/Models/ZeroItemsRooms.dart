
class ZeroItemsRooms {
    List<Items>? items;
    List<Rooms>? rooms;

    ZeroItemsRooms({this.items, this.rooms});

    ZeroItemsRooms.fromJson(Map<String, dynamic> json) {
        items = json["items"] == null ? null : (json["items"] as List).map((e) => Items.fromJson(e)).toList();
        rooms = json["rooms"] == null ? null : (json["rooms"] as List).map((e) => Rooms.fromJson(e)).toList();
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        if(items != null) {
            _data["items"] = items?.map((e) => e.toJson()).toList();
        }
        if(rooms != null) {
            _data["rooms"] = rooms?.map((e) => e.toJson()).toList();
        }
        return _data;
    }
}

class Rooms {
    int? id;
    String? name;
    int? price;
    String? time;
    int? count;
    Wood1? wood;
    Fabric1? fabric;

    Rooms({this.id, this.name, this.price, this.time, this.count, this.wood, this.fabric});

    Rooms.fromJson(Map<String, dynamic> json) {
        id = json["id"];
        name = json["name"];
        price = json["price"];
        time = json["time"];
        count = json["count"];
        wood = json["wood"] == null ? null : Wood1.fromJson(json["wood"]);
        fabric = json["fabric"] == null ? null : Fabric1.fromJson(json["fabric"]);
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["id"] = id;
        _data["name"] = name;
        _data["price"] = price;
        _data["time"] = time;
        _data["count"] = count;
        if(wood != null) {
            _data["wood"] = wood?.toJson();
        }
        if(fabric != null) {
            _data["fabric"] = fabric?.toJson();
        }
        return _data;
    }
}

class Fabric1 {
    String? type;
    String? color;

    Fabric1({this.type, this.color});

    Fabric1.fromJson(Map<String, dynamic> json) {
        type = json["type"];
        color = json["color"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["type"] = type;
        _data["color"] = color;
        return _data;
    }
}

class Wood1 {
    String? type;
    String? color;

    Wood1({this.type, this.color});

    Wood1.fromJson(Map<String, dynamic> json) {
        type = json["type"];
        color = json["color"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["type"] = type;
        _data["color"] = color;
        return _data;
    }
}

class Items {
    int? id;
    String? name;
    int? price;
    int? time;
    int? count;
    List<Wood>? wood;
    List<Fabric>? fabric;

    Items({this.id, this.name, this.price, this.time, this.count, this.wood, this.fabric});

    Items.fromJson(Map<String, dynamic> json) {
        id = json["id"];
        name = json["name"];
        price = json["price"];
        time = json["time"];
        count = json["count"];
        wood = json["wood"] == null ? null : (json["wood"] as List).map((e) => Wood.fromJson(e)).toList();
        fabric = json["fabric"] == null ? null : (json["fabric"] as List).map((e) => Fabric.fromJson(e)).toList();
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["id"] = id;
        _data["name"] = name;
        _data["price"] = price;
        _data["time"] = time;
        _data["count"] = count;
        if(wood != null) {
            _data["wood"] = wood?.map((e) => e.toJson()).toList();
        }
        if(fabric != null) {
            _data["fabric"] = fabric?.map((e) => e.toJson()).toList();
        }
        return _data;
    }
}

class Fabric {
    String? fabricType;
    String? fabricColor;

    Fabric({this.fabricType, this.fabricColor});

    Fabric.fromJson(Map<String, dynamic> json) {
        fabricType = json["fabric_type"];
        fabricColor = json["fabric_color"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["fabric_type"] = fabricType;
        _data["fabric_color"] = fabricColor;
        return _data;
    }
}

class Wood {
    String? woodType;
    String? woodColor;

    Wood({this.woodType, this.woodColor});

    Wood.fromJson(Map<String, dynamic> json) {
        woodType = json["wood_type"];
        woodColor = json["wood_color"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["wood_type"] = woodType;
        _data["wood_color"] = woodColor;
        return _data;
    }
}