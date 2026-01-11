import 'dart:io';

void main() {
  // 標準入力から全ての行を読み込む（自動採点システムの癖に対応）
  while (true) {
    String? line = stdin.readLineSync();

    // 入力がなくなったら終了
    if (line == null || line.trim().isEmpty) break;

    // 数値に変換
    int? a = int.tryParse(line.trim());
    if (a == null) continue;

    // 移動距離は (全マスの数 - 現在地の1マス)
    int distance = a - 1;

    // 切り上げ計算：(距離 + サイコロの最大値 - 1) ~/ サイコロの最大値
    int answer = (distance + 5) ~/ 6;

    // 結果を出力
    print(answer);
  }
}