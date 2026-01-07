abstract class BangunDatarState {}

class BangunDatarInitial extends BangunDatarState {}

class BangunDatarHasil extends BangunDatarState {
  final String hasil;

  BangunDatarHasil(this.hasil);
}
