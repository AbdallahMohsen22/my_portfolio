class ProjectUtils {
  final String image;
  final String title;
  final String subtitle;
  final String? androidLink;
  final String? iosLink;
  final String? webLink;

  ProjectUtils({
    required this.image,
    required this.title,
    required this.subtitle,
    this.androidLink,
    this.iosLink,
    this.webLink,
  });
}

// ###############
// HOBBY PROJECTS
List<ProjectUtils> hobbyProjectUtils = [
  ProjectUtils(
    image: 'assets/images/projects/sila.png',
    title: 'Sila Mart سيلا مارت',
    subtitle:
    'Sila Mart Online Supermarket for Online Shopping.',

    iosLink:
    'https://apps.apple.com/eg/app/sila-mart-%D8%B3%D9%8A%D9%84%D8%A7-%D9%85%D8%A7%D8%B1%D8%AA/id1530749900?platform=iphone',
  ),
  ProjectUtils(
    image: 'assets/images/projects/1.png',
    title: 'English Learning App',
    subtitle:
        'This is a comprehensive English learning app for practicing and competing with each other.',
    androidLink:
        'https://play.google.com/store/apps/details?id=com.shohatech.eduza',
  ),
  // ProjectUtils(
  //   image: 'assets/images/projects/02.png',
  //   title: 'English Dictionary App',
  //   subtitle:
  //       'This is a dictionary application for English learners to easily look up word definitions.',
  //   androidLink:
  //       'https://play.google.com/store/apps/details?id=com.shohatech.eduza_eng_dictionary',
  //   iosLink:
  //       "https://apps.apple.com/us/app/eduza-english-dictionary/id6443770339",
  // ),
  // ProjectUtils(
  //     image: 'assets/images/projects/03.png',
  //     title: 'Pocket Dictionary',
  //     subtitle:
  //         'This is a word memorising app to save and play your own words as quizes',
  //     androidLink:
  //         'https://play.google.com/store/apps/details?id=com.shohruhak.eng_pocket_dictionary',
  //     iosLink:
  //         'https://apps.apple.com/tr/app/pocket-dictionary-1/id6447465115'),
  // ProjectUtils(
  //   image: 'assets/images/projects/04.png',
  //   title: 'Tasbeeh Counter',
  //   subtitle:
  //       'This is a simple dzikr counter app for muslims with persistent storage',
  //   androidLink:
  //       'https://play.google.com/store/apps/details?id=com.shohatech.tasbeeh',
  // ),
  // ProjectUtils(
  //   image: 'assets/images/projects/05.png',
  //   title: 'Todo App',
  //   subtitle: 'This is a simple task management app with persistent storage',
  //   androidLink:
  //       'https://play.google.com/store/apps/details?id=com.shohatech.todo',
  //   iosLink: "https://apps.apple.com/us/app/eduza-todo/id6443970333",
  // ),
  // ProjectUtils(
  //   image: 'assets/images/projects/06.png',
  //   title: 'NotePad App',
  //   subtitle: 'This is a note taking app for MacOS and Android',
  //   androidLink:
  //       'https://play.google.com/store/apps/details?id=com.shohatech.notepad',
  //   iosLink: 'https://apps.apple.com/us/app/eduza-notepad/id6443973859',
  // ),
];

// ###############
// WORK PROJECTS
List<ProjectUtils> workProjectUtils = [
  ProjectUtils(
    image: 'assets/images/projects/nour_gomla.png',
    title: 'Nour Gomla',
    subtitle:
    'Nour gomla for wholesale, now you can buy all your items with ease and comfort with many features to bring you the best of what you are looking for.',
    iosLink:
    "https://apps.apple.com/eg/app/%D9%86%D9%88%D8%B1-%D8%AC%D9%85%D9%84%D8%A9/id1582877527?platform=iphone",
  ),

  ProjectUtils(
    image: 'assets/images/projects/taybat.png',
    title: 'طيبات للمواد الغذائية',
    subtitle:
    'The Tayebat app offers a wide range of consumer goods and restaurant supplies.',
    iosLink:
    "https://apps.apple.com/eg/app/%D8%B7%D9%8A%D8%A8%D8%A7%D8%AA-%D9%84%D9%84%D9%85%D9%88%D8%A7%D8%AF-%D8%A7%D9%84%D8%BA%D8%B0%D8%A7%D8%A6%D9%8A%D8%A9/id6462309380",
  ),
  ProjectUtils(
    image: 'assets/images/projects/elga3an.png',
    title: 'Elga3an Restaurant',
    subtitle:
    'Elga3an Restaurant Chain welcomes you through its app. Enjoy a variety of meals and dishes.',
    androidLink:
    "https://play.google.com/store/apps/details?id=com.elgaan.elgaan",
    iosLink:
    "https://apps.apple.com/eg/app/%D8%A7%D9%84%D8%AC%D8%B9%D8%A7%D9%86/id6462795020?platform=iphone",
  ),

  ProjectUtils(
    image: 'assets/images/projects/gomla_plus.png',
    title: 'Gomla plus',
    subtitle:
    'Gomla plus allows everyone to choose from a wide variety of high-quality local and international products and brands at the best prices and various and safe paid options.',
    iosLink:
    "https://apps.apple.com/eg/app/gomla-plus/id6502082082?platform=iphone",
  ),

  ProjectUtils(
    image: 'assets/images/projects/kazaband.png',
    title: 'Kazaband',
    subtitle:
    'Many exclusive offers await you.Home products are at your fingertips.Great discounts on many products. Fast delivery to all areas.',
    iosLink:
    "https://apps.apple.com/eg/app/%D9%83%D8%B0%D8%A7-%D8%A8%D9%86%D8%AF/id6477800975",
  ),

  ProjectUtils(
    image: 'assets/images/projects/iubito.png',
    title: 'iubito',
    subtitle:
    'The Iubito Shoe App is an app that aims to make the process of buying shoes online easier and more convenient for users.',
    iosLink:
    "https://apps.apple.com/eg/app/iubito/id6474490253?platform=iphone",
    androidLink:
    "https://play.google.com/store/apps/details?id=com.devetechno.iubitoeg",
  ),

  ProjectUtils(
    image: 'assets/images/projects/boyo3.png',
    title: 'Boyo3-بيوع',
    subtitle:
    'An app for browsing and posting ads for a wide range of products and services. Whether you are looking to buy or sell, boyo3 is your go-to marketplace for great deals on caravans, cars, motorcycles, tools, generators, and more.',
    iosLink:
    "https://apps.apple.com/eg/app/boyo3-%D8%A8%D9%8A%D9%88%D8%B9/id6714483143",
    androidLink:
    "https://play.google.com/store/apps/details?id=com.moharam.boyo3_v1",
  ),

  ProjectUtils(
    image: 'assets/images/projects/daily_wash.png',
    title: 'Daily Wash',
    subtitle:
    'The Daily Wash app is the one-stop solution for all your laundry needs. Whether you are too busy to drop off your laundry or simply want the convenience of doing your laundry without leaving home, the Daily Wash app has you covered. Our app connects you with local laundromats, providing a seamless experience from pickup to delivery.',
    iosLink:
    "https://apps.apple.com/eg/app/daily-wash/id6476965330",
    androidLink:
    "https://play.google.com/store/apps/details?id=com.daily_wash_client_v1",
  ),

  ProjectUtils(
    image: 'assets/images/projects/lavive.png',
    title: 'Lavive',
    subtitle:
    'Lavive - Delivering fresh, vacuum-sealed fruits, vegetables and juices!.',
    androidLink:
    "https://play.google.com/store/apps/details?id=com.vegesea.app",
  ),

  ProjectUtils(
    image: 'assets/images/projects/fresh_plus.png',
    title: 'Fresh Plus',
    subtitle:
    'The food delivery application is an innovative service that allows families and individuals to order food, vegetables, and fruits directly to arrive at their homes on the same day fresh. The application is characterized by ease of use, speed of delivery, and ensuring the quality of fresh products.',
    androidLink:
    "https://play.google.com/store/apps/details?id=com.obitoo.new_fresh_plus",
    iosLink:
    "https://apps.apple.com/eg/app/fresh-plus/id6736776738",
  ),

  ProjectUtils(
    image: 'assets/images/projects/booking_lab.png',
    title: 'بوكينج لاب Booking-Lab',
    subtitle:
    'Booking Lab is a place to book medical tests and find out the prices of medical tests in various laboratories. You can also learn about the test preparations that must be followed before the test. Booking Lab offers you the service of booking and testing with the best medical testing laboratories in Egypt, with discounts of up to 75%. With Booking Lab, book and get tested with peace of mind...your health is our priority.',
    androidLink:
    "https://play.google.com/store/apps/details?id=com.elmashriqandkhraman.bookinglab",
  ),

  // ProjectUtils(
  //   image: 'assets/images/projects/w01.png',
  //   title: 'English Brain Craft',
  //   subtitle:
  //       'This is an English learning app for students to learn English through various methods.',
  //   androidLink:
  //       'https://play.google.com/store/apps/details?id=kr.co.evolcano.donotstudy',
  //   iosLink:
  //       "https://apps.apple.com/kr/app/%EC%98%81%EC%96%B4%EB%A8%B8%EB%A6%AC-%EA%B3%B5%EC%9E%91%EC%86%8C/id1507102714",
  // ),
  // ProjectUtils(
  //   image: 'assets/images/projects/w02.png',
  //   title: 'Online Shop Web App',
  //   subtitle:
  //       'This is a responsive online shop web application for car engine oil.',
  //   webLink: 'https://www.elo.best',
  // ),
  // ProjectUtils(
  //   image: 'assets/images/projects/w03.jpeg',
  //   title: 'Advertisement Management System',
  //   subtitle:
  //       'This is an Advertisement Management System to buy, sell, and manage advertisement.',
  //   webLink: 'https://www.externally.unavailable.project',
  // ),
];
