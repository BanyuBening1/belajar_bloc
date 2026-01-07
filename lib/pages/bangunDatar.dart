// bangun_datar.dart
import 'package:belajar_blog/bloc/bangun_datar_bloc.dart';
import 'package:belajar_blog/event/bangun_datar_event.dart';
import 'package:belajar_blog/state/bangun_datar_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Bangundatar extends StatelessWidget {
  const Bangundatar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BangunDatarBloc(),
      child: BangunDatarView(),
    );
  }
}

class BangunDatarView extends StatefulWidget {
  const BangunDatarView({super.key});

  @override
  State<BangunDatarView> createState() => _BangunDatarViewState();
}

class _BangunDatarViewState extends State<BangunDatarView> {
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
      appBar: AppBar(title: Text("Bangun Datar")),
      body: Container(
        margin: EdgeInsets.all(5),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(5),
                    child: TextField(
                      controller: _panjangController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Input Panjang",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(5),
                    child: TextField(
                      controller: _lebarController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: "Input Lebar",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        final panjang =
                            double.tryParse(_panjangController.text) ?? 0;
                        final lebar =
                            double.tryParse(_lebarController.text) ?? 0;

                        context.read<BangunDatarBloc>().add(
                          LuasEvent(panjang: panjang, lebar: lebar),
                        );
                      },
                      child: Text("Luas"),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        final panjang =
                            double.tryParse(_panjangController.text) ?? 0;
                        final lebar =
                            double.tryParse(_lebarController.text) ?? 0;

                        context.read<BangunDatarBloc>().add(
                          Keliling(panjang: panjang, lebar: lebar),
                        );
                      },
                      child: Text("Keliling"),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Center(
                child: BlocBuilder<BangunDatarBloc, BangunDatarState>(
                  builder: (context, state) {
                    if (state is BangunDatarLoading) {
                      return CircularProgressIndicator();
                    } else if (state is BangunDatarSuccess) {
                      return Text(
                        state.hasil,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      );
                    } else if (state is BangunDatarError) {
                      return Text(
                        state.message,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                        textAlign: TextAlign.center,
                      );
                    }
                    return Text(
                      "Hasil",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  },
                ),
              ),
            ),
            Spacer(),
            Container(
              margin: EdgeInsets.all(15),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    _panjangController.clear();
                    _lebarController.clear();
                    context.read<BangunDatarBloc>().add(ResetEvent());
                  },
                  child: Text("Reset"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
