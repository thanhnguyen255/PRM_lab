
Future<String> fetchData() async {

  // Simulate delay
  await Future.delayed(Duration(seconds: 2));

  return "Data loaded";
}

void main() async {


  String? name;

  print(name ?? "Name is null");


  String result = await fetchData();

  print(result);
}