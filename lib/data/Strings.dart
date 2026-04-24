import 'dart:io';

class Strings {
  Strings._();

  static const accountName = "GJOneStudio";

  static const accountEmail = "gj1studio@gmail.com";

  static const appName = "Birthday Status Wishes Quotes";

  static const mailAppName ="Birthday%20Status%20Wishes%20Quotes";

  static const iosAppId = "1522542709";

  static const iosAdmobAppId = "ca-app-pub-8179797674906935~7318224494";

  static const iosAdmobBannerId = "ca-app-pub-8179797674906935/9520881853";
  
  static const iosAdmobInterstitialId = "ca-app-pub-8179797674906935/2259493022";

  static const iosAdmobNativeId = "ca-app-pub-8179797674906935/3381003000";

  static const iosAdmobRewardedId = "ca-app-pub-8179797674906935/6007166344";


  static const androidAdmobAppId = "ca-app-pub-8179797674906935~3897889625";

  static const androidAdmobBannerId = "ca-app-pub-8179797674906935/6332481270";
  
  static const androidAdmobInterstitialId = "ca-app-pub-8179797674906935/3706317930";

  static const androidAdmobNativeId = "ca-app-pub-8179797674906935/1080154590";

  static const androidAdmobRewardedId = "ca-app-pub-8179797674906935/2393236260";

  static const testDevice = 'a835aea0489176f272e2d174b8d921ca';


  

  static String appUrl = Platform.isAndroid
      ? "https://play.google.com/store/apps/details?id=com.rrj_psj.good_morning_sms"
      : "https://apps.apple.com/us/app/-/id${Strings.iosAppId}";

  static String accountUrl = Platform.isAndroid
      ? "https://play.google.com/store/apps/developer?id=Festival+Messages+SMS"
      : "https://apps.apple.com/us/developer/sonam-jain/id1440118616";

  static const String mailContent ='mailto:sonamjain2810@yahoo.com?subject=feedback%20from%20${Strings.mailAppName}&body=Your%20Apps%20Rocks!!';

  static String shareAppText =
      "Hey I have found this amazing app for you.\nHave a look on\n${Strings.appName}\n${Strings.appUrl}";


}
