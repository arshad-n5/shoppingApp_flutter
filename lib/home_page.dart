import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  final List<String> filters= const ["All","Addidas","Nike","Bata"];

  @override
  Widget build(BuildContext context) {
    final border=OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromRGBO(225, 225, 225, 1)
                  ),
                  borderRadius: BorderRadius.horizontal(left: Radius.circular(50))
                );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
           Row(
            children: [
               Padding(
                 padding: const EdgeInsets.all(20.0),
                 child: Text(
                               "Shoes\n Collection",
                               style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32 ),
                             ),
               ),
            Expanded(child: TextField(
              decoration: InputDecoration(
                hintText: "Search",
                prefixIcon: Icon(Icons.search),
                border: border,
                enabledBorder: border,
                focusedBorder: border
              ),
            )
            ),
            

            ],
           ),
           SizedBox(
            height: 120,
             child: ListView.builder(
                itemCount: filters.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: 
              (context,index){
                final filter=filters[index];
                 return Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 8
                   ),
                   child: Chip(label: Text( filter ),
                  side: BorderSide(
                    color: Color.fromRGBO(245, 247, 249, 1 )
                  ),
                  shape: RoundedRectangleBorder( 
                    borderRadius: BorderRadius.circular(30)
                  ),

              
                   backgroundColor: Color.fromRGBO(245, 247, 249, 1 ),
                   padding: EdgeInsets.symmetric(horizontal: 20,vertical: 15
                   ),
                   ),
                 );
             
             
             
              }
              ,),
           )
          ],
        ),
      ),
    );
  }
}
