import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  PageController pageController;
   BottomNav({super.key,required this.pageController});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      notchMargin: 5,
      color: Colors.blue,
      child: SizedBox(
        height: 63,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(onPressed: (){
              pageController.animateToPage(0, duration: const Duration(microseconds: 300), curve: Curves.easeInOut);

            }, icon:Icon(Icons.home) ),
            SizedBox(),
            IconButton(onPressed: (){
              pageController.animateToPage(1, duration: const Duration(microseconds: 300), curve: Curves.easeInOut);
            }, icon:Icon(Icons.bookmark) ),
          ],
        ),
      ),
    );
  }
}
