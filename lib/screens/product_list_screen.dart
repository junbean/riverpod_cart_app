import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_cart_app/providers/product_provider.dart';
import 'package:riverpod_cart_app/widgets/product_card.dart';

class ProductListScreen extends ConsumerWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch(provider) 계속 지켜보다가 객체 상태가 변경 되면 자동으로 build 호출 됨
    // ref.read(); 한번만 읽을 때 사용
    final productList = ref.watch(productListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("상품 목록"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 한 줄에 표시할 아이템 갯수
            childAspectRatio: 0.7, // 각 아이템에 가로 세로 비율 (0.7은 세로가 더 긴 위젯)
            crossAxisSpacing: 8,  // 좌우 간격
            mainAxisSpacing: 8,   // 상하 간격
          ),
          itemCount: productList.length,
          itemBuilder: (context, index) {
            return ProductCard(product: productList[index]);
          },
        ),
      ),
    );
  }
}
