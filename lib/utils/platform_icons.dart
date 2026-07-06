import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

final Map<String, IconData> platformIcons = {


  'telegram': FontAwesomeIcons.telegram,
  'whatsapp': FontAwesomeIcons.whatsapp,
  'messenger': FontAwesomeIcons.facebookMessenger,
  'discord': FontAwesomeIcons.discord,
  'viber': FontAwesomeIcons.viber,
  'slack': FontAwesomeIcons.slack,
  'skype': FontAwesomeIcons.skype,
  'zoom': FontAwesomeIcons.video,
  'line': FontAwesomeIcons.commentDots,

  'facebook': FontAwesomeIcons.facebook,
  'instagram': FontAwesomeIcons.instagram,
  'youtube': FontAwesomeIcons.youtube,
  'tiktok': FontAwesomeIcons.tiktok,
  'twitter': FontAwesomeIcons.xTwitter,
  'x': FontAwesomeIcons.xTwitter,
  'linkedin': FontAwesomeIcons.linkedin,
  'reddit': FontAwesomeIcons.reddit,
  'snapchat': FontAwesomeIcons.snapchat,
  'pinterest': FontAwesomeIcons.pinterest,
  'threads': FontAwesomeIcons.threads,
  'twitch': FontAwesomeIcons.twitch,


  'google': FontAwesomeIcons.google,
  'gmail': FontAwesomeIcons.google,
  'google drive': FontAwesomeIcons.googleDrive,
  'drive': FontAwesomeIcons.googleDrive,
  'google photos': FontAwesomeIcons.google,
  'youtube music': FontAwesomeIcons.youtube,

  'microsoft': FontAwesomeIcons.microsoft,
  'outlook': FontAwesomeIcons.microsoft,
  'office': FontAwesomeIcons.microsoft,
  'onedrive': FontAwesomeIcons.microsoft,
  'excel': FontAwesomeIcons.fileExcel,
  'word': FontAwesomeIcons.fileWord,
  'powerpoint': FontAwesomeIcons.filePowerpoint,


  'apple': FontAwesomeIcons.apple,
  'icloud': FontAwesomeIcons.apple,
  'app store': FontAwesomeIcons.appStoreIos,

  'github': FontAwesomeIcons.github,
  'gitlab': FontAwesomeIcons.gitlab,
  'bitbucket': FontAwesomeIcons.bitbucket,
  'stackoverflow': FontAwesomeIcons.stackOverflow,
  'docker': FontAwesomeIcons.docker,
  'figma': FontAwesomeIcons.figma,
  'flutter': FontAwesomeIcons.flutter,
  'firebase': FontAwesomeIcons.fire,


  'chatgpt': FontAwesomeIcons.robot,
  'openai': FontAwesomeIcons.robot,
  'gemini': FontAwesomeIcons.google,
  'claude': FontAwesomeIcons.robot,
  'copilot': FontAwesomeIcons.microsoft,

  'spotify': FontAwesomeIcons.spotify,
  'amazon': FontAwesomeIcons.amazon,
  'prime video': FontAwesomeIcons.amazon,
  'disney': FontAwesomeIcons.play,

  'ebay': FontAwesomeIcons.ebay,
  'aliexpress': FontAwesomeIcons.cartShopping,
  'temu': FontAwesomeIcons.cartShopping,
  'shein': FontAwesomeIcons.bagShopping,

  'paypal': FontAwesomeIcons.paypal,
  'visa': FontAwesomeIcons.ccVisa,
  'mastercard': FontAwesomeIcons.ccMastercard,

  'steam': FontAwesomeIcons.steam,
  'epic': FontAwesomeIcons.gamepad,
  'epic games': FontAwesomeIcons.gamepad,
  'xbox': FontAwesomeIcons.xbox,
  'playstation': FontAwesomeIcons.playstation,

  'payme': Icons.account_balance_wallet,
  'click': Icons.touch_app,
  'uzum': Icons.shopping_bag,
  'uzum bank': Icons.account_balance,
  'uzum market': Icons.shopping_bag,
  'humans': Icons.sim_card,
  'beeline': Icons.network_cell,
  'ucell': Icons.network_cell,
  'mobiuz': Icons.network_cell,
  'uzmobile': Icons.network_cell,
};

IconData getPlatformIcon(String platform) {
  final text = platform.toLowerCase().trim();

  for (final entry in platformIcons.entries) {
    if (text.contains(entry.key)) {
      return entry.value;
    }
  }

  return Icons.key;
}