import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:news/core/apis/models/news_response.dart';
import 'package:flutter/material.dart';
import 'package:news/core/extensions/extension.dart';
import 'package:news/main.dart';

class ApiManager {
  static final _dio = Dio(
    BaseOptions(
      baseUrl: "https://newsapi.org/v2/",
      followRedirects: false,
      headers: {"x-api-key": "d8d8b78d149c4e1b854a84991ac67d34"},
      validateStatus: (status) {
        if (status == 401) {
          Navigator.pushReplacement(
            navigatorKey.currentContext!,
            MaterialPageRoute(
              builder: (context) {
                return Scaffold(
                  body: Center(
                    child: Text(
                      "Log in",
                      style: context.appTextTheme.bodyMedium,
                    ),
                  ),
                );
              },
            ),
          );
        }
        return true;
      },
    ),
  );

  Future<List<Articles>> getNews(String sourceId) async {
    try {
      var response = await _dio.get("everything?sources=$sourceId");
      if (response.statusCode == 200) {
        var data = NewsResponse.fromJson(response.data);
        return data.articles ?? [];
      } else {
        throw response.data;
      }
    } catch (e, s) {
      print(e);
      print(s);
      rethrow;
    }
  }
  Future<List<Source>> getSources(String categoryId) async{
    try{
      var response = await _dio.get("top-headlines/sources", queryParameters: {
        "category" : categoryId
      });
      List<Source> sources = [];
      if(response.statusCode == 200){
        var data = response.data["sources"];
        for (var e in data){
          sources.add(Source.fromJson(e));
        }
        return sources ?? [];
      }else{
        throw response.data;
      }
    }catch(e, s){
      print(e);
      print(s);
      rethrow;
    }
  }
}
