import 'package:belajar_bloc/Bloc/bangundatar_event.dart';
import 'package:belajar_bloc/Bloc/bangundatar_state.dart';
import 'package:belajar_bloc/controller/bangundatar_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BangunDatar extends StatelessWidget {
  const BangunDatar({super.key});

  @override
  Widget build(BuildContext context) {
    // BlocProvider untuk menyediakan BangunDatarBloc
    return BlocProvider(
      create: (context) => BangunDatarBloc(),
      child: const BangunDatarView(),
    );
  }
}

class BangunDatarView extends StatefulWidget {
  const BangunDatarView({super.key});

  @override
  State<BangunDatarView> createState() => _BangunDatarViewState();
}

class _BangunDatarViewState extends State<BangunDatarView> {
  // Controller untuk TextField
  final TextEditingController _panjangController = TextEditingController();
  final TextEditingController _lebarController = TextEditingController();
  
  @override
  void dispose() {
    _panjangController.dispose();
    _lebarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hitung Luas Bangun Datar"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(5),
          child: Column(
            children: [
            // Input Panjang dan Lebar
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(5),
                    child: TextField(
                      controller: _panjangController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Panjang',
                        suffixText: 'cm',
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(5),
                    child: TextField(
                      controller: _lebarController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Lebar',
                        suffixText: 'cm',
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 10),
            
            // Tombol Hitung dan Reset
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(5),
                    child: ElevatedButton(
                      onPressed: () => _hitungLuas(context),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                      ),
                      child: const Text('Hitung'),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(5),
                    child: OutlinedButton(
                      onPressed: () => _reset(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                      ),
                      child: const Text('Reset'),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Bloc Builder untuk menampilkan hasil
            BlocBuilder<BangunDatarBloc, BangunDatarState>(
              builder: (context, state) {
                if (state is BangunDatarInitial) {
                  return _buildInitialWidget();
                } else if (state is BangunDatarLoading) {
                  return _buildLoadingWidget();
                } else if (state is BangunDatarSuccess) {
                  return _buildSuccessWidget(state);
                } else if (state is BangunDatarError) {
                  return _buildErrorWidget(state);
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
      ),
    );
  }
  
  // Method untuk trigger event hitung
  void _hitungLuas(BuildContext context) {
    final panjang = double.tryParse(_panjangController.text) ?? 0;
    final lebar = double.tryParse(_lebarController.text) ?? 0;
    
    // Kirim event ke BLoC
    context.read<BangunDatarBloc>().add(
      HitungPersegiPanjang(panjang: panjang, lebar: lebar),
    );
  }
  
  // Method untuk trigger event reset
  void _reset(BuildContext context) {
    _panjangController.clear();
    _lebarController.clear();
    
    // Kirim event reset ke BLoC
    context.read<BangunDatarBloc>().add(ResetBangunDatar());
  }
  
  // Widget untuk state initial
  Widget _buildInitialWidget() {
    return Container(
      margin: const EdgeInsets.all(5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Column(
        children: [
          Icon(Icons.calculate, size: 50, color: Colors.grey),
          SizedBox(height: 10),
          Text(
            'Masukkan panjang dan lebar\nkemudian tekan tombol Hitung',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
  
  // Widget untuk state loading
  Widget _buildLoadingWidget() {
    return Container(
      margin: const EdgeInsets.all(5),
      padding: const EdgeInsets.all(20),
      child: const Column(
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 10),
          Text('Sedang menghitung...'),
        ],
      ),
    );
  }
  
  // Widget untuk state success
  Widget _buildSuccessWidget(BangunDatarSuccess state) {
    return Container(
      margin: const EdgeInsets.all(5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        border: Border.all(color: Colors.green),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hasil Perhitungan:',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(),
          _buildResultRow('Panjang', '${state.panjang} cm'),
          _buildResultRow('Lebar', '${state.lebar} cm'),
          const SizedBox(height: 10),
          _buildResultRow('Luas', '${state.luas} cm²', isBold: true),
          _buildResultRow('Keliling', '${state.keliling} cm', isBold: true),

        ],
      ),
    );
  }
  
  // Widget untuk state error
  Widget _buildErrorWidget(BangunDatarError state) {
    return Container(
      margin: const EdgeInsets.all(5),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        border: Border.all(color: Colors.red),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.error, color: Colors.red),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              state.message,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
  
  // Helper widget untuk row hasil
  Widget _buildResultRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
