import 'dart:async';

Future<void> main() async {
  print("========== Exercise 1 ==========");
  await exercise1();

  print("\n========== Exercise 2 ==========");
  await exercise2();

  print("\n========== Exercise 3 ==========");
  await exercise3();

  print("\n========== Exercise 4 ==========");
  await exercise4();

  print("\n========== Exercise 5 ==========");
  exercise5();
}

////////////////////////////////////////////////////////////
/// Exercise 1 – Product Model & Repository
////////////////////////////////////////////////////////////

class Product {
  int id;
  String name;
  double price;

  Product(this.id, this.name, this.price);

  @override
  String toString() {
    return "Product(id: $id, name: $name, price: $price)";
  }
}

class ProductRepository {
  // Danh sách sản phẩm giả lập
  List<Product> products = [
    Product(1, "Laptop", 1200),
    Product(2, "Mouse", 25),
  ];

  // StreamController phát realtime
  final StreamController<Product> _controller =
      StreamController<Product>.broadcast();

  // Lấy tất cả sản phẩm
  Future<List<Product>> getAll() async {
    await Future.delayed(Duration(seconds: 1));
    return products;
  }

  // Stream realtime khi thêm sản phẩm
  Stream<Product> liveAdded() {
    return _controller.stream;
  }

  // Thêm sản phẩm mới
  void addProduct(Product product) {
    products.add(product);
    _controller.add(product);
  }

  void dispose() {
    _controller.close();
  }
}

Future<void> exercise1() async {
  ProductRepository repo = ProductRepository();

  // Listen stream
  repo.liveAdded().listen((product) {
    print("New Product Added: $product");
  });

  // Lấy danh sách
  List<Product> list = await repo.getAll();

  print("Initial Products:");
  for (var p in list) {
    print(p);
  }

  // Thêm mới
  repo.addProduct(Product(3, "Keyboard", 50));
  repo.addProduct(Product(4, "Monitor", 300));

  await Future.delayed(Duration(seconds: 1));

  repo.dispose();
}

////////////////////////////////////////////////////////////
/// Exercise 2 – User Repository with JSON
////////////////////////////////////////////////////////////

class User {
  String name;
  String email;

  User({
    required this.name,
    required this.email,
  });

  // Constructor parse JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      email: json['email'],
    );
  }

  @override
  String toString() {
    return "User(name: $name, email: $email)";
  }
}

class UserRepository {
  Future<List<User>> fetchUsers() async {
    await Future.delayed(Duration(seconds: 1));

    // JSON giả lập từ API
    List<Map<String, dynamic>> jsonData = [
      {
        "name": "Alice",
        "email": "alice@gmail.com",
      },
      {
        "name": "Bob",
        "email": "bob@gmail.com",
      },
      {
        "name": "Charlie",
        "email": "charlie@gmail.com",
      }
    ];

    // Convert JSON -> User object
    return jsonData.map((e) => User.fromJson(e)).toList();
  }
}

Future<void> exercise2() async {
  UserRepository repo = UserRepository();

  List<User> users = await repo.fetchUsers();

  print("User List:");
  for (var user in users) {
    print(user);
  }
}

////////////////////////////////////////////////////////////
/// Exercise 3 – Async + Microtask Debugging
////////////////////////////////////////////////////////////

Future<void> exercise3() async {
  print("Start");

  // Microtask queue
  scheduleMicrotask(() {
    print("Microtask Executed");
  });

  // Event queue
  Future(() {
    print("Future Callback Executed");
  });

  print("End");

  await Future.delayed(Duration(milliseconds: 100));

  /*
    Output:
    Start
    End
    Microtask Executed
    Future Callback Executed
  */
}

////////////////////////////////////////////////////////////
/// Exercise 4 – Stream Transformation
////////////////////////////////////////////////////////////

Future<void> exercise4() async {
  // Stream số từ 1 -> 5
  Stream<int> numbers = Stream.fromIterable([1, 2, 3, 4, 5]);

  // Bình phương
  Stream<int> squares = numbers.map((n) => n * n);

  // Lọc số chẵn
  Stream<int> evenSquares =
      squares.where((number) => number % 2 == 0);

  print("Even Squares:");

  await for (var value in evenSquares) {
    print(value);
  }

  /*
    1 2 3 4 5
    ->
    1 4 9 16 25
    ->
    4 16
  */
}

////////////////////////////////////////////////////////////
/// Exercise 5 – Factory Constructors & Cache
////////////////////////////////////////////////////////////

class Settings {
  // Singleton instance
  static final Settings _instance = Settings._internal();

  // Private constructor
  Settings._internal();

  // Factory constructor
  factory Settings() {
    return _instance;
  }

  String theme = "Dark";
}

void exercise5() {
  Settings a = Settings();
  Settings b = Settings();

  print("Are a and b identical?");
  print(identical(a, b));

  // Test shared data
  a.theme = "Light";

  print("Theme from b:");
  print(b.theme);

  /*
    Output:
    true
    Light
  */
}