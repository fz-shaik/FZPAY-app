import 'image_cache_service.dart';

class AppInitializer {
  // Preload all important images when the app starts for better performance
  static void preloadAllImages() {
    // Profile images
    final profileImages = [
      'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
    ];
    
    // Bank logos
    final bankLogos = [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1RFasRoDdumVWeeJco-QlnbnVEbb9BYFP3Q&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrzPShBJ8yWKer7KnP6aofIajMV5-xegeXFA&s',
      'https://pawealth.in/wp-content/uploads/2021/12/icici-bank-ltd-2021.png',
      'https://www.axisbank.com/images/default-source/revamp_new/progresswithus/axis-bank-logo-800x533.jpg',
      'https://static.vecteezy.com/system/resources/previews/020/190/451/non_2x/punjab-national-bank-pnb-bank-logo-free-free-vector.jpg',
      'https://img-cdn.publive.online/fit-in/640x430/filters:format(webp)/smstreet/media/media_files/2025/01/31/YAPADOrYRVa7IhFiZgD1.jpg',
      'https://via.placeholder.com/200x200/FF0000/FFFFFF?text=Canara',
      'https://via.placeholder.com/200x200/0000FF/FFFFFF?text=Union',
      'https://via.placeholder.com/200x200/E53935/FFFFFF?text=Kotak',
      'https://via.placeholder.com/200x200/FF6600/FFFFFF?text=IndusInd',
      'https://via.placeholder.com/200x200/1565C0/FFFFFF?text=YES',
      'https://via.placeholder.com/200x200/FFD700/000000?text=IDBI',
    ];
    
    // SIM brand logos
    final simLogos = [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Jio_Logo.svg/1200px-Jio_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0f/Airtel_Logo.svg/1200px-Airtel_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c4/Vodafone_Idea_Logo.svg/1200px-Vodafone_Idea_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/en/thumb/6/67/BSNL_Logo.svg/1200px-BSNL_Logo.svg.png',
      // New SIM network images
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRakmVevuWtWnOwkzvegx3k8aim9wr_TAFmFw&s',
      'https://myjiostatic.cdn.jio.com/jiocom/static/images/login_jio_banner.png',
      'https://5.imimg.com/data5/GLADMIN/Default/2022/5/NN/EK/SH/81953/vi-sim-card-500x500.jpg',
      'https://etimg.etb2bimg.com/photo/55952448.cms',
    ];
    
    // Network images
    final networkImages = [
      'https://etimg.etb2bimg.com/photo/109526575.cms',
      'https://images.jdmagicbox.com/comp/mathura/b3/9999px565.x565.171231230445.r5b3/catalogue/airtel-hub-mathura-telecommunication-services-nmb2q2g4ba.jpg',
      'https://www.myvi.in/content/dam/vodafoneideadigital/5gimages/5G-vthumbnail.webp',
      'https://www.hindustantimes.com/ht-img/img/2025/09/03/1600x900/OTTPlay-BSNL_1756863790389_1756863790740.jpeg',
    ];
    
    // Biller images
    final billerImages = [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/2/25/Emblem_of_India.svg/1200px-Emblem_of_India.svg.png',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5c/Tata_Power_Logo.svg/1200px-Tata_Power_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/55/Reliance_Industries_Logo.svg/1200px-Reliance_Industries_Logo.svg.png',
    ];
    
    // DTH content images
    final dthContentImages = [
      'https://blogs.windows.com/wp-content/uploads/sites/2/2013/12/EPIX_5F00_1920_5F00_02_5F00_collections_5F00_6_5F00_044D0CD3.png',
      'https://www.photobacks.com/wp-content/uploads/2023/04/Top-Sports-06-19-23.jpg',
      'https://cdn.prod.website-files.com/60a75d8226f3295ecacf9e33/64377b3aa352b1517f19c93c_ENG%20Movies%20Pack%20KV.PNG',
      'https://cdn.broadbandtvnews.com/wp-content/uploads/2024/04/15131622/Playkids-TV.jpg',
      'https://static.toiimg.com/thumb/imgsize-127229,msid-68178413,width-400,resizemode-4/68178413.jpg',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT4OFsn4NuZe88aI2y_eh2AlsezBwbFqW_0Zw&s',
    ];
    
    // WiFi ad images
    final wifiAdImages = [
      'https://m.media-amazon.com/images/G/31/AmazonVideo/2021/X-site/SingleTitle/Samsung/400x320_Hero-Tile._CB605411235_.jpg',
      'https://play-lh.googleusercontent.com/7lGvA54hT2003E2a9Y9mVZ5s3Y5s3Y5s3Y5s3Y5s3Y5s3Y5s3Y5s3Y5s3Y5s3Y5s=w240-h480-rw',
      'https://occ-0-2164-2186.1.nflxso.net/dnm/api/v6/XsrytRUxks8BtTRf9HNlZkW2GYA/AAAABf-3qkuaKEJ7Y1K0gB9x-ZjJ.jpg',
      'https://www.sony.co.in/image/589c44321ce3677b042249f1c7311b02?fmt=png-alpha&wid=840&hei=400',
    ];
    
    // Travel booking images
    final travelImages = [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/74/IndiGo_Airlines_Logo.svg/1200px-IndiGo_Airlines_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/7/74/Vistara_Logo.svg/1200px-Vistara_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a9/Air_India_Logo.svg/1200px-Air_India_Logo.svg.png',
    ];
    
    // Recent contact images
    final contactImages = [
      'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
      'https://cdn-icons-png.flaticon.com/512/194/194938.png',
      'https://cdn-icons-png.flaticon.com/512/147/147144.png',
      'https://cdn-icons-png.flaticon.com/512/149/149071.png',
      'https://cdn-icons-png.flaticon.com/512/168/168739.png',
      'https://cdn-icons-png.flaticon.com/512/194/194933.png',
      'https://cdn-icons-png.flaticon.com/512/168/168734.png',
      'https://cdn-icons-png.flaticon.com/512/168/168731.png',
      'https://cdn-icons-png.flaticon.com/512/168/168729.png',
      'https://cdn-icons-png.flaticon.com/512/168/168727.png',
      'https://cdn-icons-png.flaticon.com/512/168/168725.png',
      'https://cdn-icons-png.flaticon.com/512/168/168723.png',
    ];
    
    // Recent recharge images
    final rechargeImages = [
      'https://via.placeholder.com/150/5D2E86/FFFFFF?text=Jio',
      'https://via.placeholder.com/150/FF0000/FFFFFF?text=Airtel',
      'https://via.placeholder.com/150/FF6600/FFFFFF?text=VI',
      'https://via.placeholder.com/150/0066B3/FFFFFF?text=BSNL',
    ];
    
    // Preload all images
    ImageCacheService.preloadImages([
      ...profileImages,
      ...bankLogos,
      ...simLogos,
      ...networkImages,
      ...billerImages,
      ...dthContentImages,
      ...wifiAdImages,
      ...travelImages,
      ...contactImages,
      ...rechargeImages,
    ]);
  }
}