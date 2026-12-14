// import 'package:flutter/material.dart';
// import 'package:http_task/core/class/save_favotite.dart';
// import 'package:http_task/favorite_section/favorite_section_view/widget_favorite/widget_card_favrite.dart';
// import 'package:http_task/modle/products_modle.dart';

// class FavoriteScreen extends StatefulWidget {
//   const FavoriteScreen({super.key});

//   @override
//   State<FavoriteScreen> createState() => _FavoriteScreenState();
// }

// class _FavoriteScreenState extends State<FavoriteScreen> {
//   List<ProductsModel> favorites = [];

//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadFavorites();
//   }

//   Future<void> loadFavorites() async {
//     final result = await FavoritesService.getFavorites();

//     setState(() {
//       favorites = result;
//       isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }
//     return Scaffold(
//       backgroundColor: Colors.white,

//       body: favorites.isEmpty
//           ? const Center(child: Text('لا يوجد منتجات في المفضلة'))
//           : SafeArea(
//               child: Column(
//                 children: [
//                   // العنوان
//                   Padding(
//                     padding: const EdgeInsets.fromLTRB(30, 25, 30, 15),
//                     child: Row(
//                       children: [
//                         InkWell(
//                           onTap: () {
//                             Navigator.pop(context);
//                           },
//                           child: const Icon(
//                             Icons.arrow_back,
//                             size: 25,
//                             color: Colors.black,
//                           ),
//                         ),

//                         const Expanded(
//                           child: Center(
//                             child: Text(
//                               'Favorite',
//                               style: TextStyle(
//                                 fontSize: 17,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(width: 25),
//                       ],
//                     ),
//                   ),

//                   // المنتجات
//                   Expanded(
//                     child: ListView.separated(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 30,
//                         vertical: 10,
//                       ),
//                       itemCount: favorites.length,
//                       separatorBuilder: (context, index) {
//                         return const SizedBox(height: 20);
//                       },
//                       itemBuilder: (context, index) {
//                         final product = favorites[index];

//                         return Container(
//                           height: 124,
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 10,
//                           ),
//                           decoration: BoxDecoration(
//                             color: const Color(0xffF3F5FC),
//                             borderRadius: BorderRadius.circular(5),
//                           ),
//                           child: Row(
//                             children: [
//                               // صورة المنتج
//                               SizedBox(
//                                 width: 90,
//                                 height: 100,
//                                 child: Image.network(
//                                   "${product.category?.image}",
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),

//                               const SizedBox(width: 16),

//                               // معلومات المنتج
//                               Expanded(
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         Expanded(
//                                           child: Text(
//                                             product.title ?? '',
//                                             style: const TextStyle(
//                                               color: Color(0xff6242D8),
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),

//                                         Text(
//                                           product.price?.toString() ?? '',
//                                           style: const TextStyle(
//                                             fontSize: 15,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ],
//                                     ),

//                                     const SizedBox(height: 7),

//                                     const Text(
//                                       'GEETA COLLECTION',
//                                       style: TextStyle(
//                                         color: Color(0xff999999),
//                                         fontSize: 9,
//                                         letterSpacing: 1,
//                                       ),
//                                     ),

//                                     const SizedBox(height: 13),

//                                     const Align(
//                                       alignment: Alignment.centerRight,
//                                       child: Icon(
//                                         Icons.arrow_forward,
//                                         size: 20,
//                                         color: Colors.black,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   ),

//                   // الزر في الأسفل
//                   button(),
//                 ],
//               ),
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http_task/core/class/save_favotite.dart';
import 'package:http_task/view/favorite_section/favorite_section_view/widget_favorite/favorite_header.dart';
import 'package:http_task/view/favorite_section/favorite_section_view/widget_favorite/favorite_list.dart';
import 'package:http_task/view/favorite_section/favorite_section_view/widget_favorite/widget_card_favrite.dart';
import 'package:http_task/modle/products_modle.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<ProductsModel> favorites = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final result = await FavoritesService.getFavorites();

    setState(() {
      favorites = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: favorites.isEmpty
          ? const Center(child: Text('لا يوجد منتجات في المفضلة'))
          : SafeArea(
              child: Column(
                children: [
                  FavoriteHeader(),

                  Expanded(child: FavoriteList(favorites: favorites)),

                  FavoriteButton(),
                ],
              ),
            ),
    );
  }
}
