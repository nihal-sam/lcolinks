class Complaint {
  int?
      cid;
  String?
      cNo;
  String?
      type;
  String?
      details;
  String?
      codeNo;
  String?
      sTBNo;
  String?
      name;
  int?
      mobile;
  String?
      door;
  int?
      floor;
  String?
      flatno;
  String?
      flatname;
  String?
      street;
  String?
      streetno;
  String?
      area;
  String?
      prefereddate;
  String?
      prefertime;
  String?
      usernote;
  int?
      assignto;
  String?
      assigninfo;
  String?
      assigndate;
  String?
      workdetail;
  String?
      materialneed;
  String?
      materialused;
  String?
      faulttype;
  String?
      staffnote;
  String?
      closed;
  String?
      cusConfirm;
  String?
      feedback;
  String?
      fbNote;
  int?
      uid;
  String?
      stage;
  String?
      status;
  String?
      created;
  String?
      modified;
  String?
      assigned;

  Complaint(
      {this.cid,
      this.cNo,
      this.type,
      this.details,
      this.codeNo,
      this.sTBNo,
      this.name,
      this.mobile,
      this.door,
      this.floor,
      this.flatno,
      this.flatname,
      this.street,
      this.streetno,
      this.area,
      this.prefereddate,
      this.prefertime,
      this.usernote,
      this.assignto,
      this.assigninfo,
      this.assigndate,
      this.workdetail,
      this.materialneed,
      this.materialused,
      this.faulttype,
      this.staffnote,
      this.closed,
      this.cusConfirm,
      this.feedback,
      this.fbNote,
      this.uid,
      this.stage,
      this.status,
      this.created,
      this.modified,
      this.assigned});

  Complaint.fromJson(
      Map<String, dynamic> json) {
    cid =
        json['cid'];
    cNo =
        json['CNo'];
    type =
        json['type'];
    details =
        json['details'];
    codeNo =
        json['CodeNo'];
    sTBNo =
        json['STBNo'];
    name =
        json['name'];
    mobile =
        json['mobile'];
    door =
        json['door'];
    floor =
        json['floor'];
    flatno =
        json['flatno'];
    flatname =
        json['flatname'];
    street =
        json['street'];
    streetno =
        json['streetno'];
    area =
        json['area'];
    prefereddate =
        json['prefereddate'];
    prefertime =
        json['prefertime'];
    usernote =
        json['usernote'];
    assignto =
        json['assignto'];
    assigninfo =
        json['assigninfo'];
    assigndate =
        json['assigndate'];
    workdetail =
        json['workdetail'];
    materialneed =
        json['materialneed'];
    materialused =
        json['materialused'];
    faulttype =
        json['faulttype'];
    staffnote =
        json['staffnote'];
    closed =
        json['closed'];
    cusConfirm =
        json['cus_confirm'];
    feedback =
        json['feedback'];
    fbNote =
        json['fb_note'];
    uid =
        json['uid'];
    stage =
        json['stage'];
    status =
        json['status'];
    created =
        json['created'];
    modified =
        json['modified'];
    assigned =
        json['assigned'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['cid'] =
        this.cid;
    data['CNo'] =
        this.cNo;
    data['type'] =
        this.type;
    data['details'] =
        this.details;
    data['CodeNo'] =
        this.codeNo;
    data['STBNo'] =
        this.sTBNo;
    data['name'] =
        this.name;
    data['mobile'] =
        this.mobile;
    data['door'] =
        this.door;
    data['floor'] =
        this.floor;
    data['flatno'] =
        this.flatno;
    data['flatname'] =
        this.flatname;
    data['street'] =
        this.street;
    data['streetno'] =
        this.streetno;
    data['area'] =
        this.area;
    data['prefereddate'] =
        this.prefereddate;
    data['prefertime'] =
        this.prefertime;
    data['usernote'] =
        this.usernote;
    data['assignto'] =
        this.assignto;
    data['assigninfo'] =
        this.assigninfo;
    data['assigndate'] =
        this.assigndate;
    data['workdetail'] =
        this.workdetail;
    data['materialneed'] =
        this.materialneed;
    data['materialused'] =
        this.materialused;
    data['faulttype'] =
        this.faulttype;
    data['staffnote'] =
        this.staffnote;
    data['closed'] =
        this.closed;
    data['cus_confirm'] =
        this.cusConfirm;
    data['feedback'] =
        this.feedback;
    data['fb_note'] =
        this.fbNote;
    data['uid'] =
        this.uid;
    data['stage'] =
        this.stage;
    data['status'] =
        this.status;
    data['created'] =
        this.created;
    data['modified'] =
        this.modified;
    data['assigned'] =
        this.assigned;
    return data;
  }
}

class Technician {
  int?
      empid;
  String?
      name;
  String?
      technicianArea;
  String?
      accesspage;
  int?
      mobile;

  Technician(
      {this.empid,
      this.name,
      this.technicianArea,
      this.accesspage,
      this.mobile});

  Technician.fromJson(
      Map<String, dynamic> json) {
    empid =
        json['empid'];
    name =
        json['name'];
    technicianArea =
        json['technician_area'];
    accesspage =
        json['accesspage'];
    mobile =
        json['mobile'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['empid'] =
        this.empid;
    data['name'] =
        this.name;
    data['technician_area'] =
        this.technicianArea;
    data['accesspage'] =
        this.accesspage;
    data['mobile'] =
        this.mobile;
    return data;
  }
}

class Assign {
  int?
      cid;
  String?
      cNo;
  String?
      type;
  String?
      details;
  String?
      codeNo;
  String?
      name;
  String?
      street;
  String?
      area;
  int?
      assignto;
  String?
      usernote;

  Assign(
      {this.cid,
      this.cNo,
      this.type,
      this.details,
      this.codeNo,
      this.name,
      this.street,
      this.area,
      this.assignto,
      this.usernote});

  Assign.fromJson(
      Map<String, dynamic> json) {
    cid =
        json['cid'];
    cNo =
        json['CNo'];
    type =
        json['type'];
    details =
        json['details'];
    codeNo =
        json['CodeNo'];
    name =
        json['name'];
    street =
        json['street'];
    area =
        json['area'];
    assignto =
        json['assignto'];
    usernote =
        json['usernote'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['cid'] =
        this.cid;
    data['CNo'] =
        this.cNo;
    data['type'] =
        this.type;
    data['details'] =
        this.details;
    data['CodeNo'] =
        this.codeNo;
    data['name'] =
        this.name;
    data['street'] =
        this.street;
    data['area'] =
        this.area;
    data['assignto'] =
        this.assignto;
    data['usernote'] =
        this.usernote;
    return data;
  }
}

class WalletD {
  int?
      cid;
  String?
      cNo;
  String?
      type;
  String?
      details;
  String?
      codeNo;
  String?
      name;
  String?
      street;
  String?
      area;
  int?
      assignto;
  String?
      usernote;

  WalletD(
      {this.cid,
      this.cNo,
      this.type,
      this.details,
      this.codeNo,
      this.name,
      this.street,
      this.area,
      this.assignto,
      this.usernote});

  WalletD.fromJson(
      Map<String, dynamic> json) {
    cid =
        json['cid'];
    cNo =
        json['CNo'];
    type =
        json['type'];
    details =
        json['details'];
    codeNo =
        json['CodeNo'];
    name =
        json['name'];
    street =
        json['street'];
    area =
        json['area'];
    assignto =
        json['assignto'];
    usernote =
        json['usernote'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['cid'] =
        this.cid;
    data['CNo'] =
        this.cNo;
    data['type'] =
        this.type;
    data['details'] =
        this.details;
    data['CodeNo'] =
        this.codeNo;
    data['name'] =
        this.name;
    data['street'] =
        this.street;
    data['area'] =
        this.area;
    data['assignto'] =
        this.assignto;
    data['usernote'] =
        this.usernote;
    return data;
  }
}
