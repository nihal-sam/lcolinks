class Area {
  String?
      area;
  String?
      cCount;
  int?
      cAmt;
  String?
      cDC;
  String?
      cSP;
  String?
      cBal;
  int?
      cTot;
  String?
      iCount;
  int?
      iAmt;
  String?
      bCount;
  int?
      bAmt;

  Area(
      {this.area,
      this.cCount,
      this.cAmt,
      this.cDC,
      this.cSP,
      this.cBal,
      this.cTot,
      this.iCount,
      this.iAmt,
      this.bCount,
      this.bAmt});

  Area.fromJson(
      Map<String, dynamic> json) {
    area =
        json['Area'];
    cCount =
        json['CCount'];
    cAmt =
        json['CAmt'];
    cDC =
        json['CDC'];
    cSP =
        json['CSP'];
    cBal =
        json['CBal'];
    cTot =
        json['CTot'];
    iCount =
        json['ICount'];
    iAmt =
        json['IAmt'];
    bCount =
        json['BCount'];
    bAmt =
        json['BAmt'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['Area'] =
        this.area;
    data['CCount'] =
        this.cCount;
    data['CAmt'] =
        this.cAmt;
    data['CDC'] =
        this.cDC;
    data['CSP'] =
        this.cSP;
    data['CBal'] =
        this.cBal;
    data['CTot'] =
        this.cTot;
    data['ICount'] =
        this.iCount;
    data['IAmt'] =
        this.iAmt;
    data['BCount'] =
        this.bCount;
    data['BAmt'] =
        this.bAmt;
    return data;
  }
}

class CCard {
  String?
      area;
  int?
      active;
  int?
      paid;
  int?
      advPaid;
  int?
      upproc;
  int?
      omf;
  int?
      pending;
  int?
      unpcardpnd;

  CCard(
      {this.area,
      this.active,
      this.paid,
      this.advPaid,
      this.upproc,
      this.omf,
      this.pending,
      this.unpcardpnd});

  CCard.fromJson(
      Map<String, dynamic> json) {
    area =
        json['Area'];
    active =
        json['Active'];
    paid =
        json['Paid'];
    advPaid =
        json['advPaid'];
    upproc =
        json['upproc'];
    omf =
        json['omf'];
    pending =
        json['pending'];
    unpcardpnd =
        json['unpcardpnd'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['Area'] =
        this.area;
    data['Active'] =
        this.active;
    data['Paid'] =
        this.paid;
    data['advPaid'] =
        this.advPaid;
    data['upproc'] =
        this.upproc;
    data['omf'] =
        this.omf;
    data['pending'] =
        this.pending;
    data['unpcardpnd'] =
        this.unpcardpnd;
    return data;
  }
}

class Mso {
  String?
      area;
  int?
      active;
  int?
      paid;
  int?
      advPaid;
  int?
      upproc;
  int?
      omf;
  int?
      pending;
  int?
      unpcardpnd;

  Mso(
      {this.area,
      this.active,
      this.paid,
      this.advPaid,
      this.upproc,
      this.omf,
      this.pending,
      this.unpcardpnd});

  Mso.fromJson(
      Map<String, dynamic> json) {
    area =
        json['Area'];
    active =
        json['Active'];
    paid =
        json['Paid'];
    advPaid =
        json['advPaid'];
    upproc =
        json['upproc'];
    omf =
        json['omf'];
    pending =
        json['pending'];
    unpcardpnd =
        json['unpcardpnd'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['Area'] =
        this.area;
    data['Active'] =
        this.active;
    data['Paid'] =
        this.paid;
    data['advPaid'] =
        this.advPaid;
    data['upproc'] =
        this.upproc;
    data['omf'] =
        this.omf;
    data['pending'] =
        this.pending;
    data['unpcardpnd'] =
        this.unpcardpnd;
    return data;
  }
}
