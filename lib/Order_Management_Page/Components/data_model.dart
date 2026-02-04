class ProductModel {
  String? xitem;
  String? xdesc;
  String? xlong;
  String? xlinks;
  String? xgitem;
  String? xcitem;
  String? xcat;
  String? xtypeitem;
  String? xcatful;
  String? xtaxcat;
  String? xstdcost;
  String? xstdprice;
  String? xwh;
  String? xunitstk;
  String? xyesno;

  ProductModel(
      {this.xitem,
      this.xdesc,
      this.xlong,
      this.xlinks,
      this.xgitem,
      this.xcitem,
      this.xcat,
      this.xtypeitem,
      this.xcatful,
      this.xtaxcat,
      this.xstdcost,
      this.xstdprice,
      this.xwh,
      this.xunitstk,
      this.xyesno});

  ProductModel.fromJson(Map<String, dynamic> json) {
    xitem = json['xitem'];
    xdesc = json['xdesc'];
    xlong = json['xlong'];
    xlinks = json['xlinks'];
    xgitem = json['xgitem'];
    xcitem = json['xcitem'];
    xcat = json['xcat'];
    xtypeitem = json['xtypeitem'];
    xcatful = json['xcatful'];
    xtaxcat = json['xtaxcat'];
    xstdcost = json['xstdcost'];
    xstdprice = json['xstdprice'];
    xwh = json['xwh'];
    xunitstk = json['xunitstk'];
    xyesno = json['xyesno'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['xitem'] = xitem;
    data['xdesc'] = xdesc;
    data['xlong'] = xlong;
    data['xlinks'] = xlinks;
    data['xgitem'] = xgitem;
    data['xcitem'] = xcitem;
    data['xcat'] = xcat;
    data['xtypeitem'] = xtypeitem;
    data['xcatful'] = xcatful;
    data['xtaxcat'] = xtaxcat;
    data['xstdcost'] = xstdcost;
    data['xstdprice'] = xstdprice;
    data['xwh'] = xwh;
    data['xunitstk'] = xunitstk;
    data['xyesno'] = xyesno;
    return data;
  }
}


class AddedOrderProductsModel {
  String? xitem;
  String? xdesc;
  String? xlong;
  String? xlinks;
  String? xcatful;
  double? xrate;
  int? xqtyset;
  int? xroword;

  AddedOrderProductsModel(
      {this.xitem,
      this.xdesc,
      this.xlong,
      this.xlinks,
      this.xcatful,
      this.xrate,
      this.xqtyset,
      this.xroword});

  AddedOrderProductsModel.fromJson(Map<String, dynamic> json) {
    xitem = json['xitem'];
    xdesc = json['xdesc'];
    xlong = json['xlong'];
    xlinks = json['xlinks'];
    xcatful = json['xcatful'];
    xrate = json['xrate'];
    xqtyset = json['xqtyset'];
    xroword = json['xroword'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['xitem'] = xitem;
    data['xdesc'] = xdesc;
    data['xlong'] = xlong;
    data['xlinks'] = xlinks;
    data['xcatful'] = xcatful;
    data['xrate'] = xrate;
    data['xqtyset'] = xqtyset;
    data['xroword'] = xroword;
    return data;
  }
}
