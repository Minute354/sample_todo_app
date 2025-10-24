import 'package:flutter/material.dart';
import 'package:sample_todo_app/controllers/product_controller.dart';
import 'package:sample_todo_app/models/product_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
  
}


class _HomeScreenState extends State<HomeScreen> {
  final ProductController productController= ProductController();
  List<ProductModel> products=[];

  Future<void> fetchloadeddata()async{
    List<ProductModel> fetchloadedproducts =await productController.fetchProducts();
    products=fetchloadedproducts;
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   fetchloadeddata();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text("Products list"),
        actions: [
          IconButton(onPressed: () {
            setState(() {
              fetchloadeddata();
            });
          }, icon: Icon(Icons.refresh))
        ],

      ),
      body: Expanded(child: Container(
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) =>Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                CircleAvatar(
                  child: Image.network(products[index].image.toString()),
                ),
                Center(child: Container(child: Text(products[index].description.toString(),style:TextStyle(fontSize: 10) ,),color: Colors.yellow,)),
                SizedBox(height: 30,)
              ],
            ),
          ) ,),
      )),
    );
  }
}