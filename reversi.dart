import 'dart:io';

void main() {
  String? s = stdin.readLineSync();
  if (s == null || s.isEmpty) return;

  // 初期配置: 左が黒(0)、右が白(1)
  // index 0 が一番左、index 1 が一番右
  // 石の状態を管理：Listの0番目が一番左、最後が一番右
  List<String> board = ['B', 'W'];

  for (int i = 0; i < s.length; i++) {
    String currentColor = (i % 2 == 0) ? 'B' : 'W';

    if (s[i] == 'L') {
      // 左端に置く
      int targetIndex = -1;
      // 自分と同じ色がどこにあるか左から探す
      for (int j = 0; j < board.length; j++) {
        if (board[j] == currentColor) {
          targetIndex = j;
          break;
        }
      }

      board.insert(0, currentColor);
      if (targetIndex != -1) {
        // 同じ色があったら、その間（新しく入れた0番目からtargetIndexまで）を全部塗りつぶす
        // insertしたので位置が1ずれることに注意
        for (int j = 0; j <= targetIndex + 1; j++) {
          board[j] = currentColor;
        }
      }
    } else {
      // 右端に置く
      int targetIndex = -1;
      // 自分と同じ色がどこにあるか右から探す
      for (int j = board.length - 1; j >= 0; j--) {
        if (board[j] == currentColor) {
          targetIndex = j;
          break;
        }
      }

      board.add(currentColor);
      if (targetIndex != -1) {
        // 同じ色があったら、その間を全部塗りつぶす
        for (int j = targetIndex; j < board.length; j++) {
          board[j] = currentColor;
        }
      }
    }
  }

  // 黒(B)と白(W)を数える
  int black = board.where((c) => c == 'B').length;
  int white = board.where((c) => c == 'W').length;
  print("$black $white");
}