import 'dart:io';

void main() {
  Car car = Car("toyota", "red", 120);
  car.start();
  car.accelerate();
  car.stop();
}

class Car {
  String? brand;
  String? color;
  int speed = 120;

  Car(this.brand, this.color, this.speed) {
    print("Brand: $brand");
    print("Color: $color");
    print("Speed: $speed");
  }
  void start() {
    print("that the car is starting ");
  }

  void accelerate() {
    print("the speed of the car");
  }

  void stop() {
    print("the speed of the car");
  }
}
