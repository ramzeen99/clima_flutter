import 'package:http/http.dart' as http;
import 'dart:convert';

class NetworkerHelper {
  NetworkerHelper(this.url);

  final String url;

  Future getData() async {
    http.Response response = await http.get(
      //method de http :  c'est le get
      Uri.parse(
        url, //
      ),
    );
    if (response.statusCode == 200) {
      String data = response.body;

      return jsonDecode(data);
    } else {
      print(response.statusCode);
    }
  }
}
