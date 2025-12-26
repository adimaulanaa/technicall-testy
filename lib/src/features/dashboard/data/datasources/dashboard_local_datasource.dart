import 'package:shared_preferences/shared_preferences.dart';
import 'package:technical_test/src/features/dashboard/data/models/dashboard_model.dart';

abstract class DashboardLocalDataSource {
  Future<DashboardModel> get();
  Future<bool> checkin();
  Future<bool> checkout();
}

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  DashboardLocalDataSourceImpl();

  @override
  Future<DashboardModel> get() async {
    final prefs = await SharedPreferences.getInstance();
    String sayHello = getGreeting();
    String? checkin = prefs.getString("checkin");
    String? checkout = prefs.getString("checkout");

    return DashboardModel(
      gritting: sayHello,
      checkin: checkin,
      checkout: checkout,
    );
  }

  @override
  Future<bool> checkin() {
    // TODO: implement checkin
    throw UnimplementedError();
  }

  @override
  Future<bool> checkout() {
    // TODO: implement checkout
    throw UnimplementedError();
  }
}

String getGreeting() {
  final hour = DateTime.now().hour;

  if (hour >= 4 && hour < 12) {
    return 'Selamat pagi';
  } else if (hour >= 12 && hour < 15) {
    return 'Selamat siang';
  } else if (hour >= 15 && hour < 18) {
    return 'Selamat sore';
  } else {
    return 'Selamat malam';
  }
}
