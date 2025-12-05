import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
class Api {
  //get
  Future<dynamic> get({required String url ,  String? token}) async {
    Map<String, String> headers = {
      'Accept': 'application/json'
    };
    if (token != null) {
      //without this . the request send 401
      headers.addAll({
        'Authorization': 'Bearer $token',
      });
    }
    http.Response response = await http.get(Uri.parse(url),headers: headers);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        'there is a problem with status Code ${response.statusCode}',
      );
    }
  }

//post
  Future<dynamic> post({
    required String url,
    @required dynamic body,
    @required String? token,
  }) async {
    Map<String, String> headers = {};
    if (token != null) {
      headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        'Content-Type': 'from-data',
      });
    }
    http.Response response = await http.post(Uri.parse('https://fakestoreapi.com/products'),
      body: body,
      headers: headers,
    );
    if (response.statusCode == 200) {
      print(response.body);
      return jsonDecode(response.body);
    } else {
      throw Exception(
        'there is a problem with status Code ${response.statusCode}  with body ${response.body }',
      );
    }
  }
  //put
  Future<dynamic> put({
    required String url,
    @required dynamic body,
    @required String? token,
  }) async {
    Map<String, String> headers = {};
    if (token != null) {
      headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
        'Content-Type': 'application/x-www-form-urlencoded',
      });
    }
    http.Response response = await http.post(Uri.parse('https://fakestoreapi.com/products'),
      body: body,
      headers: headers,
    );
    if (response.statusCode == 200 || response.statusCode==201) {
      print(response.body);
      return jsonDecode(response.body);
    }
    else {
      throw Exception(
        'there is a problem with status Code ${response.statusCode}  with body ${response.body }',
      );
    }
  }
}


