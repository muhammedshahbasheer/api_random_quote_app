import 'package:api_random_quote_app/model/quotemodel.dart';
import 'package:api_random_quote_app/services/services.dart';
import 'package:flutter/material.dart';

class Quoteprovider extends ChangeNotifier{
  Quoteservices _service=Quoteservices();
  Quote?_quote;
  String ?_error;
  bool _isloadin=false;
  Quote? get fetchedquote=>_quote;
  bool get isloading=>_isloadin;
  String? get error=>_error;
  Future<void> Randomquote()async{
    _isloadin=true;
    _error=null;
    try{
      _quote= await _service.fetchquote();

    }
    catch(e){
      _quote=null;
      _error=e.toString();
    }
_isloadin=false;
notifyListeners();
  }
}