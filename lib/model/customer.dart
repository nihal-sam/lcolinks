import 'package:flutter/material.dart';

class CustomerData {
  int?
      cusId;
  String?
      codeNo;
  String?
      name;
  String?
      nameTamil;
  String?
      area;
  String?
      contact;
  String?
      msoDetail;
  String?
      smartCard;
  String?
      verifySmartCard;
  String?
      status;
  String?
      created;
  String?
      modified;
  Adr?
      adr;
  Acc?
      acc;

  CustomerData(
      {this.cusId,
      this.codeNo,
      this.name,
      this.nameTamil,
      this.area,
      this.contact,
      this.msoDetail,
      this.smartCard,
      this.verifySmartCard,
      this.status,
      this.created,
      this.modified,
      this.adr,
      this.acc});

  CustomerData.fromJson(
      Map<String, dynamic> json) {
    cusId =
        json['CusId'];
    codeNo =
        json['CodeNo'];
    name =
        json['Name'];
    nameTamil =
        json['NameTamil'];
    area =
        json['Area'];
    contact =
        json['Contact'];
    msoDetail =
        json['MsoDetail'];
    smartCard =
        json['SmartCard'];
    verifySmartCard =
        json['VerifySmartCard'];
    status =
        json['Status'];
    created =
        json['Created'];
    modified =
        json['Modified'];
    adr = json['adr'] != null
        ? new Adr.fromJson(json['adr'])
        : null;
    acc = json['acc'] != null
        ? new Acc.fromJson(json['acc'])
        : null;
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['CusId'] =
        this.cusId;
    data['CodeNo'] =
        this.codeNo;
    data['Name'] =
        this.name;
    data['NameTamil'] =
        this.nameTamil;
    data['Area'] =
        this.area;
    data['Contact'] =
        this.contact;
    data['MsoDetail'] =
        this.msoDetail;
    data['SmartCard'] =
        this.smartCard;
    data['VerifySmartCard'] =
        this.verifySmartCard;
    data['Status'] =
        this.status;
    data['Created'] =
        this.created;
    data['Modified'] =
        this.modified;
    if (this.adr !=
        null) {
      data['adr'] = this.adr!.toJson();
    }
    if (this.acc !=
        null) {
      data['acc'] = this.acc!.toJson();
    }
    return data;
  }
}

class Adr {
  int?
      addId;
  String?
      codeNo;
  String?
      strSlNO;
  String?
      newSno;
  String?
      houseNo;
  String?
      strName;
  String?
      doorNo;
  String?
      newNO;
  String?
      oldNO;
  String?
      block;
  int?
      floor;
  String?
      cInfo;
  String?
      laneInfo;
  String?
      additionalLine;
  String?
      side;
  String?
      locality;

  Adr(
      {this.addId,
      this.codeNo,
      this.strSlNO,
      this.newSno,
      this.houseNo,
      this.strName,
      this.doorNo,
      this.newNO,
      this.oldNO,
      this.block,
      this.floor,
      this.cInfo,
      this.laneInfo,
      this.additionalLine,
      this.side,
      this.locality});

  Adr.fromJson(
      Map<String, dynamic> json) {
    addId =
        json['AddId'];
    codeNo =
        json['CodeNo'];
    strSlNO =
        json['StrSlNO'];
    newSno =
        json['NewSno'];
    houseNo =
        json['HouseNo'];
    strName =
        json['StrName'];
    doorNo =
        json['DoorNo'];
    newNO =
        json['NewNO'];
    oldNO =
        json['OldNO'];
    block =
        json['Block'];
    floor =
        json['Floor'];
    cInfo =
        json['CInfo'];
    laneInfo =
        json['LaneInfo'];
    additionalLine =
        json['AdditionalLine'];
    side =
        json['Side'];
    locality =
        json['Locality'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['AddId'] =
        this.addId;
    data['CodeNo'] =
        this.codeNo;
    data['StrSlNO'] =
        this.strSlNO;
    data['NewSno'] =
        this.newSno;
    data['HouseNo'] =
        this.houseNo;
    data['StrName'] =
        this.strName;
    data['DoorNo'] =
        this.doorNo;
    data['NewNO'] =
        this.newNO;
    data['OldNO'] =
        this.oldNO;
    data['Block'] =
        this.block;
    data['Floor'] =
        this.floor;
    data['CInfo'] =
        this.cInfo;
    data['LaneInfo'] =
        this.laneInfo;
    data['AdditionalLine'] =
        this.additionalLine;
    data['Side'] =
        this.side;
    data['Locality'] =
        this.locality;
    return data;
  }
}

class Acc {
  int?
      accId;
  String?
      codeNo;
  String?
      amount;
  String?
      pendingDue;
  int?
      balance;
  int?
      subscription;
  String?
      installation;
  String?
      concession;
  String?
      remark;
  String?
      tmpStatus;
  String?
      reason;
  String?
      information;
  String?
      additionalLine;
  String?
      package;
  String?
      msoname;
  String?
      followOn;
  String?
      followNote;

  Acc(
      {this.accId,
      this.codeNo,
      this.amount,
      this.pendingDue,
      this.balance,
      this.subscription,
      this.installation,
      this.concession,
      this.remark,
      this.tmpStatus,
      this.reason,
      this.information,
      this.additionalLine,
      this.package,
      this.msoname,
      this.followOn,
      this.followNote});

  Acc.fromJson(
      Map<String, dynamic> json) {
    accId =
        json['AccId'];
    codeNo =
        json['CodeNo'];
    amount =
        json['Amount'];
    pendingDue =
        json['PendingDue'];
    balance =
        json['Balance'];
    subscription =
        json['Subscription'];
    installation =
        json['Installation'];
    concession =
        json['Concession'];
    remark =
        json['Remark'];
    tmpStatus =
        json['TmpStatus'];
    reason =
        json['Reason'];
    information =
        json['Information'];
    additionalLine =
        json['AdditionalLine'];
    package =
        json['package'];
    msoname =
        json['msoname'];
    followOn =
        json['FollowOn'];
    followNote =
        json['FollowNote'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['AccId'] =
        this.accId;
    data['CodeNo'] =
        this.codeNo;
    data['Amount'] =
        this.amount;
    data['PendingDue'] =
        this.pendingDue;
    data['Balance'] =
        this.balance;
    data['Subscription'] =
        this.subscription;
    data['Installation'] =
        this.installation;
    data['Concession'] =
        this.concession;
    data['Remark'] =
        this.remark;
    data['TmpStatus'] =
        this.tmpStatus;
    data['Reason'] =
        this.reason;
    data['Information'] =
        this.information;
    data['AdditionalLine'] =
        this.additionalLine;
    data['package'] =
        this.package;
    data['msoname'] =
        this.msoname;
    data['FollowOn'] =
        this.followOn;
    data['FollowNote'] =
        this.followNote;
    return data;
  }
}

class Pending {
  int?
      id;
  String?
      desc;
  String?
      fdate;
  int?
      amount;
  int?
      concession;
  int?
      total;
  bool
      isSelected =
      true;
  MaterialColor
      slectColor =
      Colors.grey;
  Pending(
      {this.id,
      this.desc,
      this.fdate,
      this.amount,
      this.concession,
      this.total});

  Pending.fromJson(
      Map<String, dynamic> json) {
    id =
        json['id'];
    desc =
        json['desc'];
    fdate =
        json['fdate'];
    amount =
        json['amount'];
    concession =
        json['concession'];
    total =
        json['total'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['id'] =
        this.id;
    data['desc'] =
        this.desc;
    data['fdate'] =
        this.fdate;
    data['amount'] =
        this.amount;
    data['concession'] =
        this.concession;
    data['total'] =
        this.total;
    return data;
  }
}

class Bill {
  String?
      billNo;
  String?
      date;
  String?
      amt;
  String?
      payType;

  Bill({
    this.billNo,
    this.date,
    this.amt,
    this.payType,
  });

  Bill.fromJson(
      Map<String, dynamic> json) {
    billNo =
        json['BillNo'];
    date =
        json['Date'];
    amt =
        json['Amount'];
    payType =
        json['paytype'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['BillNo'] =
        this.billNo;
    data['Date'] =
        this.date;
    data['Amount'] =
        this.amt;
    data['paytype'] =
        this.payType;
    return data;
  }
}

class Comp {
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

  Comp(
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
      this.modified});

  Comp.fromJson(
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
    return data;
  }
}
