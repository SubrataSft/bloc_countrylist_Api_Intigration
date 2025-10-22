import 'dart:convert';

import 'package:country_list_app/models/country.dart';
import 'package:http/http.dart' as http;


class CountryRepository {
  static const String _baseUrl = "https://countrylist.teamrabbil.com/api";
  static const String _countryEndpoint = "/country-list";


Future<List<Country>> getCountries()async{

try{

  final response=await http.get(Uri.parse("$_baseUrl$_countryEndpoint"),
      headers: {"Content-Type": "application/json"}
  );
  if(response.statusCode==200){

    final List<dynamic> jsonData = jsonDecode(response.body);
    return jsonData.map((json)=>Country.fromJson(json)).toList();

  }else{
    throw Exception("this is faild: ${response.statusCode}");
  }
}
    catch(e){

  throw Exception("This is double failed:$e");
    }
}

}