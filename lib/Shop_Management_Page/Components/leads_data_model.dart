class LeadsDataModel {
  String? xshopname;
  String? xshopaddress;
  String? xshoptype;
  String? xshopimg;
  String? xshopownername;
  String? xshopownernumber;
  String? xshopowneremail;
  String? xstate;
  String? xcity;
  String? xzip;

  LeadsDataModel(
      {this.xshopname,
      this.xshopaddress,
      this.xshoptype,
      this.xshopimg,
      this.xshopownername,
      this.xshopownernumber,
      this.xshopowneremail,
      this.xstate,
      this.xcity,
      this.xzip});

  LeadsDataModel.fromJson(Map<String, dynamic> json) {
    xshopname = json['xshopname'];
    xshopaddress = json['xshopaddress'];
    xshoptype = json['xshoptype'];
    xshopimg = json['xshopimg'];
    xshopownername = json['xshopownername'];
    xshopownernumber = json['xshopownernumber'];
    xshopowneremail = json['xshopowneremail'];
    xstate = json['xstate'];
    xcity = json['xcity'];
    xzip = json['xzip'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['xshopname'] = xshopname;
    data['xshopaddress'] = xshopaddress;
    data['xshoptype'] = xshoptype;
    data['xshopimg'] = xshopimg;
    data['xshopownername'] = xshopownername;
    data['xshopownernumber'] = xshopownernumber;
    data['xshopowneremail'] = xshopowneremail;
    data['xstate'] = xstate;
    data['xcity'] = xcity;
    data['xzip'] = xzip;
    return data;
  }
}
