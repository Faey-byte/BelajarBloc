/// Base class untuk semua state
abstract class BangunDatarState {}

/// State awal
class BangunDatarInitial extends BangunDatarState {}

/// State loading
class BangunDatarLoading extends BangunDatarState {}

/// State sukses
class BangunDatarSuccess extends BangunDatarState {
  final double panjang;
  final double lebar;
  final double luas;
  final double keliling;
  
  BangunDatarSuccess({
    required this.panjang,
    required this.lebar,
    required this.luas,
    required this.keliling,
  });
}

/// State error
class BangunDatarError extends BangunDatarState {
  final String message;
  
  BangunDatarError(this.message);
}
