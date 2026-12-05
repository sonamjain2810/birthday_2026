// Package Name : top.latest.birthday.wishes.shayari.quotes.messages.images.gif.videos.creator
import 'dart:async';
import 'BirthdayPoemScreen.dart';
import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:birthday_2026/utils/pass_data_between_screens.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'AdManager/ad_manager.dart';
import 'Enums/project_routes_enum.dart';
import 'MyDrawer.dart';
import 'Singleton/project_manager.dart';
import 'utils/SizeConfig.dart';
import 'widgets/FullBannerWidget1.dart';

// Height = 8.96
// Width = 4.14

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    implements ProjectListener, AdListener {
  String _authStatus = 'Unknown';

  BannerAd? _bannerAd;
  ProjectManager projectManager = ProjectManager.instance;
  AdManager adManager = AdManager.instance;

  @override
  void initState() {
    super.initState();

    // Hook up singletons synchronously.
    projectManager.listener = this;
    adManager.adListener = this;
    projectManager.startApp();

    // ATT + MobileAds must run AFTER the first frame or iOS silently denies
    // the ATT prompt and ads crash in release mode on real devices.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await initPlugin();
      } catch (e) {
        debugPrint('ATT init failed: $e');
      }
      try {
        adManager.loadAdsInAdManager();
        loadBannerAd();
      } catch (e) {
        debugPrint('Ad manager init failed: $e');
      }
    });
  }

  void loadBannerAd() {
    _bannerAd = adManager.loadBannerAd(
      BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint("Banner Ad Loaded");

          setState(() {});
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint("Banner Failed: ${error.message}");
          ad.dispose();
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();

    debugPrint("Home Page: Dispose Called");
    projectManager.listener = null;
    adManager.adListener = null;
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> initPlugin() async {
    final TrackingStatus status =
        await AppTrackingTransparency.trackingAuthorizationStatus;
    setState(() => _authStatus = '$status');
    // If the system can show an authorization request dialog
    if (status == TrackingStatus.notDetermined) {
      // Show a custom explainer dialog before the system dialog
      await showCustomTrackingDialog(context);
      // Wait for dialog popping animation
      await Future.delayed(const Duration(milliseconds: 200));
      // Request system's tracking authorization dialog
      final TrackingStatus status =
          await AppTrackingTransparency.requestTrackingAuthorization();
      setState(() => _authStatus = '$status');
    }

    final uuid = await AppTrackingTransparency.getAdvertisingIdentifier();
    debugPrint("UUID: $uuid");
  }

  Future<void> showCustomTrackingDialog(
    BuildContext context,
  ) async => await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      title: const Text('Dear User'),
      content: Text(
        'We care about your privacy and data security. We keep this app free by showing ads. '
        'Can we continue to use your data to tailor ads for you?\n\nYou can change your choice anytime in the app settings. '
        'Our partners will collect data and use a unique identifier on your device to show you ads.',
        style: Theme.of(context).textTheme.bodySmall,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Continue', style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home Page",
          style: Theme.of(context).appBarTheme.toolbarTextStyle,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(1.93 * SizeConfig.widthMultiplier),
              child: Column(
                children: <Widget>[
                  FullBannerWidget1(
                    headingText: "Birthday Quotes Messages",
                    assetsImagePath: "assets/1.png",
                    ontap: () {
                      print("Click on Birthday Quotes Messages");
                      ProjectManager.instance.clickOnButton(
                        ProjectRoutes.messagesList.toString(),
                        PassDataBetweenScreens("1", "1"),
                      );
                    },
                  ),
                  Divider(),

                  FullBannerWidget1(
                    headingText: "Birthday Quotes Gifs",
                    assetsImagePath: "assets/BirthdayGif.gif",
                    ontap: () {
                      print("Click on Birthday Quotes GIFs");
                      ProjectManager.instance.clickOnButton(
                                    ProjectRoutes.gifsList.toString(),
                                    
                                  );
                    },
                  ),

                  Divider(),

                  // Display Native Ads
                  FullBannerWidget1(
                    headingText: "Birthday Quotes Images",
                    assetsImagePath: "assets/2.png",
                    ontap: () {
                      print("Click on Birthday Quotes Images");
                      ProjectManager.instance.clickOnButton(
                                    ProjectRoutes.imagesList.toString(),
                                    
                                  );
                    },
                  ),

                  Divider(),

                  FullBannerWidget1(
                    headingText: "Birthday Quotes Shayari",
                    assetsImagePath: "assets/3.png",
                    ontap: () {
                      print("Click on Birthday Shayari");
                      ProjectManager.instance.clickOnButton(
                                    ProjectRoutes.shayariList.toString(),
                                    
                                  );
                    },
                  ),

                  Divider(),

                  FullBannerWidget1(
                    headingText: "Generate Birthday Memes",
                    assetsImagePath: "assets/4.png",
                    ontap: () {
                      print("Click on Birthday Meme");
                      ProjectManager.instance.clickOnButton(
                                    ProjectRoutes.memeGenerator.toString(),
                                    
                                  );
                    },
                  ),

                  Divider(),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: _bannerAd == null
          ? const SizedBox()
          : SizedBox(
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
      drawer: MyDrawer(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const BirthdayPoemScreen(),
            ),
          );
        },
        icon: const Icon(Icons.auto_awesome),
        label: const Text('AI Wish'),
        backgroundColor: const Color(0xFFAB47BC),
        foregroundColor: Colors.white,
      ),
    );
  }

  @override
  void moveToScreen(String s, [PassDataBetweenScreens? object]) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      Navigator.of(context).pushNamed(s, arguments: object);
    });
  }

  @override
  void moveToScreenAfterAd(String s, [PassDataBetweenScreens? object]) {
    Navigator.of(context).pushNamed(s, arguments: object);
  }

  @override
  void showAd(String s, [PassDataBetweenScreens? object]) {
    AdManager.instance.showInterstitialAd(s, object);
  }
}
