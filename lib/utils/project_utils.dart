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
    subtitle: 'Sila Mart Online Supermarket for Online Shopping.',
    iosLink:
        'https://apps.apple.com/eg/app/sila-mart-%D8%B3%D9%8A%D9%84%D8%A7-%D9%85%D8%A7%D8%B1%D8%AA/id1530749900?platform=iphone',
  ),

  ProjectUtils(
    image: 'assets/images/projects/04.png',
    title: 'Tasbeeh Counter',
    subtitle:
        'This is a simple dzikr counter app for muslims with persistent storage',
    androidLink:
        'https://play.google.com/store/apps/details?id=com.shohatech.tasbeeh',
  ),

  ProjectUtils(
    image: 'assets/images/projects/b_market.png',
    title: 'بي ماركت',
    subtitle:
        'The Bilal Market shopping app lets you choose from a wide range of high-quality products and brands at the best prices, with various secure paid options.',
    iosLink:
        'https://apps.apple.com/eg/app/%D8%A8%D9%8A-%D9%85%D8%A7%D8%B1%D9%83%D8%AA/id6501985466?platform=iphone',
  ),

  ProjectUtils(
    image: 'assets/images/projects/eltlaga.png',
    title: 'الثلاجة',
    subtitle:
        'The Fridge app allows everyone to choose from a wide selection of high-quality local and international products and brands at the best prices, along with various secure payment options. Do not miss a single opportunity with easy access to quick transactions.',
    iosLink:
        'https://apps.apple.com/eg/app/%D8%A7%D9%84%D8%AB%D9%84%D8%A7%D8%AC%D8%A9/id6499593785?platform=iphone',
  ),

  ProjectUtils(
    image: 'assets/images/projects/electro_mesr.png',
    title: 'الكترو مصر',
    subtitle:
        'Electro Misr is the first and largest store specializing in electronics and electrical appliances. You will find many products and exclusive offers.',
    iosLink:
        'https://apps.apple.com/eg/app/%D8%A7%D9%84%D9%83%D8%AA%D8%B1%D9%88-%D9%85%D8%B5%D8%B1/id6467556195?platform=iphone',
  ),

  ProjectUtils(
    image: 'assets/images/projects/cylia.png',
    title: 'Cylia',
    subtitle:
        'The largest selection of womens products and exclusive offers. The shopping app lets you choose from a wide variety of high-quality products at the best prices, as well as various secure paid options.Do not miss out on any opportunity with easy access to fast transactions.',
    iosLink: 'https://apps.apple.com/eg/app/cylia/id6502105540?platform=iphone',
  ),

  ProjectUtils(
    image: 'assets/images/projects/hezaa.png',
    title: 'Hezaa',
    subtitle:
        'The largest selection of products and exclusive offers. The shopping app lets you choose from a wide variety of high-quality products at the best prices.',
    iosLink: 'https://apps.apple.com/eg/app/hezaa/id6474489046?platform=iphone',
  ),

  // ProjectUtils(
  //   image: 'assets/images/projects/sindbad.png',
  //   title: 'Sindbad',
  //   subtitle:
  //   "Sindbad is Your first destination for advertising your upcoming trip and receiving purchase orders from abroad. Advertise your upcoming trip and receive purchase orders from those interested in purchasing from the country you'll be traveling to, and easily earn extra income.",
  //   ),
];

// ###############
// WORK PROJECTS
List<ProjectUtils> workProjectUtils = [
  ProjectUtils(
    image: 'assets/images/projects/tech_track.png',
    title: 'TechsupTimeTrack',
    subtitle:
        'The official mobile app for TechsupTrack, a powerful time-tracking program for staying productive and tracking every activity you do throughout the day. Great for individuals to track time, manage tasks, and improve productivity, and also great for teams so everyone is accountable and tracks where their time goes each day. TechsupTimeTrack is a to-do list tool for easily and accurately tracking the time spent on each activity. It is designed to track all activities in real time instead of guessing how much time you spend on each task.',
    iosLink: "https://apps.apple.com/us/app/techsuptimetrack/id1367895784",
    androidLink:
        "https://play.google.com/store/apps/details?id=techsuptime.track",
  ),
  ProjectUtils(
    image: 'assets/images/projects/tamam_attendance.png',
    title: 'Tamam Attendance',
    subtitle:
        'Tamam is a leading attendance management application in Saudi Arabia. It allows employees to record their attendance through facial recognition and GPS tracking, ensuring accurate attendance records and compliance with labor laws. The app provides real-time attendance monitoring, detailed attendance reports, and seamless integration with HR systems.',
    //iosLink: "https://apps.apple.com/us/app/techsuptimetrack/id1367895784",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.techsup.tamam_app",
  ),
  ProjectUtils(
    image: 'assets/images/projects/booking_lab.png',
    title: 'بوكينج لاب Booking-Lab',
    subtitle:
        'Booking Lab is a place to book medical tests and find out the prices of medical tests in various laboratories. You can also learn about the test preparations that must be followed before the test. Booking Lab offers you the service of booking and testing with the best medical testing laboratories in Egypt, with discounts of up to 75%. With Booking Lab, book and get tested with peace of mind...your health is our priority.',
    androidLink:
        "https://play.google.com/store/apps/details?id=com.elmashriqandkhraman.bookinglab",
    iosLink:
        "https://apps.apple.com/us/app/%D8%A8%D9%88%D9%83%D9%8A%D9%86%D8%AC-%D9%84%D8%A7%D8%A8-booking-lab/id6748021643",
  ),
  ProjectUtils(
    image: 'assets/images/projects/reclean.png',
    title: 'Reclean',
    subtitle:
        'Through the app, you can order laundry services from the nearest laundry based on your current location and choose pickup and delivery times for your clothes.The app provides a convenient and seamless experience to save you time and effort, and allows you to track your order step by step until your clothes arrive clean and organized.',
    iosLink:
        "https://apps.apple.com/us/app/reclean-%D8%B1%D9%8A%D9%83%D9%84%D9%8A%D9%86/id6756515693",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.coddiv.reclean",
  ),
  ProjectUtils(
    image: 'assets/images/projects/taskora.png',
    title: 'Taskora',
    subtitle:
        'Taskora is an integrated application that combines everyday services, advertisements, offers, and auctions in one place, giving users an easy and secure experience to quickly access what they need.',
    iosLink: "https://apps.apple.com/us/app/taskora/id6758122037",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.coddiv.raghwaWash",
  ),
  ProjectUtils(
    image: 'assets/images/projects/taskora_provider.png',
    title: 'Taskora Provider',
    subtitle:
        'Taskora Provider is an application designed for service providers to easily manage their businesses and connect with clients through the Taskora platform.The application allows service providers to receive requests, track tasks, and manage their services in an organized and efficient manner, helping them expand their operations and improve their daily work experience.',
    iosLink: "https://apps.apple.com/eg/app/taskora-provider/id6759861740",
    //androidLink:"https://play.google.com/store/apps/details?id=com.coddiv.raghwaWash",
  ),
  ProjectUtils(
    image: 'assets/images/projects/karballa.png',
    title: 'Karballa',
    subtitle:
        'With Karbala Real Estate, you can explore a selection of premium real estate listings, construction projects, and residential complexes, complete with full details, viewing options, helpful videos, and direct contact with the advertiser.Our platform also includes profiles of real estate agents, marketers, and development companies, ensuring secure communication with them.',
    iosLink:
        "https://apps.apple.com/eg/app/%D8%B9%D9%82%D8%A7%D8%B1%D8%A7%D8%AA-%D9%83%D8%B1%D8%A8%D9%84%D8%A7%D8%A1-%D8%A7%D9%84%D9%85%D9%82%D8%AF%D8%B3%D8%A9/id6742713156",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.coddiv.karballa",
  ),
  ProjectUtils(
    image: 'assets/images/projects/island_sheep.png',
    title: 'Island Sheep',
    subtitle:
        'Dhabayeh Deertak is an application specializing in displaying and selling sheep within the Kingdom of Saudi Arabia.The application provides a user-friendly interface that allows you to browse various types of sheep with clear details for each type.',
    iosLink:
        "https://apps.apple.com/eg/app/%D8%B0%D8%A8%D8%A7%D9%8A%D8%AD-%D8%AF%D9%8A%D8%B1%D8%AA%D9%83/id6749962497",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.island.island_sheep",
  ),
  ProjectUtils(
    image: 'assets/images/projects/click_express.png',
    title: 'ClickExpress',
    subtitle:
        'The app is an order delivery platform that allows users to request local delivery of their belongings, purchases, and gifts. Users can order products from various stores in real time, with fast and secure delivery to and from their doorstep.',
    iosLink:
        "https://apps.apple.com/us/app/click-express-%D9%83%D9%84%D9%8A%D9%83-%D8%A7%D9%83%D8%B3%D8%A8%D8%B1%D8%B3/id6758069367",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.metafortech.clickexpress",
  ),
  ProjectUtils(
    image: 'assets/images/projects/prime.png',
    title: 'Prime',
    subtitle:
        'The leading car rental service in Saudi Arabia! With Prime, you can rent a car quickly and easily, ensuring a smooth and hassle-free experience. Our app offers a wide range of vehicles to suit your needs, from economy cars to luxury models. Whether you\'re planning a road trip, need a car for business, or simply want to explore, Prime has you covered.',
    //iosLink:"https://apps.apple.com/us/app/click-express-%D9%83%D9%84%D9%8A%D9%83-%D8%A7%D9%83%D8%B3%D8%A8%D8%B1%D8%B3/id6758069367",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.coddiv.prime",
  ),
  ProjectUtils(
    image: 'assets/images/projects/nour_gomla.png',
    title: 'Nour Gomla',
    subtitle:
        'Nour gomla for wholesale, now you can buy all your items with ease and comfort with many features to bring you the best of what you are looking for.',
    iosLink:
        "https://apps.apple.com/eg/app/%D9%86%D9%88%D8%B1-%D8%AC%D9%85%D9%84%D8%A9/id1582877527?platform=iphone",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.devetechno.nourgomla",
  ),
  ProjectUtils(
    image: 'assets/images/projects/taybat.png',
    title: 'طيبات للمواد الغذائية',
    subtitle:
        'The Tayebat app offers a wide range of consumer goods and restaurant supplies.',
    iosLink:
        "https://apps.apple.com/eg/app/%D8%B7%D9%8A%D8%A8%D8%A7%D8%AA-%D9%84%D9%84%D9%85%D9%88%D8%A7%D8%AF-%D8%A7%D9%84%D8%BA%D8%B0%D8%A7%D8%A6%D9%8A%D8%A9/id6462309380",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.devetechno.taypat",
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
    // androidLink:"https://play.google.com/store/apps/details?id=com.devetechno.iubitoeg",
  ),
  ProjectUtils(
    image: 'assets/images/projects/boyo3.png',
    title: 'Boyo3-بيوع',
    subtitle:
        'An app for browsing and posting ads for a wide range of products and services. Whether you are looking to buy or sell, boyo3 is your go-to marketplace for great deals on caravans, cars, motorcycles, tools, generators, and more.',
    iosLink:
        "https://apps.apple.com/eg/app/boyo3-%D8%A8%D9%8A%D9%88%D8%B9/id6714483143",
    //androidLink:"https://play.google.com/store/apps/details?id=com.moharam.boyo3_v1",
  ),
  ProjectUtils(
    image: 'assets/images/projects/daily_wash.png',
    title: 'Daily Wash',
    subtitle:
        'The Daily Wash app is the one-stop solution for all your laundry needs. Whether you are too busy to drop off your laundry or simply want the convenience of doing your laundry without leaving home, the Daily Wash app has you covered. Our app connects you with local laundromats, providing a seamless experience from pickup to delivery.',
    iosLink: "https://apps.apple.com/eg/app/daily-wash/id6476965330",
    //androidLink:"https://play.google.com/store/apps/details?id=com.daily_wash_client_v1",
  ),
  ProjectUtils(
    image: 'assets/images/projects/lavive.png',
    title: 'Lavive',
    subtitle:
        'Lavive - Delivering fresh, vacuum-sealed fruits, vegetables and juices!.',
    iosLink: "https://apps.apple.com/eg/app/lavive/id6759180927",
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
    iosLink: "https://apps.apple.com/eg/app/fresh-plus/id6736776738",
  ),
  ProjectUtils(
    image: 'assets/images/projects/pet_finder.png',
    title: 'Pet Finder',
    subtitle:
        'Pet Finder is a comprehensive app designed for pet owners and animal lovers. Whether you are managing your pets information, searching for a lost pet, or helping reunite others with their pets, Pet Finder has all the tools you need. Keep your pets safe and easily accessible to the community with Pet Finders user-friendly interface and seamless functionalities.',
    androidLink:
        'https://play.google.com/store/apps/details?id=com.petfinderuae.petfinder',
    iosLink:
        "https://apps.apple.com/eg/app/pet-finder/id6736626473?platform=iphone",
  ),
  ProjectUtils(
    image: 'assets/images/projects/yes_sir.png',
    title: 'Yes Sir - يس سير',
    subtitle:
        "Yes Sir is your all-in-one platform to connect clients with reliable service providers nearby. Whether you need home cleaning, repairs, delivery, or any professional help — Yes Sir makes it simple to find, book, and get the job done.",
    androidLink:
        'https://play.google.com/store/apps/details?id=com.yes_sir.app',
    // iosLink:
    // "https://apps.apple.com/eg/app/pet-finder/id6736626473?platform=iphone",
  ),
];
