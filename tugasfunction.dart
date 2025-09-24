// File: calculator_complete.dart
import 'dart:io';

class CalculatorFunctions {
  // Function untuk operasi penjumlahan
  static double tambah(double a, double b) {
    return a + b;
  }

  // Function untuk operasi pengurangan
  static double kurang(double a, double b) {
    return a - b;
  }

  // Function untuk operasi perkalian
  static double kali(double a, double b) {
    return a * b;
  }

  // Function untuk operasi pembagian
  static double bagi(double a, double b) {
    if (b == 0) {
      throw ArgumentError('Pembagian dengan nol tidak diperbolehkan');
    }
    return a / b;
  }

  // Function untuk operasi modulus
  static double modulus(double a, double b) {
    if (b == 0) {
      throw ArgumentError('Modulus dengan nol tidak diperbolehkan');
    }
    return a % b;
  }

  // Function untuk validasi input angka
  static bool isValidNumber(String input) {
    return double.tryParse(input) != null;
  }

  // Function untuk menampilkan menu
  static void showMenu() {
    print('KALKULATOR');
    print('1. Penjumlahan (+)');
    print('2. Pengurangan (-)');
    print('3. Perkalian (×)');
    print('4. Pembagian (÷)');
    print('5. Modulus (%)');
    print('6. Keluar');
    
  }

  // Function untuk mendapatkan input angka
  static double getNumber(String prompt) {
    while (true) {
      stdout.write(prompt);
      String input = stdin.readLineSync() ?? '';
      
      if (isValidNumber(input)) {
        return double.parse(input);
      } else {
        print('Error: Masukkan angka yang valid!');
      }
    }
  }

  // Function untuk mendapatkan simbol operasi
  static String getSymbol(int choice) {
    switch (choice) {
      case 1: return '+';
      case 2: return '-';
      case 3: return '*';
      case 4: return '÷';
      case 5: return '%';
      default: return '?';
    }
  }

  // Function untuk mendapatkan nama operasi
  static String getOperationName(int choice) {
    switch (choice) {
      case 1: return 'Penjumlahan';
      case 2: return 'Pengurangan';
      case 3: return 'Perkalian';
      case 4: return 'Pembagian';
      case 5: return 'Modulus';
      default: return 'Unknown';
    }
  }

  // Function utama untuk menjalankan kalkulator
  static void runCalculator() {
    
    
    while (true) {
      showMenu();
      stdout.write('Pilih operasi (1-6): ');
      String choice = stdin.readLineSync() ?? '';
      
      if (choice == '6') {
        print('Terima kasih telah menggunakan kalkulator!');
        break;
      }
      
      if (!['1', '2', '3', '4', '5'].contains(choice)) {
        print('Pilihan tidak valid! Silakan pilih 1-6.');
        continue;
      }
      
      try {
        double num1 = getNumber('Masukkan angka pertama: ');
        double num2 = getNumber('Masukkan angka kedua: ');
        
        double result;
        int choiceInt = int.parse(choice);
        String operation = getOperationName(choiceInt);
        String symbol = getSymbol(choiceInt);
        
        switch (choice) {
          case '1':
            result = tambah(num1, num2);
            break;
          case '2':
            result = kurang(num1, num2);
            break;
          case '3':
            result = kali(num1, num2);
            break;
          case '4':
            result = bagi(num1, num2);
            break;
          case '5':
            result = modulus(num1, num2);
            break;
          default:
            result = 0;
        }
        
        // Format hasil (hilangkan .0 jika bilangan bulat)
        String formattedResult = result == result.truncateToDouble() 
            ? result.truncate().toString() 
            : result.toStringAsFixed(2);
        
        
        print('Operasi: $operation');
        print('Rumus: $num1 $symbol $num2');
        print('Hasil: $formattedResult');
        
        
      } catch (e) {
        print('Error: ${e.toString()}');
      }
    }
  }
}

// Main function
void main() {
  CalculatorFunctions.runCalculator();
}