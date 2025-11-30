part of 'homek_bloc.dart';


 class HomeState {
   CwStatus cwStatus;

   HomeState({required this.cwStatus});

   HomeState copyWith( CwStatus? newCwStatus){
     return HomeState(cwStatus: newCwStatus ?? cwStatus);
   }
}

