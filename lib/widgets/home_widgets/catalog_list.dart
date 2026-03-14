import 'package:flutter/material.dart';
import 'package:flutter_catalog/models/catalog.dart';
import 'package:flutter_catalog/pages/home_detal_page.dart';
import 'package:flutter_catalog/widgets/home_widgets/catalog_image.dart';
import 'package:flutter_catalog/widgets/themes.dart';
import 'package:velocity_x/velocity_x.dart';



class CatalogList extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: CatalogModel.Items.length,
      itemBuilder: (context, index){
        final catalog = CatalogModel.getByPosition(index);
        return InkWell(
          onTap: ()=>Navigator.push(
            context, MaterialPageRoute(
              builder: (context)=>HomeDetailPage(
                catalog: catalog,
                ),
          ),
          ),
          child: CatalogItem(catalog: catalog),
        );
      },
      );
  }
}


class CatalogItem extends StatelessWidget {
  final Item catalog;

  const CatalogItem({Key? key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return VxBox(
      child: Row(
        children: [
          Hero(
            tag: Key(catalog.id.toString()),
            child: CatalogImage(
              image: catalog.image,
              ),
          ),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                catalog.name.text.color(context.theme.colorScheme.onSurface).bold.make(),
                catalog.desc.text.textStyle(context.captionStyle).make(),
                10.heightBox,
                ButtonBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  buttonPadding: EdgeInsets.zero,
                  children: [
                    "\$${catalog.price}".text.bold.xl.make(),
                    ElevatedButton(onPressed: (){},
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        // MyTheme.darkBluishColor
                        context.theme.floatingActionButtonTheme.backgroundColor
                        ,
                        ),
                        shape: WidgetStateProperty.all(
                          StadiumBorder(),
                        ),
                        foregroundColor: WidgetStateProperty.all(
                          Colors.white,
                        ),
                    ), 
                    child: "Add to Cart".text.make(),
                    ),
                  ],
                ).pOnly(right: 8.0),
              ],
            ),
            )
        ],
      ),
    ).roundedLg.color(context.cardColor).square(150).make().py16();
  }
}

