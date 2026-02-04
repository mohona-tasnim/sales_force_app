import 'dart:math';

String generateRandomNumber({required int maxNumber, required int minNumber}) {
  var random = Random();
  return (minNumber + random.nextInt(maxNumber - minNumber)).toString();
}
