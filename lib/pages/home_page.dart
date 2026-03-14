import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:flutter_catalog/models/catalog.dart';
import 'package:flutter_catalog/widgets/Item_Widget.dart';
import 'package:flutter_catalog/widgets/drawer.dart';

 class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int days = 30;

  String name = 'Coder';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {
    await Future.delayed(Duration(seconds: 2));
    final catalogJson = await rootBundle.loadString("assets/files/catalog.json");
    final decodeddata = jsonDecode(catalogJson);
    var productsData = decodeddata['products'];
    
    CatalogModel.Items = List.from(productsData).map<Item>((item) => Item.formMap(item)).toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
        appBar: AppBar(
          title: Text("Catalog App"),
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: (CatalogModel.Items!= null && CatalogModel.Items.isNotEmpty) ? 
          // ListView.builder(
          //   itemCount: CatalogModel.Items.length,
          //   itemBuilder: (context, index){
          //     return ItemWidget(
          //       item: CatalogModel.Items[index],
          //     );
          //   },
          // )
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              ), 
            itemBuilder: (context, index){
              final item = CatalogModel.Items[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)
                ),
                child: GridTile(
                  header: Container(
                    child: Text(
                      item.name,
                      style: TextStyle(
                        color: Colors.white,
                      ),
                      ),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                    ),
                    ),

                  child: Image.network(item.image),
                  
                  footer: Container(
                    child: Text(
                      item.price.toString(),
                      style: TextStyle(
                        color: Colors.white,
                      ),
                      ),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black,
                    ),
                    ),
                  ),
                );
            }, 
            itemCount: CatalogModel.Items.length,
          )
          :Center(
            child: CircularProgressIndicator(),
          ),
        ),
        drawer: MyDrawer(),
      );
  }
}