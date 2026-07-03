class Books {
  String?
      area;
  int?
      tot;
  String?
      due;

  Books(
      {this.area,
      this.tot,
      this.due});

  Books.fromJson(
      Map<String, dynamic> json) {
    area =
        json['area'];
    tot =
        json['tot'];
    due =
        json['due'];
  }

  Map<String, dynamic>
      toJson() {
    final Map<String, dynamic>
        data =
        new Map<String, dynamic>();
    data['area'] =
        this.area;
    data['tot'] =
        this.tot;
    data['due'] =
        this.due;
    return data;
  }
}
