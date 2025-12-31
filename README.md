# Vroom Companion – Dart

Vroom Companion is a simple **car buying and selling system** implemented in Dart using **object-oriented programming**.

It includes:

- `Car` class: Tracks make, model, price, and owner.
- `Person` class: Tracks name, balance, and owned cars. Supports buying and selling cars with ownership and balance checks.

---

## Features

- Buy cars if you have enough balance.
- Sell cars to another person if they can afford it.
- Automatically updates ownership and balances.
- Displays informative messages for all transactions.
- Shows the cars owned by each person at any time.

---

## How It Works

### Car Class
- `make` and `model`: Car identifiers
- `price`: Cost of the car
- `owner`: Current owner of the car (null if unsold)
- `isOwned()`: Checks if the car is owned
- `toString()`: Prints car details including ownership

### Person Class
- `name` and `balance`: Person’s details
- `cars`: List of owned cars
- `buyCar(car)`: Purchases a car if affordable and available
- `sellCar(car, buyer)`: Sells a car to another person if they can afford it
- `showCars()`: Displays all cars owned by the person
- `toString()`: Displays name and current balance

---

## Example Usage

```dart
var car1 = Car('Toyota', 'Corolla', 15000.0);
var car2 = Car('Honda', 'Civic', 18000.0);
var car3 = Car('Tesla', 'Model 3', 45000.0);

var alice = Person('Alice', 50000.0);
var bob = Person('Bob', 20000.0);

// Buying cars
alice.buyCar(car3);
bob.buyCar(car1);
bob.buyCar(car2); // Insufficient funds

// Show ownership
alice.showCars();
bob.showCars();

// Selling cars
alice.sellCar(car3, bob); // Bob can't afford Tesla
bob.sellCar(car1, alice); // Alice buys Toyota

// Show final balances and ownership
alice.showCars();
bob.showCars();

print(alice);
print(bob);

## Sample Output
Alice successfully bought Tesla Model 3 for $45000.00
Bob successfully bought Toyota Corolla for $15000.00
Sorry, Bob doesn't have enough money to buy Honda Civic.

Alice owns:
 - Tesla Model 3
Bob owns:
 - Toyota Corolla

Alice sold Tesla Model 3 to Bob - Bob can't afford Tesla

Alice owns:
 - Tesla Model 3
Bob owns:
 - Toyota Corolla

Alice - Balance: $5000.00
Bob - Balance: $5000.00
