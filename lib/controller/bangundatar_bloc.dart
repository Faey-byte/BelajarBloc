import 'package:belajar_bloc/Bloc/bangundatar_event.dart';
import 'package:belajar_bloc/Bloc/bangundatar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BangunDatarBloc extends Bloc<BangunDatarEvent, BangunDatarState> {
  BangunDatarBloc() : super(BangunDatarInitial()) {
    // Handle event HitungPersegiPanjang
    on<HitungPersegiPanjang>(_onHitungPersegiPanjang);
    
    // Handle event Reset
    on<ResetBangunDatar>(_onReset);
  }
  
  /// Method untuk menghitung persegi panjang
  Future<void> _onHitungPersegiPanjang(
    HitungPersegiPanjang event,
    Emitter<BangunDatarState> emit,
  ) async {
    // Emit loading
    emit(BangunDatarLoading());
    
    // Simulasi proses async
    await Future.delayed(const Duration(milliseconds: 500));
    
    try {
      // Validasi input
      if (event.panjang <= 0 || event.lebar <= 0) {
        emit(BangunDatarError('Panjang dan lebar harus lebih dari 0!'));
        return;
      }
      
      // Hitung luas dan keliling
      final double luas = event.panjang * event.lebar;
      final double keliling = 2 * (event.panjang + event.lebar);
      
      // Emit success
      emit(BangunDatarSuccess(
        panjang: event.panjang,
        lebar: event.lebar,
        luas: luas,
        keliling: keliling,
      ));
    } catch (e) {
      emit(BangunDatarError('Terjadi kesalahan: ${e.toString()}'));
    }
  }
  
  /// Method untuk reset
  void _onReset(
    ResetBangunDatar event,
    Emitter<BangunDatarState> emit,
  ) {
    emit(BangunDatarInitial());
  }
}
