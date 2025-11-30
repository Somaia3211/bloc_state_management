import 'package:bloc_clean/core/widget/app_background.dart';
import 'package:bloc_clean/core/widget/bottomNav.dart';
import 'package:bloc_clean/feachers/feacher_weather/data/models/current_city_model.dart';
import 'package:bloc_clean/feachers/feacher_weather/domain/entities/current_city_entities.dart';
import 'package:bloc_clean/feachers/feacher_weather/presentation/bloc/home_status.dart';
import 'package:bloc_clean/feachers/feacher_weather/presentation/bloc/homek_bloc.dart';
import 'package:bloc_clean/feachers/feacher_weather/presentation/screens/bookmark_screen.dart';
import 'package:bloc_clean/feachers/feacher_weather/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/*class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  @override
  void initState() {
    // TODO: implement initState
    BlocProvider.of<HomekBloc>(context).add(LoadCwEvent('Herat'));
  }
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
        ),
        body: BlocBuilder<HomekBloc,HomeState>(
            builder: (context,state){

              if(state.cwStatus is CwLoading){
                return const Center(child: Text('Loading...'),);
              }

              if(state.cwStatus is CwCompleted){
                CwCompleted cwCompleted=state.cwStatus as CwCompleted;
                CurrentCityEntites currentCityEntites=cwCompleted.currentCityEntites;
                print('currecnt city entity is ${currentCityEntites}');

                return  Center(child: Text( currentCityEntites.name.toString()),);
              }

              if(state.cwStatus is CwError){
                CwError cwError=state.cwStatus as CwError;
                String error=cwError.message;
                return  Center(child: Text(error),);
              }

              return Container();

            }),
      );
  }
}*/
class MainWrapper extends StatelessWidget {
  MainWrapper({super.key});
final PageController pageController=PageController(initialPage: 0);
  @override
  Widget build(BuildContext context) {
    List<Widget> pageWidget=[
      HomeScreen(),
      BookmarkScreen(),
    ];
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: BottomNav(pageController: pageController),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AppBackground.getBackgroundImage(),
          fit: BoxFit.cover),
        ),
        height: MediaQuery.of(context).size.height,
        child: PageView(
          controller: pageController,
          children: pageWidget,
        ),
      ),
    );
  }
}
