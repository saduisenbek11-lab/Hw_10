import 'package:flutter/material.dart';
import 'contans.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final String category;
  final int rating;
  final bool sale;

  ProductCard({
    required this.image,
    required this.title,
    required this.price,
    required this.category,
    required this.rating,
    this.sale = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(paddingSize),
                child: Image.asset(
                  image,
                  height: imageHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 120,
                    color: Colors.red,
                    child: Center(child: Text('Ошибка'),
                    ),
                  ),
                ),
              ),
              if(sale)
              Positioned(
                top: 4,
                left: 4,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('SALE', style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),

          Row(
            children: [
              Flexible(child: Text(
                title,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.visible,
                softWrap: true,
              ),
              ),
              Spacer(),
              Text(
                price,
                style: TextStyle(fontSize: 14,
                color: priceColor,
                fontWeight: FontWeight.bold),
              ),
            ], 
          ),
          SizedBox(height: 8),
        
         Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for(int i = 1; i<=5; i++)
            Icon(
              i <=rating ? Icons.star : Icons.star_border,
              size: 16,

            ),
          ],
         ), 
          
          Container(
            padding: EdgeInsets.symmetric(horizontal: 11,vertical: 4),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(10),
              border: BoxBorder.all(
                color: Colors.blue,
                width: 2.0,
              ),
            ),
            child: Text(
              category,
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),




          Align(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                onPressed: () {}, 
                child: Text('Купить')),
            ),
          ),
             const SizedBox(height: 8),
            OutlinedButton(
               onPressed: () { 
               // Пока пусто
             },
             child: Text('В избранное'),
          ),
           const SizedBox(height: 2),
        ],
             
      ),
    );
  }

  
}