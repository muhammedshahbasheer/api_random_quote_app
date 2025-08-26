import 'package:api_random_quote_app/controller/quoteprovider.dart';
import 'package:api_random_quote_app/screen/scree.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (context) => Quoteprovider(),child: MyApp(),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: randomquote(),debugShowCheckedModeBanner: false,
    );
  }
}
