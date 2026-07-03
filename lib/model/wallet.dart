class Transaction {
  int?
      wid;
  int?
      empid;
  String?
      company;
  String?
      area;
  String?
      credit;
  String?
      debit;
  String?
      balance;
  String?
      reference;
  String?
      description;
  String?
      note;
  String?
      voucherNo;
  String?
      voucherSS;
  String?
      voucherdate;
  String?
      approvedate;
  String?
      status;
  String?
      created;

  Transaction(
      {this.wid,
      this.empid,
      this.company,
      this.area,
      this.credit,
      this.debit,
      this.balance,
      this.reference,
      this.description,
      this.note,
      this.voucherNo,
      this.voucherSS,
      this.voucherdate,
      this.approvedate,
      this.status,
      this.created});

  Transaction.fromJson(
      Map<String, dynamic> json) {
    wid =
        json['wid'];
    empid =
        json['empid'];
    company =
        json['company'];
    area =
        json['area'];
    credit =
        json['credit'];
    debit =
        json['debit'];
    balance =
        json['balance'];
    reference =
        json['reference'];
    description =
        json['description'];
    note =
        json['note'];
    voucherNo =
        json['voucherNo'];
    voucherSS =
        json['voucherSS'];
    voucherdate =
        json['voucherdate'];
    approvedate =
        json['approvedate'];
    status =
        json['status'];
    created =
        json['created'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['wid'] =
        this.wid;
    data['empid'] =
        this.empid;
    data['company'] =
        this.company;
    data['area'] =
        this.area;
    data['credit'] =
        this.credit;
    data['debit'] =
        this.debit;
    data['balance'] =
        this.balance;
    data['reference'] =
        this.reference;
    data['description'] =
        this.description;
    data['note'] =
        this.note;
    data['voucherNo'] =
        this.voucherNo;
    data['voucherSS'] =
        this.voucherSS;
    data['voucherdate'] =
        this.voucherdate;
    data['approvedate'] =
        this.approvedate;
    data['status'] =
        this.status;
    data['created'] =
        this.created;
    return data;
  }
}

class Detail {
  int?
      colId;
  String?
      codeNo;
  String?
      billNo;
  String?
      paidFor;
  String?
      date;
  String?
      closeDate;
  String?
      descr;
  String?
      amount;
  String?
      concession;
  String?
      splDiscount;
  String?
      discount;
  String?
      total;
  String?
      balance;
  String?
      remarks;
  String?
      recBy;
  int?
      empid;
  String?
      paid;
  String?
      paytype;
  String?
      bank;
  String?
      payreff;
  String?
      status;
  String?
      apiPaidStatus;
  String?
      apiPaidDetail;
  String?
      onlinePaidStatus;
  String?
      onlinePaidDetail;
  String?
      created;
  String?
      modified;
  WCustomer?
      customer;

  Detail(
      {this.colId,
      this.codeNo,
      this.billNo,
      this.paidFor,
      this.date,
      this.closeDate,
      this.descr,
      this.amount,
      this.concession,
      this.splDiscount,
      this.discount,
      this.total,
      this.balance,
      this.remarks,
      this.recBy,
      this.empid,
      this.paid,
      this.paytype,
      this.bank,
      this.payreff,
      this.status,
      this.apiPaidStatus,
      this.apiPaidDetail,
      this.onlinePaidStatus,
      this.onlinePaidDetail,
      this.created,
      this.modified,
      this.customer});

  Detail.fromJson(
      Map<String, dynamic> json) {
    colId =
        json['ColId'];
    codeNo =
        json['CodeNo'];
    billNo =
        json['BillNo'];
    paidFor =
        json['PaidFor'];
    date =
        json['Date'];
    closeDate =
        json['CloseDate'];
    descr =
        json['Descr'];
    amount =
        json['Amount'];
    concession =
        json['Concession'];
    splDiscount =
        json['SplDiscount'];
    discount =
        json['Discount'];
    total =
        json['Total'];
    balance =
        json['Balance'];
    remarks =
        json['Remarks'];
    recBy =
        json['RecBy'];
    empid =
        json['Empid'];
    paid =
        json['Paid'];
    paytype =
        json['paytype'];
    bank =
        json['bank'];
    payreff =
        json['payreff'];
    status =
        json['Status'];
    apiPaidStatus =
        json['api_paid_status'];
    apiPaidDetail =
        json['api_paid_detail'];
    onlinePaidStatus =
        json['online_paid_status'];
    onlinePaidDetail =
        json['online_paid_detail'];
    created =
        json['Created'];
    modified =
        json['Modified'];
    customer = json['customer'] != null
        ? new WCustomer.fromJson(json['customer'])
        : null;
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['ColId'] =
        this.colId;
    data['CodeNo'] =
        this.codeNo;
    data['BillNo'] =
        this.billNo;
    data['PaidFor'] =
        this.paidFor;
    data['Date'] =
        this.date;
    data['CloseDate'] =
        this.closeDate;
    data['Descr'] =
        this.descr;
    data['Amount'] =
        this.amount;
    data['Concession'] =
        this.concession;
    data['SplDiscount'] =
        this.splDiscount;
    data['Discount'] =
        this.discount;
    data['Total'] =
        this.total;
    data['Balance'] =
        this.balance;
    data['Remarks'] =
        this.remarks;
    data['RecBy'] =
        this.recBy;
    data['Empid'] =
        this.empid;
    data['Paid'] =
        this.paid;
    data['paytype'] =
        this.paytype;
    data['bank'] =
        this.bank;
    data['payreff'] =
        this.payreff;
    data['Status'] =
        this.status;
    data['api_paid_status'] =
        this.apiPaidStatus;
    data['api_paid_detail'] =
        this.apiPaidDetail;
    data['online_paid_status'] =
        this.onlinePaidStatus;
    data['online_paid_detail'] =
        this.onlinePaidDetail;
    data['Created'] =
        this.created;
    data['Modified'] =
        this.modified;
    if (this.customer !=
        null) {
      data['customer'] = this.customer!.toJson();
    }
    return data;
  }
}

class WCustomer {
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

  WCustomer(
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
      this.modified});

  WCustomer.fromJson(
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
    return data;
  }
}
