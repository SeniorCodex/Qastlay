// import 'package:flutter/material.dart';
// import 'package:qastlay/features/shop/models/category_model.dart';
//
// import '../features/shop/models/product_model.dart';
// import '../utils/constants/image_strings.dart';
//
// class TDummyData {
// //   static final List<String> banners = [
// //     CustomImages.banner1,
// //     CustomImages.banner2,
// //     CustomImages.banner1,
// //     CustomImages.banner2,
// //   ];
//
//   /// -- List of all Categories
//   // static final List<CategoryModel> categories = [
//   //   CategoryModel(
//   //     categoryId: 1,
//   //     name: 'Laptop',
//   //     image: CustomImages.laptop,
//   //   ),
//   //   CategoryModel(
//   //     categoryId: 2,
//   //     name: 'PC',
//   //     image: CustomImages.pc,
//   //   ),
//   //   CategoryModel(
//   //     categoryId: 3,
//   //     name: 'Mobile',
//   //     image: CustomImages.phone,
//   //   ),
//   //   CategoryModel(
//   //     categoryId: 4,
//   //     name: 'Tablet',
//   //     image: CustomImages.tablet,
//   //   ),
//   //   CategoryModel(
//   //     categoryId: 5,
//   //     name: 'Memory Card',
//   //     image: CustomImages.memoryCard,
//   //   ),
//   // ];
//
//   //! Dummy data
//   static final List<ProductModel> products = [
//     /// Category Laptop
//     ProductModel(
//       'HP Tuners',
//       id: 1,
//       image: CustomImages.laptop6,
//       name: 'Brand HP Tuners',
//       price: 1200,
//       description: 'Screen size 15.6 Inches,Colour Silver,Hard disk size 512 GB,CPU model Unknown,Operating system Windows,Special features Fingerprint Reader,Graphics card description Dedicated NVIDIA graphics card,CPU speed 1 GHz,Hard disk 512,HP Tuners Hp Victus Gaming Laptop 15',
//       categoryId: 1,
//     ),
//     ProductModel(
//       'Lenovo',
//       id: 2,
//       image: CustomImages.laptop5,
//       name: 'Lenovo IdeaPad Slim 3 Laptop with 15.6',
//       price: 541,
//       description: 'Brand  LenovoModel name LENOVO, Screen size 15.6 Inches,'
//           ' Colour  Gray, Hard disk size 512 GB, CPU model Intel Core i7-1355U,'
//           ' Installed RAM memory size  16 GB, Operating system Windows, '
//           'Special features Numeric Keypad, Graphics card Integrated',
//       categoryId: 1,
//     ),
//     ProductModel(
//       'DELL',
//       id: 3,
//       image: CustomImages.laptop1,
//       name: 'Dell Inspiron 15 3520 2022 Laptop',
//       price: 571,
//       description: ' Screen size 15.6 Inches,Colour Silver,Hard disk size 512 GB,CPU model Core i5,Installed RAM memory size  8 GB,Operating system Windows 11 Home,Special features 12th Gen Intel Core i5-1235U, 512GB SSD, 8 GB RAM,Dell Inspiron 15 3520 2022 Laptop, 15.6 Inch FHD,NVIDIA® GeForce® MX550 with 2GB GDDR6 Graphics12th Gen Intel Core i5-1235U,512GB SSD, 8 GB RAM, Dell Inspiron 15 3520 2022 Laptop, 15.6 Inch FHD,NVIDIA® GeForce® MX550 with 2GB GDDR6 GraphicsGraphics card Dedicated',
//       categoryId: 1,
//       // isBestSelling: true,
//     ),
//     ProductModel(
//       'MSI',
//       id: 4,
//       image: CustomImages.laptop2,
//       name: 'MSI GF75,17.3in Gaming Laptop',
//       price:  1.224,
//       description: 'Model name  GF75,Screen size 173 Inches,Hard disk size 512 GB,CPU model Intel Core i5,Installed RAM memory size 8 GB,Operating system Windows 10,Special features Anti Glare Coating,Graphics card Dedicated,Graphics co-processor NVIDIA GeForce GTX 1650',
//       categoryId: 1,
//     ),
//
//    /// Category PC
//     ProductModel(
//       'HP',
//       id: 5,
//       image: CustomImages.pc1,
//       name: 'HP ProOne 440 Desktop',
//       price:734,
//       description: "Operating system  Windows 11 ProCPU model Intel Core i7,CPU speed 4.5GHz,Cache size 16 GB,Graphics card description Integrated,Graphics co-processor Intel,UHD Graphics 630,Memory storage capacity 1 TB,Memory slots available 2,Specific use ,for product Everyday Use, Education, Business",
//       categoryId: 2,
//       isBestSelling: true,
//     ),
//     ProductModel(
//       'Lenovo',
//       id: 6,
//       image: CustomImages.pc2,
//       name: 'Lenovo IdeaCentre A340',
//       price: 448,
//       description: "Operating system  Windows 11 HomeCPU model Core i5,Graphics ,card description Integrated,Graphics co-processor Integrated Graphics,Memory storage ,capacity 512 GB,Specific uses for product Personal, BusinessPersonal computer design ,type  All in One,Screen size  23.8 Inches,Installed RAM memory size  8 GB",
//       categoryId: 2,
//     ),
//     ProductModel(
//       'DELL',
//       id: 7,
//       image: CustomImages.pc4,
//       name: 'Dell OptiPlex 7450',
//       price: 271.40,
//       description: "Operating system  Windows 10 ProCPU model  Core i5 6500,CPU speed  3.2 GHz,Cache size  8 GB,Graphics card description  Dedicated,Graphics co-processor  Intel,Memory storage capacity  8 GB,Specific,,uses for product  Business,",
//       categoryId: 2,
//     ),
//     ProductModel(
//       'Lenovo',
//       id: 8,
//       image: CustomImages.pc3,
//       name: 'Lenovo IdeaCentre A340',
//       price: 448,
//       description: 'Operating system  Windows 11 Home,CPU model Core i5,Graphics card description Integrated,Graphics co-processor Integrated Graphics,Memory storage capacity 512 GB,Specific uses for product Personal, Business,Personal computer design type All in One,Screen size 23.8 Inches,Installed RAM memory size 8 GB',
//       categoryId: 2,
//       isBestSelling: true,
//     ),
//
//     /// Category Mobile
//     ProductModel(
//       'SAMSUNG',
//       id:9,
//       image: CustomImages.phone1,
//       name: 'Samsung Galaxy A05s',
//       price: 104,
//       description: 'Brand SAMSUNG ,Operating system Android 13.0,Installed RAM memory size  4 GB,CPU model Snapdragon,Memory storage capacity 128 GB',
//       categoryId: 3,
//     ),
//     ProductModel(
//       'OPPO',
//       id:10,
//       image: CustomImages.phone2,
//       name: 'OPPO A76 Smartphone',
//       price: 108,
//       description: 'Brand OPPOOperating system Android 11.0,Installed RAM memory size 4 GB,CPU model Snapdragon,CPU speed 2.4',
//       categoryId: 3,
//       // isBestSelling: true,
//     ),
//     ProductModel(
//       'HONOR',
//       id:11,
//       image: CustomImages.phone3,
//       name: 'Honor X7b',
//       price: 160,
//       description: 'Brand  HONOR ,Operating system Magic OS 7.2,Android 13.0,Installed RAM memory size 8 GB,CPU model Snapdragon,CPU speed 2.4 GHz',
//       categoryId: 3,
//     ),
//     ProductModel(
//       'SAMSUNG',
//       id:12,
//       image: CustomImages.phone4,
//       name: 'Samsung Galaxy S20',
//       price: 149.47,
//       description: 'Brand SAMSUNG Operating system Android,Installed RAM memory size 12 GB,CPU model Snapdragon,Memory storage capacity 128 GB',
//       categoryId: 3,
//     ),
//
//     /// Category Tablets
//     ProductModel(
//       'SAMSUNG',
//       id:13,
//       image: CustomImages.tablet1,
//       name: 'Samsung Galaxy Tab A9+',
//       price: 183,
//       description: 'Brand  SAMSUNGModel name Galaxy Tab A9+,Memory storage capacity 128 GB,Screen size 11 Inches,Operating system Android',
//       categoryId: 4,
//       // isBestSelling: true,
//     ),
//     ProductModel(
//       'Lenovo',
//       id:14,
//       image: CustomImages.tablet2,
//       name: 'Lenovo Tab M11',
//       price: 190,
//       description: 'Brand  Lenovo ,Model name Tab M11,Memory storage capacity 128 GB,Screen size 10.9 Inches,Display resolution maximum 1920x1200 Pixels',
//       categoryId: 4,
//       isBestSelling: true,
//     ),
//     ProductModel(
//       'SAMSUNG',
//       id:15,
//       image: CustomImages.tablet2,
//       name: 'Samsung Galaxy Tab S9',
//       price: 307,
//       description: 'Brand  SAMSUNGModel name Galaxy Tab S9 FE,Memory storage capacity 128 GB,Screen size 10.9,Operating system Android',
//       categoryId: 4,
//
//     ),
//
//     /// Category Memory Card
//     ProductModel(
//       'WD',
//       id:16,
//       image: CustomImages.memoryCard2,
//       name: 'WD 5TB WD',
//       price: 307,
//       description: 'Digital storage capacity  5 TB,Hard disk interface USB 3.0,Connectivity technology USB,Brand WD,Special features Backward Compatible,Hard disk form factor  2.5 Inches,Hard disk description Portable,Compatible devices Desktop,Installation type External Hard Drive ,Colour Black',
//       categoryId: 5,
//       isBestSelling: true,
//     ),
//     ProductModel(
//       'Western Digital',
//       id:17,
//       image: CustomImages.memoryCard3,
//       name: 'Western Digital',
//       price: 119,
//       description: 'Digital storage capacity 5 TBHard disk interface eSATA,Connectivity technology USB,Brand  Western Digital,Special features Portable,Backward Compatible, Hardware Encryption,Hard disk form factor 2.5 Inches,Hard disk description Mechanical Hard Disk,,Compatible devices Desktop,Installation type Internal Hard Drive,Colour Black',
//       categoryId: 5,
//     ),
//     ProductModel(
//       'UnionSine',
//       id:18,
//       image: CustomImages.memoryCard1,
//       name: 'UnionSine External',
//       price: 69,
//       description: 'Digital storage capacity 1 TB ,Hard disk interface USB 3.0,Connectivity technology USB,Brand UnionSine,Special features Portable,3 year warranty service,Hard disk form factor 2 Inches,Hard disk description Mechanical Hard Disk,Compatible devices Ordinateur portable,Installation type External Hard Drive,Colour black',
//       categoryId: 5,
//     ),
//   ];
// }
