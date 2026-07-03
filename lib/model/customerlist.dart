class Customer {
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
      status;
  int?
      accId;
  String?
      amount;
  String?
      pendingDue;
  int?
      balance;
  int?
      subscription;
  String?
      concession;
  int?
      pay;
  String?
      doorNo;
  String?
      package;
  int?
      floor;
  String?
      strName;
  String?
      block;
  String?
      newsno;

  Customer(
      {this.cusId,
      this.codeNo,
      this.name,
      this.nameTamil,
      this.area,
      this.contact,
      this.msoDetail,
      this.smartCard,
      this.status,
      this.accId,
      this.amount,
      this.pendingDue,
      this.balance,
      this.subscription,
      this.concession,
      this.pay,
      this.package,
      this.doorNo,
      this.floor,
      this.strName,
      this.block,
      this.newsno});

  Customer.fromJson(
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
    status =
        json['Status'];
    accId =
        json['AccId'];
    amount =
        json['Amount'];
    pendingDue =
        json['PendingDue'];
    balance =
        json['Balance'];
    subscription =
        json['Subscription'];
    concession =
        json['Concession'];
    pay =
        json['pay'];
    package =
        json['package'];
    doorNo =
        json['DoorNo'];
    floor =
        json['Floor'];
    strName =
        json['StrName'];
    block =
        json['Block'];
    newsno =
        json['NewSno'];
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
    data['Status'] =
        this.status;
    data['AccId'] =
        this.accId;
    data['Amount'] =
        this.amount;
    data['PendingDue'] =
        this.pendingDue;
    data['Balance'] =
        this.balance;
    data['Subscription'] =
        this.subscription;
    data['Concession'] =
        this.concession;
    data['pay'] =
        this.pay;
    data['DoorNo'] =
        this.doorNo;
    data['Floor'] =
        this.floor;
    data['StrName'] =
        this.strName;
    data['Block'] =
        this.block;
    data['package'] =
        this.package;
    data['NewSno'] =
        this.newsno;
    return data;
  }
}
