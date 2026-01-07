import 'package:belajar_blog/event/bangun_datar_event.dart';
import 'package:belajar_blog/state/bangun_datar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BangunDatarBloc extends Bloc<BangunDatarEvent, BangunDatarState> {
  BangunDatarBloc() : super(BangunDatarInitial()) {
    on<LuasEvent>(_onHitungLuas);
    on<Keliling>(_onHitungKeliling);
    on<ResetEvent>(_onReset);
  }

  void _onHitungLuas(LuasEvent event, Emitter<BangunDatarState> emit) {
    try {
      emit(BangunDatarLoading());

      if (event.panjang <= 0 || event.lebar <= 0) {
        emit(BangunDatarError(message: "Panjang dan lebar harus lebih dari 0"));
        return;
      }

      final luas = event.panjang * event.lebar;
      emit(
        BangunDatarSuccess(
          hasil: "Luas: ${luas.toStringAsFixed(2)}",
          tipeHitung: "Luas",
        ),
      );
    } catch (e) {
      emit(BangunDatarError(message: "Terjadi kesalahan: ${e.toString()}"));
    }
  }

  void _onHitungKeliling(
    Keliling event, // Ubah dari BangunDatarEvent menjadi Keliling
    Emitter<BangunDatarState> emit,
  ) {
    try {
      emit(BangunDatarLoading());

      if (event.panjang <= 0 || event.lebar <= 0) {
        emit(BangunDatarError(message: "Panjang dan lebar harus lebih dari 0"));
        return;
      }

      final keliling = 2 * (event.panjang + event.lebar);
      emit(
        BangunDatarSuccess(
          hasil: "Keliling: ${keliling.toStringAsFixed(2)}",
          tipeHitung: "Keliling",
        ),
      );
    } catch (e) {
      emit(BangunDatarError(message: "Terjadi kesalahan: ${e.toString()}"));
    }
  }
  void _onReset(ResetEvent event, Emitter<BangunDatarState> emit) {
    emit(BangunDatarInitial());
  }
}
