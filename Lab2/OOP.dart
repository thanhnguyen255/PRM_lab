
class Animal {
  String name;

 
  Animal(this.name);


  void sound() {
    print("Animal makes a sound");
  }
}


class Dog extends Animal {


  Dog(String name) : super(name);


  @override
  void sound() {
    print("$name barks");
  }
}

void main() {
  Dog dog = Dog("Buddy");

  print("Dog name: ${dog.name}");


  dog.sound();
}