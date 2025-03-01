import 'package:flutter/material.dart';

class MainpageView extends StatefulWidget {
  const MainpageView({super.key});

  @override
  State<MainpageView> createState() => _MainpageViewState();
}

class _MainpageViewState extends State<MainpageView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome to the Filmexplore'),
      ),
      body: ListView.builder(
        itemCount: 15,
        itemBuilder: (context,index){
          print(index);
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: SizedBox(child: Container(width: 50,height:50,color: Colors.transparent,
          child: ListView.builder(
            itemCount: 15,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context,index){
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(width: 50,height:50, color:  Colors.blue,));
          }),
          )),
        );
      }),
    );
  }
}