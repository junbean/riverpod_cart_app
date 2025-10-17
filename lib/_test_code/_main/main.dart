
/*
mixin은 인터페이스에 구현메서드를 구현하는거랑 비슷한거
 */
mixin Flyable {
  void fly() {
    print("하늘을 날아요");
  }
}

mixin Swimable {
  void swim() {
    print("물에서 수영해요");
  }
}

class Duck with Flyable, Swimable {
  void cry() {
    print("울음소리 : 꽥꽥");
  }
}

void main() {
  Duck duck = new Duck();
  duck.cry();
  duck.fly();
  duck.swim();
}