class ProductDetailsModel {
  String? xcat;
  String? xcatful;
  List<Subcategories>? subcategories;

  ProductDetailsModel({this.xcat, this.xcatful, this.subcategories});

  ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    xcat = json['xcat'];
    xcatful = json['xcatful'];
    if (json['subcategories'] != null) {
      subcategories = <Subcategories>[];
      json['subcategories'].forEach((v) {
        subcategories!.add(Subcategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['xcat'] = xcat;
    data['xcatful'] = xcatful;
    if (subcategories != null) {
      data['subcategories'] = subcategories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subcategories {
  String? xtypeitem;
  String? xtaxcat;
  List<Products>? products;

  Subcategories({this.xtypeitem, this.xtaxcat, this.products});

  Subcategories.fromJson(Map<String, dynamic> json) {
    xtypeitem = json['xtypeitem'];
    xtaxcat = json['xtaxcat'];
    if (json['products'] != null) {
      products = <Products>[];
      json['products'].forEach((v) {
        products!.add(Products.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['xtypeitem'] = xtypeitem;
    data['xtaxcat'] = xtaxcat;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Products {
  String? ztime;
  String? xitem;
  String? xdesc;
  String? xlong;
  String? xstdcost;
  String? xstdprice;
  String? xlinks;

  Products(
      {this.ztime,
      this.xitem,
      this.xdesc,
      this.xlong,
      this.xstdcost,
      this.xstdprice,
      this.xlinks});

  Products.fromJson(Map<String, dynamic> json) {
    ztime = json['ztime'];
    xitem = json['xitem'];
    xdesc = json['xdesc'];
    xlong = json['xlong'];
    xstdcost = json['xstdcost'];
    xstdprice = json['xstdprice'];
    xlinks = json['xlinks'];
  }

  static String updateImageUrlBase(String imageUrl, String newBaseUrl) {
    final Uri uri = Uri.parse(imageUrl);
    final String path = uri.path;
    return '$newBaseUrl$path';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ztime'] = ztime;
    data['xitem'] = xitem;
    data['xdesc'] = xdesc;
    data['xlong'] = xlong;
    data['xstdcost'] = xstdcost;
    data['xstdprice'] = xstdprice;
    data['xlinks'] = xlinks;

    return data;
  }
}

/* class ProductDetailsModel {
  int? zid;
  String? xitem;
  String? xdesc;
  String? xlong;
  String? xlinks;
  String? xgitem;
  String? xcitem;
  String? xtypeitem;
  String? xcat;
  String? xcatful;
  String? xtaxcat;
  String? xwh;
  String? xstdcost;
  String? xstdprice;
  String? xunitstk;
  String? xyesno;

  ProductDetailsModel(
      {this.zid,
      this.xitem,
      this.xdesc,
      this.xlong,
      this.xlinks,
      this.xgitem,
      this.xcitem,
      this.xtypeitem,
      this.xcat,
      this.xcatful,
      this.xtaxcat,
      this.xwh,
      this.xstdcost,
      this.xstdprice,
      this.xunitstk,
      this.xyesno});

  ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    zid = json['zid'];
    xitem = json['xitem'];
    xdesc = json['xdesc'];
    xlong = json['xlong'];
    xlinks = json['xlinks'];
    xgitem = json['xgitem'];
    xcitem = json['xcitem'];
    xtypeitem = json['xtypeitem'];
    xcat = json['xcat'];
    xcatful = json['xcatful'];
    xtaxcat = json['xtaxcat'];
    xwh = json['xwh'];
    xstdcost = json['xstdcost'];
    xstdprice = json['xstdprice'];
    xunitstk = json['xunitstk'];
    xyesno = json['xyesno'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['zid'] = zid;
    data['xitem'] = xitem;
    data['xdesc'] = xdesc;
    data['xlong'] = xlong;
    data['xlinks'] = xlinks;
    data['xgitem'] = xgitem;
    data['xcitem'] = xcitem;
    data['xtypeitem'] = xtypeitem;
    data['xcat'] = xcat;
    data['xcatful'] = xcatful;
    data['xtaxcat'] = xtaxcat;
    data['xwh'] = xwh;
    data['xstdcost'] = xstdcost;
    data['xstdprice'] = xstdprice;
    data['xunitstk'] = xunitstk;
    data['xyesno'] = xyesno;
    return data;
  }
}
 */