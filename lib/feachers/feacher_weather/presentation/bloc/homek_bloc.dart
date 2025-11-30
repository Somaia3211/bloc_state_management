import 'package:bloc/bloc.dart';
import 'package:bloc_clean/core/resources/data_state.dart';
import 'package:bloc_clean/feachers/feacher_weather/domain/usecases/get_current_weather_usecase.dart';
import 'package:bloc_clean/feachers/feacher_weather/presentation/bloc/home_status.dart';
import 'package:meta/meta.dart';

part 'homek_event.dart';
part 'homek_state.dart';

class HomekBloc extends Bloc<HomekEvent, HomeState> {
  GetCurrentWeatherUseCase currentWeatherUseCase;
  HomekBloc(this.currentWeatherUseCase) : super(HomeState(cwStatus: CwLoading())) {


    on<HomekEvent>((event, emit)  {
      // TODO: implement event handler
    });
    on<LoadCwEvent>((event,emit) async {
      emit(state.copyWith(CwLoading()));

      DataState dataState= await currentWeatherUseCase(event.cityName);
      if(dataState is DataSuccess){
        emit(state.copyWith(CwCompleted(dataState.data)));
      }

      if(dataState is DataFailed){
        emit(state.copyWith(CwError(dataState.error!)));
      }

    });
  }


}
