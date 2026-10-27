class SnsLinks {
  static const String github = "https://github.com/AbdallahMohsen22";
  static const String linkedIn = "https://www.linkedin.com/in/abdallah-mohsen-112329363/";
  static const String facebook = "https://www.facebook.com/share/16FAJpuHDu/";
  static const String instagram = "https://www.instagram.com/abdallah_mo7sen?igsh=MXB1Yzc2eGRqMjNx";
  static const String telegram = "https://telegram.me/AbdallahMohsen22";
  static const String cv =
      "https://drive.google.com/file/d/1sX1l6fIXk68rfB7DDD78dxItBaETlTAg/view?usp=drive_link";
}

class SocialLink {
  final String label;
  final String icon;
  final String url;
  const SocialLink(this.label, this.icon, this.url);
}

const List<SocialLink> socialLinks = [
  SocialLink('GitHub', 'assets/images/github.png', SnsLinks.github),
  SocialLink('LinkedIn', 'assets/images/linkedin.png', SnsLinks.linkedIn),
  SocialLink('Telegram', 'assets/images/telegram.png', SnsLinks.telegram),
  SocialLink('Instagram', 'assets/images/instagram.png', SnsLinks.instagram),
  SocialLink('Facebook', 'assets/images/facebook.png', SnsLinks.facebook),
];
