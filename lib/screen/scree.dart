import 'package:api_random_quote_app/controller/quoteprovider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class randomquote extends StatelessWidget {
  const randomquote({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<Quoteprovider>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Random Quote", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: (prov.isloading
          ? CircularProgressIndicator()
          : prov.error != null
          ? Text("error${prov.error}")
          : prov.fetchedquote == null
          ? Text("click the button to start ")
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.format_quote, color: Colors.grey),
                    Text(
                      "${prov.fetchedquote!.quote}",
                      style: TextStyle(color: Colors.white),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        "${prov.fetchedquote!.author}",
                        style: TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            )),
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.grey,splashColor: ,
        onPressed: () {
          prov.Randomquote();
        },
        child: prov.fetchedquote==null?Icon(Icons.restart_alt):Icon(Icons.next_plan),
      ),
    );
  }
}
