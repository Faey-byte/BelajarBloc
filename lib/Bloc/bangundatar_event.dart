/// Base class untuk semua event
abstract class BangunDatarEvent {}

/// Event untuk menghitung persegi panjang
class HitungPersegiPanjang extends BangunDatarEvent {
  final double panjang;
  final double lebar;
  
  HitungPersegiPanjang({
    required this.panjang,
    required this.lebar,
  });
}

/// Event untuk reset
class ResetBangunDatar extends BangunDatarEvent {}