import 'package:flutter/material.dart';
import 'package:flutter_catalog/models/catalog.dart';
import 'package:flutter_catalog/widgets/Item_Widget.dart';
import 'package:flutter_catalog/widgets/drawer.dart';

 class HomePage extends StatelessWidget {

  int days = 30;
  String name = 'Coder';


  @override
  Widget build(BuildContext context) {

    final dummyList = List.generate(4, (index)=> CatalogModel.Items[0]);
    
    return Scaffold(
        appBar: AppBar(
          title: Text("Catalog App"),
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: ListView.builder(
            itemCount: dummyList.length,
            itemBuilder: (context, index){
              return ItemWidget(
                item: dummyList[index],
              );
            },
          ),
        ),
        drawer: MyDrawer(),
      );
  }
}