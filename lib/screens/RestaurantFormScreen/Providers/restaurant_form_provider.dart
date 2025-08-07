import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';

class RestaurantFormProvider extends ChangeNotifier {
  final List<String> _currencies = [
    'USD',
    'INR',
    'EUR',
    'GBP',
    'JPY',
    'CNY',
    'CAD',
    'AUD'
  ];
  String _selectedCurrency = 'USD';

  List<String> get currencies => _currencies;
  String get selectedCurrency => _selectedCurrency;

  void setCurrency(String value) {
    _selectedCurrency = value;
    notifyListeners();
  }

  // type rsetuarnt
  List<String> typeResturantList = [
    'Cafe',
    'Fast Food',
    'Fine Dining',
    'Bakery'
  ];
  String uselectedTypeRes = '';

  void setTypeRes(String type) {
    uselectedTypeRes = type;
    notifyListeners();
  }

  //---------- checkboxes
  final List<String> _amenities = [
    'Kitchen Equipment',
    'Liquor License',
    'Outdoor seating',
    'Parking',
    'Security system',
    'FSSAI License',
    'Fire safety',
    'GST registration',
  ];

  final Set<String> _selectedAmenities = {};

  List<String> get amenities => _amenities;
  Set<String> get selectedAmenities => _selectedAmenities;

  void toggleAmenity(String name) {
    if (_selectedAmenities.contains(name)) {
      _selectedAmenities.remove(name);
    } else {
      _selectedAmenities.add(name);
    }
    notifyListeners();
  }

  bool isSelected(String name) => _selectedAmenities.contains(name);

// contact method
  final List<String> preferredContactMethods = [
    'Phone Call',
    'SMS',
    'Email',
    'WhatsApp',
    'Telegram',
    'Messenger',
    'In-App Chat',
    'Push Notification',
    'Schedule a Call',
  ];
  String preferCallTypes = '';

  void setpreferRes(String type) {
    preferCallTypes = type;
    notifyListeners();
  }

//resturant name
  String _restaName = "";
  String get restaName => _restaName;
  set setRestuarntData(String value) {
    _restaName = value;
    notifyListeners();
  }

  //location address
  String _adressName = "";
  String get adressName => _adressName;
  set setAdressData(String value) {
    _adressName = value;
    notifyListeners();
  }

//selling price
  String _sellPrice = "";
  String get sellPrice => _sellPrice;
  set setSellingData(String value) {
    _sellPrice = value;
    notifyListeners();
  }

//floor area
  String _floorArea = "";
  String get floorArea => _floorArea;

  set setFloorAreaData(String value) {
    _floorArea = value;
    notifyListeners();
  }

// seating capacity
  String _seatingCapacity = "";
  String get seatingCapacity => _seatingCapacity;

  set setSeatingCapacityData(String value) {
    _seatingCapacity = value;
    notifyListeners();
  }

  // number of floors
  String _numOfFloors = "";
  String get numOfFloors => _numOfFloors;

  set setNumberOfData(String value) {
    _numOfFloors = value;
    notifyListeners();
  }

//yearofOperation
  String _yearInOperation = "";
  String get yearInOperation => _yearInOperation;

  set setYearOFData(String value) {
    _yearInOperation = value;
    notifyListeners();
  }

  //current monthly revenue
  String _currentMonthlyRevenue = "";
  String get currentMonthlyRevenue => _currentMonthlyRevenue;

  set setCurrentMonData(String value) {
    _currentMonthlyRevenue = value;
    notifyListeners();
  }

  // current monthly operating costly
  String _currentMonthlyOperate = "";
  String get currentMonthlyOperate => _currentMonthlyOperate;

  set setCurrentMonOpearteData(String value) {
    _currentMonthlyOperate = value;
    notifyListeners();
  }

  //number of staff
  String _numberOfStaff = "";
  String get numberOfStaff => _numberOfStaff;

  set setNumberOfStaffData(String value) {
    _numberOfStaff = value;
    notifyListeners();
  }

  // business description
  String _businessDescription = "";
  String get businessDescription => _businessDescription;

  set setBusinessDescription(String value) {
    _businessDescription = value;
    notifyListeners();
  }

  //contact details
  String _contactName = "";
  String get contactName => _contactName;

  set setContactDetailsFun(String value) {
    _contactName = value;
    notifyListeners();
  }
}
