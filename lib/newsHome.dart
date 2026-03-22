import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class NewsHome extends StatelessWidget {
  final List<Map<String, String>> news = List.generate(
    20,
    (i) => {
      'title': 'Заголовок новости ${i + 1}',
      'subtitle': 'Описание новости ${i + 1}',
      'image': 'https://picsum.photos/seed/news$i/400/200',
    },
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Новости')),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: news.length,
        itemBuilder: (context, index) {
          final item = news[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8),
            elevation: 1,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(item['image']!,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
              ),
              Padding(padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['title']!, 
                  style: Theme.of(context).textTheme.titleLarge,),
                  SizedBox(height: 8,),
                  Text(item['subtitle']!,
                  style: Theme.of(context).textTheme.bodyMedium,),
                  
                ],

              ),
              
              )
            ],),

          );
        },
      ),
    );
  }
}
