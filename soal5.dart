import 'dart:io';

void main() {
  List<String> input1 = stdin.readLineSync()!.split(' ');
  int n = int.parse(input1[0]);
  int m = int.parse(input1[1]);
  List<int> tinggi = stdin.readLineSync()!.split(' ').map(int.parse).toList();

  int hasil = cariBatasTertinggi(n, m, tinggi);
  print(hasil);
}

int cariBatasTertinggi(int n, int m, List<int> tinggi) {
  int low = 0;
  int high = tinggi.reduce((a, b) => a > b ? a : b);
  int hasil = -1;

  while (low <= high) {
    int mid = (low + high) ~/ 2;
    int totalKayu = 0;

    for (int t in tinggi) {
      if (t > mid) totalKayu += t - mid;
    }

    if (totalKayu >= m) {
      hasil = mid;
      low = mid + 1; // cari batas lebih tinggi
    } else {
      high = mid - 1; // turunkan batas
    }
  }

  return hasil;
}
