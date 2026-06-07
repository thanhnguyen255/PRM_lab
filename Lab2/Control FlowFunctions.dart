
int square(int number) {
  return number * number;
}


void main(){
   int score = 75;

  // If-else
  if (score >= 50) {
    print("Pass");
  } else {
    print("Fail");
  }


  String grade = "A";

  switch (grade) {
    case "A":
      print("Excellent");
      break;

    case "B":
      print("Good");
      break;

    default:
      print("Average");
  }

    for (int i = 1; i <= 5; i++) {
    print("Number: $i");
  }
   
  print (square(2));
}