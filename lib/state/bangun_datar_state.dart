abstract class BangunDatarState {}

class BangunDatarInitial extends BangunDatarState {}

class BangunDatarLoading extends BangunDatarState {}

class BangunDatarSuccess extends BangunDatarState {
  final String hasil;
  final String tipeHitung;

  BangunDatarSuccess({required this.hasil, required this.tipeHitung});
}

class BangunDatarError extends BangunDatarState {
  final String message;

  BangunDatarError({required this.message});
}
