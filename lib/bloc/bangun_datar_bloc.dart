import 'package:flutter_bloc/flutter_bloc.dart';
import 'bangun_datar_event.dart';
import 'bangun_datar_state.dart';

class BangunDatarBloc extends Bloc<BangunDatarEvent, BangunDatarState> {
  BangunDatarBloc() : super(BangunDatarInitial()) {
    on<HitungLuasEvent>((event, emit) {
      final luas = event.panjang * event.lebar;
      emit(BangunDatarHasil("Luas = $luas"));
    });

    on<HitungKelilingEvent>((event, emit) {
      final keliling = 2 * (event.panjang + event.lebar);
      emit(BangunDatarHasil("Keliling = $keliling"));
    });

    on<ResetEvent>((event, emit) {
      emit(BangunDatarInitial());
    });
  }
}
