
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_cart_app/models/cart_item.dart';
import 'package:riverpod_cart_app/models/cart_state.dart';
import 'package:riverpod_cart_app/models/product.dart';


// 창고 데이터 (CartState) <- model 패키지에 있음
// 2. 창고 관리자 (비즈니스 로직 + 창고 데이터를 가지고 있음 (state))

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() {
    return const CartState();
  }
  
  // 장바구니에 상품을 추가
  void addProduct(Product productToAdd) {
    // 1. 기존의 장바구니를 가지고  와서 새 리스트를 선언한다.
    List<CartItem> copiedProductList = List.from(state.items);

    // riverpod은 참조 주소(메모리 주소)를 비교해서 상태 변경을 감지 한다.
    // 상태 관리 : 정확히 리버팟이 상태 변경을 감지 하기 위함


  }
  // 장바구니에 상품을 삭제
  // 장바구니에 상품을 수정


}

// StateNotifer - 좋진 않음
// Notifier - 동기 방식
// asyncNotifier - 비동기 방식