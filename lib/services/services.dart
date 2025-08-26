import 'package:api_random_quote_app/model/quotemodel.dart';
import 'package:http/http.dart' as http;

class Quoteservices{
  final String url="https://dummyjson.com/quotes/random";
  Future<Quote> fetchquote() async{
  
      final Response=await http.get(Uri.parse(url));
      if(Response.statusCode==200)
      {
        return quoteFromJson(Response.body);
      }
      else{
      throw Exception("faild ${Response.statusCode}");
      }
  
  }
}