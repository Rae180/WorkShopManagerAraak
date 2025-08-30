
class OrdersModel {
    List<Orders>? orders;

    OrdersModel({this.orders});

    OrdersModel.fromJson(Map<String, dynamic> json) {
        orders = json["orders"] == null ? null : (json["orders"] as List).map((e) => Orders.fromJson(e)).toList();
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        if(orders != null) {
            _data["orders"] = orders?.map((e) => e.toJson()).toList();
        }
        return _data;
    }
}

class Orders {
    int? id;
    String? status;
    String? deliveryStatus;
    String? totalPrice;
    dynamic deliveryTime;
    String? address;
    List<Items>? items;
    Customer? customer;
    dynamic bill;
    dynamic report;

    Orders({this.id, this.status, this.deliveryStatus, this.totalPrice, this.deliveryTime, this.address, this.items, this.customer, this.bill, this.report});

    Orders.fromJson(Map<String, dynamic> json) {
        id = json["id"];
        status = json["status"];
        deliveryStatus = json["delivery_status"];
        totalPrice = json["total_price"];
        deliveryTime = json["delivery_time"];
        address = json["address"];
        items = json["items"] == null ? null : (json["items"] as List).map((e) => Items.fromJson(e)).toList();
        customer = json["customer"] == null ? null : Customer.fromJson(json["customer"]);
        bill = json["bill"];
        report = json["report"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["id"] = id;
        _data["status"] = status;
        _data["delivery_status"] = deliveryStatus;
        _data["total_price"] = totalPrice;
        _data["delivery_time"] = deliveryTime;
        _data["address"] = address;
        if(items != null) {
            _data["items"] = items?.map((e) => e.toJson()).toList();
        }
        if(customer != null) {
            _data["customer"] = customer?.toJson();
        }
        _data["bill"] = bill;
        _data["report"] = report;
        return _data;
    }
}

class Customer {
    int? id;
    dynamic name;

    Customer({this.id, this.name});

    Customer.fromJson(Map<String, dynamic> json) {
        id = json["id"];
        name = json["name"];
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["id"] = id;
        _data["name"] = name;
        return _data;
    }
}

class Items {
    int? id;
    String? name;
    int? price;
    List<Wood>? wood;
    List<Fabric>? fabric;

    Items({this.id, this.name, this.price, this.wood, this.fabric});

    Items.fromJson(Map<String, dynamic> json) {
        id = json["id"];
        name = json["name"];
        price = json["price"];
        wood = json["wood"] == null ? null : (json["wood"] as List).map((e) => Wood.fromJson(e)).toList();
        fabric = json["fabric"] == null ? null : (json["fabric"] as List).map((e) => Fabric.fromJson(e)).toList();
    }

    Map<String, dynamic> toJson() {
        final Map<String, dynamic> _data = <String, dynamic>{};
        _data["id"] = id;
        _data["name"] = name;
        _data["price"] = price;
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