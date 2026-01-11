import 'dart:io';

void main() {
  // 1. 入力を文字列として読み込む（100桁あるので数値変換はNG）
  String? x = stdin.readLineSync()?.trim();
  if (x == null || x.isEmpty) return;

  // 2. 一文字ずつバラバラにしてリストに入れる
  List<String> digits = x.split('');

  // 3. 小さい順（昇順）に並べ替える
  digits.sort();

  // 4. 先頭が '0' の場合の処理
  if (digits[0] == '0') {
    // 0以外の最小の数字がどこにあるか探す
    int firstNonZeroIndex = -1;
    for (int i = 0; i < digits.length; i++) {
      if (digits[i] != '0') {
        firstNonZeroIndex = i;
        break;
      }
    }

    // 0以外の最小の数字が見つかったら、それを先頭の '0' と入れ替える
    if (firstNonZeroIndex != -1) {
      String temp = digits[0];
      digits[0] = digits[firstNonZeroIndex];
      digits[firstNonZeroIndex] = temp;
    }
  }

  // 5. リストを繋げて文字列として出力
  print(digits.join(''));
}