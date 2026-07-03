class MealsListData {
  MealsListData({
    this.imagePath =
        '',
    this.titleTxt =
        '',
    this.startColor =
        '',
    this.endColor =
        '',
    this.meals,
    this.kacl =
        0,
  });

  String
      imagePath;
  String
      titleTxt;
  String
      startColor;
  String
      endColor;
  List<String>?
      meals;
  int kacl;

  static List<MealsListData>
      tabIconsList =
      <MealsListData>[
    MealsListData(
      imagePath: '',
      titleTxt: 'Pending',
      kacl: 525,
      meals: <String>[
        'April'
      ],
      startColor: '#FA7D82',
      endColor: '#FFB295',
    ),
    MealsListData(
      imagePath: '',
      titleTxt: 'Pending',
      kacl: 602,
      meals: <String>[
        'May'
      ],
      startColor: '#738AE6',
      endColor: '#5C5EDD',
    ),
    MealsListData(
      imagePath: '',
      titleTxt: 'Due',
      kacl: 10,
      meals: <String>[
        'June'
      ],
      startColor: '#FE95B6',
      endColor: '#FF5287',
    ),
    MealsListData(
      imagePath: '',
      titleTxt: 'Due',
      kacl: 10,
      meals: <String>[
        'July'
      ],
      startColor: '#6F72CA',
      endColor: '#1E1466',
    ),
  ];
}
