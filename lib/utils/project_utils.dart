enum ProjectCategory {
  ecommerce('E-commerce'),
  services('Services & delivery'),
  medical('Medical services'),
  communication('Communication'),
  marketplace('Marketplaces'),
  business('Business tools');

  const ProjectCategory(this.label);
  final String label;
}

class ProjectUtils {
  final String image;
  final String title;
  final String subtitle;
  final ProjectCategory category;
  final String? androidLink;
  final String? iosLink;
  final String? webLink;

  const ProjectUtils({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.category,
    this.androidLink,
    this.iosLink,
    this.webLink,
  });
}

int get iosAppCount => projects.where((p) => p.iosLink != null).length;
int get androidAppCount => projects.where((p) => p.androidLink != null).length;
int get bothStoresCount =>
    projects.where((p) => p.iosLink != null && p.androidLink != null).length;

// Ordered by priority: the first projects are the ones shown before
// "Show all" is pressed.
const List<ProjectUtils> projects = [
  // Latest releases first.
  ProjectUtils(
    image: 'assets/images/projects/tamam_flex.webp',
    title: 'Tamam Flex تمام فليكس',
    category: ProjectCategory.business,
    subtitle:
        'Attendance and working hours for temporary and seasonal staff. Workers check in and out, see their assigned shifts and review their attendance history, while managers follow their teams and keep records organized for daily operations.',
    androidLink: "https://play.google.com/store/apps/details?id=com.tamam.flex",
    iosLink: "https://apps.apple.com/us/app/tamam-flex/id6830672130",
  ),
  ProjectUtils(
    image: 'assets/images/projects/snapcalls.webp',
    title: 'Snapcalls',
    category: ProjectCategory.communication,
    subtitle:
        'An all-in-one calling app for voice, HD video and chat. Low-latency calls that hold up on weak networks, group video and audio conferences, and scheduled calls with automatic reminders so you never miss an important conversation.',
    iosLink: "https://apps.apple.com/us/app/snapcalls/id6757955965",
  ),
  ProjectUtils(
    image: 'assets/images/projects/hospedale.webp',
    title: 'Hospedale',
    category: ProjectCategory.medical,
    subtitle:
        'The patient app for Hospedale. Book doctor and nurse home visits, imaging and home care by specialty and availability, follow upcoming and previous visits, read medical reports and stay in touch with healthcare providers.',
    androidLink:
        "https://play.google.com/store/apps/details?id=com.hospedale.app",
    iosLink: "https://apps.apple.com/us/app/hospedale/id6775408452",
  ),
  ProjectUtils(
    image: 'assets/images/projects/hospedale_provider.webp',
    title: 'Hospedale Provider',
    category: ProjectCategory.medical,
    subtitle:
        'The companion app for doctors and nurses on Hospedale. Providers manage appointments and their schedule, review patient information before each visit, track visit status and history, and create medical reports in one place.',
    androidLink:
        "https://play.google.com/store/apps/details?id=com.hospedale_provider.app",
    iosLink: "https://apps.apple.com/us/app/hospedale-provider/id6804744644",
  ),
  ProjectUtils(
    image: 'assets/images/projects/swwaa.webp',
    title: 'Swwaa سوا',
    category: ProjectCategory.ecommerce,
    subtitle:
        'Online shopping and smart auctions in one app. Shop local and international products at competitive prices, and bid on your favorite items in live interactive auctions.',
    androidLink: "https://play.google.com/store/apps/details?id=com.swwaa.user",
    iosLink: "https://apps.apple.com/us/app/%D8%B3%D9%88%D8%A7/id6806634005",
  ),
  ProjectUtils(
    image: 'assets/images/projects/swwaa_vendor.webp',
    title: 'Swwaa Vendor سوا البائع',
    category: ProjectCategory.business,
    subtitle:
        'The seller app for Swwaa. Vendors create and manage their store, add products with images, prices and stock, and follow orders and sales from one place.',
    androidLink:
        "https://play.google.com/store/apps/details?id=com.swwaa.vendor",
    iosLink:
        "https://apps.apple.com/us/app/%D8%B3%D9%88%D8%A7-%D8%A7%D9%84%D8%A8%D8%A7%D8%A6%D8%B9/id6813179729",
  ),
  ProjectUtils(
    image: 'assets/images/projects/damarota.webp',
    title: 'Damarota داماروتا',
    category: ProjectCategory.marketplace,
    subtitle:
        'The first automotive business hub in Dubai. One destination for the world of cars, from trading to investment.',
    iosLink:
        "https://apps.apple.com/us/app/damarota-%D8%AF%D8%A7%D9%85%D8%A7%D8%B1%D9%88%D8%AA%D8%A7/id6757470298",
  ),
  ProjectUtils(
    image: 'assets/images/projects/tech_track.webp',
    title: 'TechsupTimeTrack',
    category: ProjectCategory.business,
    subtitle:
        'The official mobile app for TechsupTrack, a time-tracking tool for staying productive and tracking every activity throughout the day. Great for individuals who want to manage tasks and improve productivity, and for teams where everyone is accountable for where their time goes. It tracks every activity in real time instead of guessing how much time each task takes.',
    iosLink: "https://apps.apple.com/us/app/techsuptimetrack/id1367895784",
    androidLink:
        "https://play.google.com/store/apps/details?id=techsuptime.track",
  ),
  ProjectUtils(
      image: 'assets/images/projects/tamam_attendance.webp',
      title: 'Tamam Attendance',
      category: ProjectCategory.business,
      subtitle:
          'A leading attendance management app in Saudi Arabia. Employees record attendance with facial recognition and GPS tracking, keeping records accurate and compliant with labor laws. It offers real-time attendance monitoring, detailed reports and integration with HR systems.',
      androidLink:
          "https://play.google.com/store/apps/details?id=com.techsup.tamam_app",
      iosLink: "https://apps.apple.com/us/app/tamam-attendance/id6775738802"),

  ProjectUtils(
    image: 'assets/images/projects/reclean.webp',
    title: 'Reclean',
    category: ProjectCategory.services,
    subtitle:
        'Order laundry services from the nearest laundry based on your location and choose pickup and delivery times for your clothes. Track every order step by step until your clothes arrive clean and organized.',
    iosLink:
        "https://apps.apple.com/us/app/reclean-%D8%B1%D9%8A%D9%83%D9%84%D9%8A%D9%86/id6756515693",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.coddiv.reclean",
  ),
  ProjectUtils(
    image: 'assets/images/projects/taskora.webp',
    title: 'Taskora',
    category: ProjectCategory.services,
    subtitle:
        'An all-in-one app that combines everyday services, advertisements, offers and auctions in one place, giving users an easy and secure way to quickly reach what they need.',
    iosLink: "https://apps.apple.com/us/app/taskora/id6758122037",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.coddiv.raghwaWash",
  ),
  ProjectUtils(
    image: 'assets/images/projects/taskora_provider.webp',
    title: 'Taskora Provider',
    category: ProjectCategory.business,
    subtitle:
        'The companion app for service providers on the Taskora platform. Providers receive requests, track tasks and manage their services in an organized way, helping them grow their business and improve their daily workflow.',
    iosLink: "https://apps.apple.com/eg/app/taskora-provider/id6759861740",
  ),
  ProjectUtils(
    image: 'assets/images/projects/karballa.webp',
    title: 'Karballa Real Estate',
    category: ProjectCategory.marketplace,
    subtitle:
        'Explore premium real estate listings, construction projects and residential complexes with full details, viewing options, videos and direct contact with the advertiser. Includes profiles of agents, marketers and development companies for secure communication.',
    iosLink:
        "https://apps.apple.com/eg/app/%D8%B9%D9%82%D8%A7%D8%B1%D8%A7%D8%AA-%D9%83%D8%B1%D8%A8%D9%84%D8%A7%D8%A1-%D8%A7%D9%84%D9%85%D9%82%D8%AF%D8%B3%D8%A9/id6742713156",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.coddiv.karballa",
  ),
  ProjectUtils(
    image: 'assets/images/projects/nour_gomla.webp',
    title: 'Nour Gomla',
    category: ProjectCategory.ecommerce,
    subtitle:
        'A wholesale shopping app: buy all your items with ease and comfort, with features designed to help you find exactly what you are looking for.',
    iosLink:
        "https://apps.apple.com/eg/app/%D9%86%D9%88%D8%B1-%D8%AC%D9%85%D9%84%D8%A9/id1582877527",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.devetechno.nourgomla",
  ),
  ProjectUtils(
    image: 'assets/images/projects/elga3an.webp',
    title: 'Elga3an Restaurant',
    category: ProjectCategory.ecommerce,
    subtitle:
        'The official app of the Elga3an restaurant chain. Browse the menu and order a variety of meals and dishes.',
    androidLink:
        "https://play.google.com/store/apps/details?id=com.elgaan.elgaan",
    iosLink:
        "https://apps.apple.com/eg/app/%D8%A7%D9%84%D8%AC%D8%B9%D8%A7%D9%86/id6462795020",
  ),
  ProjectUtils(
    image: 'assets/images/projects/booking_lab.webp',
    title: 'Booking Lab بوكينج لاب',
    category: ProjectCategory.medical,
    subtitle:
        'Book medical tests and compare prices across laboratories in Egypt, with discounts of up to 75%. Users also see the preparation steps required before each test, so they can book and get tested with peace of mind.',
    androidLink:
        "https://play.google.com/store/apps/details?id=com.elmashriqandkhraman.bookinglab",
    iosLink: "https://apps.apple.com/us/app/fohoos-booking-lab/id6748021643",
  ),
  ProjectUtils(
    image: 'assets/images/projects/island_sheep.webp',
    title: 'Island Sheep',
    category: ProjectCategory.marketplace,
    subtitle:
        'A marketplace for browsing and buying sheep across Saudi Arabia, with a friendly interface and clear details for every type.',
    iosLink:
        "https://apps.apple.com/eg/app/%D8%B0%D8%A8%D8%A7%D9%8A%D8%AD-%D8%AF%D9%8A%D8%B1%D8%AA%D9%83/id6749962497",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.island.island_sheep",
  ),
  ProjectUtils(
    image: 'assets/images/projects/lavive.webp',
    title: 'Lavive',
    category: ProjectCategory.ecommerce,
    subtitle:
        'Fresh, vacuum-sealed fruits, vegetables and juices delivered to your door.',
    iosLink: "https://apps.apple.com/eg/app/lavive/id6759180927",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.vegesea.app",
  ),
  ProjectUtils(
    image: 'assets/images/projects/fresh_plus.webp',
    title: 'Fresh Plus',
    category: ProjectCategory.ecommerce,
    subtitle:
        'Families and individuals order food, vegetables and fruits that arrive fresh at their homes on the same day. Built for ease of use, fast delivery and reliable product quality.',
    androidLink:
        "https://play.google.com/store/apps/details?id=com.obitoo.new_fresh_plus",
    iosLink: "https://apps.apple.com/us/app/fresh-plus/id6736776738",
  ),
  ProjectUtils(
    image: 'assets/images/projects/click_express.webp',
    title: 'ClickExpress',
    category: ProjectCategory.services,
    subtitle:
        'A delivery platform for local delivery of belongings, purchases and gifts. Users order from stores in real time with fast and secure delivery to and from their doorstep.',
    iosLink:
        "https://apps.apple.com/us/app/click-express-%D9%83%D9%84%D9%8A%D9%83-%D8%A7%D9%83%D8%B3%D8%A8%D8%B1%D8%B3/id6758069367",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.metafortech.clickexpress",
  ),
  ProjectUtils(
    image: 'assets/images/projects/taybat.webp',
    title: 'Taybat طيبات',
    category: ProjectCategory.ecommerce,
    subtitle:
        'A wide range of consumer goods and restaurant supplies, ordered from one app.',
    iosLink:
        "https://apps.apple.com/eg/app/%D8%B7%D9%8A%D8%A8%D8%A7%D8%AA-%D9%84%D9%84%D9%85%D9%88%D8%A7%D8%AF-%D8%A7%D9%84%D8%BA%D8%B0%D8%A7%D8%A6%D9%8A%D8%A9/id6462309380",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.devetechno.taypat",
  ),
  ProjectUtils(
    image: 'assets/images/projects/pet_finder.webp',
    title: 'Pet Finder',
    category: ProjectCategory.marketplace,
    subtitle:
        'An app for pet owners and animal lovers: manage your pets\' information, search for a lost pet or help reunite others with theirs. Pet Finder keeps pets safe and easy for the community to find.',
    androidLink:
        'https://play.google.com/store/apps/details?id=com.petfinderuae.petfinder',
    iosLink: "https://apps.apple.com/eg/app/pet-finder/id6736626473",
  ),
  ProjectUtils(
    image: 'assets/images/projects/gomla_plus.webp',
    title: 'Gomla Plus',
    category: ProjectCategory.ecommerce,
    subtitle:
        'Choose from a wide variety of high-quality local and international products and brands at the best prices, with several secure payment options.',
    iosLink: "https://apps.apple.com/eg/app/gomla-plus/id6502082082",
  ),
  ProjectUtils(
    image: 'assets/images/projects/yes_sir.webp',
    title: 'Yes Sir يس سير',
    category: ProjectCategory.services,
    subtitle:
        'An all-in-one platform that connects clients with reliable service providers nearby. Whether you need home cleaning, repairs, delivery or any professional help, Yes Sir makes it simple to find, book and get the job done.',
    androidLink:
        'https://play.google.com/store/apps/details?id=com.yes_sir.app',
  ),
  ProjectUtils(
    image: 'assets/images/projects/kazaband.webp',
    title: 'Kazaband',
    category: ProjectCategory.ecommerce,
    subtitle:
        'Home products at your fingertips, with exclusive offers, great discounts and fast delivery to all areas.',
    iosLink:
        "https://apps.apple.com/eg/app/%D9%83%D8%B0%D8%A7-%D8%A8%D9%86%D8%AF/id6477800975",
  ),
  ProjectUtils(
    image: 'assets/images/projects/electro_mesr.webp',
    title: 'Electro Misr الكترو مصر',
    category: ProjectCategory.ecommerce,
    subtitle:
        'The first and largest store specializing in electronics and electrical appliances, with a large catalog and exclusive offers.',
    iosLink:
        "https://apps.apple.com/eg/app/%D8%A7%D9%84%D9%83%D8%AA%D8%B1%D9%88-%D9%85%D8%B5%D8%B1/id6467556195",
  ),
  ProjectUtils(
    image: 'assets/images/projects/prime.webp',
    title: 'Prime',
    category: ProjectCategory.services,
    subtitle:
        'A car rental service in Saudi Arabia. Rent a car quickly and easily from a wide range of vehicles, from economy cars to luxury models, for road trips, business or everyday driving.',
    androidLink:
        "https://play.google.com/store/apps/details?id=com.coddiv.prime",
  ),
  ProjectUtils(
    image: 'assets/images/projects/iubito.webp',
    title: 'iubito',
    category: ProjectCategory.ecommerce,
    subtitle:
        'A shoe store app that makes buying shoes online easier and more convenient.',
    iosLink: "https://apps.apple.com/eg/app/iubito/id6474490253",
    androidLink:
        "https://play.google.com/store/apps/details?id=com.devetechno.iubitoeg",
  ),
  ProjectUtils(
    image: 'assets/images/projects/boyo3.webp',
    title: 'Boyo3 بيوع',
    category: ProjectCategory.marketplace,
    subtitle:
        'Browse and post ads for a wide range of products and services. Whether you are buying or selling, Boyo3 is a marketplace for caravans, cars, motorcycles, tools, generators and more.',
    iosLink:
        "https://apps.apple.com/eg/app/boyo3-%D8%A8%D9%8A%D9%88%D8%B9/id6714483143",
  ),
  ProjectUtils(
    image: 'assets/images/projects/daily_wash.webp',
    title: 'Daily Wash',
    category: ProjectCategory.services,
    subtitle:
        'A one-stop solution for laundry. Daily Wash connects you with local laundromats and handles everything from pickup to delivery, so you never have to leave home.',
    iosLink: "https://apps.apple.com/eg/app/daily-wash/id6476965330",
  ),
  ProjectUtils(
    image: 'assets/images/projects/sila.webp',
    title: 'Sila Mart سيلا مارت',
    category: ProjectCategory.ecommerce,
    subtitle: 'An online supermarket for everyday grocery shopping.',
    iosLink:
        'https://apps.apple.com/eg/app/sila-mart-%D8%B3%D9%8A%D9%84%D8%A7-%D9%85%D8%A7%D8%B1%D8%AA/id1530749900',
  ),
  ProjectUtils(
    image: 'assets/images/projects/b_market.webp',
    title: 'B Market بي ماركت',
    category: ProjectCategory.ecommerce,
    subtitle:
        'The Bilal Market shopping app: a wide range of high-quality products and brands at the best prices, with several secure payment options.',
    iosLink:
        'https://apps.apple.com/eg/app/%D8%A8%D9%8A-%D9%85%D8%A7%D8%B1%D9%83%D8%AA/id6501985466',
  ),
  ProjectUtils(
    image: 'assets/images/projects/eltlaga.webp',
    title: 'The Fridge الثلاجة',
    category: ProjectCategory.ecommerce,
    subtitle:
        'A wide selection of high-quality local and international products and brands at the best prices, with secure payment options and quick checkout.',
    iosLink:
        'https://apps.apple.com/eg/app/%D8%A7%D9%84%D8%AB%D9%84%D8%A7%D8%AC%D8%A9/id6499593785',
  ),
  ProjectUtils(
    image: 'assets/images/projects/cylia.webp',
    title: 'Cylia',
    category: ProjectCategory.ecommerce,
    subtitle:
        'A large selection of women\'s products and exclusive offers, with high-quality items at the best prices and secure payment options.',
    iosLink: 'https://apps.apple.com/eg/app/cylia/id6502105540',
  ),
  ProjectUtils(
    image: 'assets/images/projects/hezaa.webp',
    title: 'Hezaa',
    category: ProjectCategory.ecommerce,
    subtitle:
        'A shopping app with a large selection of products and exclusive offers at the best prices.',
    iosLink: 'https://apps.apple.com/eg/app/hezaa/id6474489046',
  ),
];
