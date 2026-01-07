abstract class BangunDatarEvent {}

class LuasEvent extends BangunDatarEvent {
  final double panjang;
  final double lebar;

  LuasEvent({required this.panjang, required this.lebar});
}

class Keliling extends BangunDatarEvent {
  final double panjang;
  final double lebar;

  Keliling({required this.panjang, required this.lebar});
}

class ResetEvent extends BangunDatarEvent{}