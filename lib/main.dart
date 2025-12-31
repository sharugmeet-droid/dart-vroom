class Car {
  final String make;
  final String model;
  final double price;
  Person? owner;

  Car(this.make, this.model, this.price);

  bool get isOwned => owner != null;

  @override
  String toString() {
    return '$make $model - \$${price.toStringAsFixed(2)}' +
        (owner != null ? ' (Owned by ${owner!.name})' : ' (Available)');
  }
}

class Person {
  final String name;
  double balance;
  List<Car> cars = [];

  Person(this.name, this.balance);

  bool buyCar(Car car) {
    if (car.owner != null) {
      print('Sorry, ${car.make} ${car.model} is already owned by ${car.owner!.name}.');
      return false;
    }
    if (balance < car.price) {
      print('Sorry, $name doesn\'t have enough money to buy ${car.make} ${car.model}.');
      return false;
    }

    balance -= car.price;
    car.owner = this;
    cars.add(car);
    print('$name successfully bought ${car.make} ${car.model} for \$${car.price.toStringAsFixed(2)}');
    return true;
  }

  bool sellCar(Car car, Person buyer) {
    if (!cars.contains(car)) {
      print('$name doesn\'t own ${car.make} ${car.model}.');
      return false;
    }
    if (buyer.balance < car.price) {
      print('${buyer.name} can\'t afford ${car.make} ${car.model}.');
      return false;
    }

    buyer.balance -= car.price;
    balance += car.price;
    car.owner = buyer;
    cars.remove(car);
    buyer.cars.add(car);
    print('$name sold ${car.make} ${car.model} to ${buyer.name} for \$${car.price.toStringAsFixed(2)}');
    return true;
  }

  void showCars() {
    if (cars.isEmpty) {
      print('$name owns no cars.');
    } else {
      print('$name owns:');
      for (var car in cars) {
        print(' - ${car.make} ${car.model}');
      }
    }
  }

  @override
  String toString() => '$name - Balance: \$${balance.toStringAsFixed(2)}';
}

void main() {
  var car1 = Car('Toyota', 'Corolla', 15000.0);
  var car2 = Car('Honda', 'Civic', 18000.0);
  var car3 = Car('Tesla', 'Model 3', 45000.0);

  var alice = Person('Alice', 50000.0);
  var bob = Person('Bob', 20000.0);

  // Buying cars
  alice.buyCar(car3); // Tesla
  bob.buyCar(car1);   // Toyota
  bob.buyCar(car2);   // Honda - insufficient funds

  print('');
  // Show ownership
  alice.showCars();
  bob.showCars();
  print('');

  // Selling cars
  alice.sellCar(car3, bob); // Bob can't afford Tesla
  bob.sellCar(car1, alice); // Alice buys Toyota from Bob

  print('');
  // Show final ownership and balances
  alice.showCars();
  bob.showCars();

  print('');
  print(alice);
  print(bob);
}
