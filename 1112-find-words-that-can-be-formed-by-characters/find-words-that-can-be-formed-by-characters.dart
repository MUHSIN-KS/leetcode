
class Solution {
  int countCharacters(List<String> words, String chars) {
    int count = 0;

    for (String word in words) {
      List<String> temp = chars.split('');

      bool valid = true;

      for (String letter in word.split('')) {
        if (temp.contains(letter)) {
          temp.remove(letter);
        } else {
          valid = false;
          break;
        }
      }

      if (valid) {
        count += word.length;
      }
    }

    return count;
  }
}
