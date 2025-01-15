import 'package:agbofy_merchant_app/core/models/ThemeError.dart';
import 'package:agbofy_merchant_app/core/models/User.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'constants.dart';
import 'models/Address.dart';
import 'models/Description.dart';
import 'models/Position.dart';
import 'models/Profile.dart';
import 'models/Shop.dart';
import 'models/Splash.dart';
import 'models/ThemeShop.dart';

class AppInit {
  static Box? _hiveSettingBox;
  static Box<Shop>? _hiveProfileShopBox;
  static Box<Profile>? _hiveProfileUserBox;

  static Future init() async {
    await Hive.initFlutter();
    Hive.registerAdapter<Profile>(ProfileAdapter());
    Hive.registerAdapter<User>(UserAdapter());
    Hive.registerAdapter<Splash>(SplashAdapter());
    Hive.registerAdapter<Description>(DescriptionAdapter());
    Hive.registerAdapter<ThemeShop>(ThemeShopAdapter());
    Hive.registerAdapter<Address>(AddressAdapter());
    Hive.registerAdapter<ThemeError>(ThemeErrorAdapter());
    Hive.registerAdapter<Position>(PositionAdapter());
    Hive.registerAdapter<Shop>(ShopAdapter());

    await Hive.openBox(boxSettings);
    await Hive.openBox<Profile>(Box_profile_user);
    await Hive.openBox<Shop>(Box_profile_shop);
  }

  static Box<Shop> get hiveProfileShopBox {
    _hiveProfileShopBox ??= Hive.box(Box_profile_shop);
    return _hiveProfileShopBox!;
  }

  static Box<Profile> get hiveProfileUserBox {
    _hiveProfileUserBox ??= Hive.box(Box_profile_user);
    return _hiveProfileUserBox!;
  }

  static Box get hiveSettingBox {
    _hiveSettingBox ??= Hive.box(boxSettings);
    return _hiveSettingBox!;
  }

  static void clearHive() {
    hiveSettingBox.clear();
    hiveProfileUserBox.clear();
    hiveProfileShopBox.clear();
  }
}
