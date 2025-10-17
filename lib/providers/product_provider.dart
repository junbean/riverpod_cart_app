// Provider는 '읽기 전용' 데이터를 제공하는 가장 기본적인 Provider

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_cart_app/data/sample_products.dart';
import 'package:riverpod_cart_app/models/product.dart';

// 읽기 전용 데이터를 보관할 때 Provider를 사용할 수 있다
final productListProvider = Provider<List<Product>>(
  (ref) {
    // ref는 무슨일을 하나?
    // ref는 파라미터를 다른 Provider를 참조할 때 사용할 수 있다.
    return sampleProducts;
  },
);
