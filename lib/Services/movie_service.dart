import 'dart:io';

import 'package:filmexplore/Services/moviedb.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

abstract class IMovieService {
  Future<List<MovieDBService>?> getItemToService();
}
class MovieService implements IMovieService{
  final Dio _dio;
  MovieService() : _dio = Dio(BaseOptions(baseUrl: "https://api.themoviedb.org/3/movie/popular?api_key=9c8a0751997faa2018f84eabd0bab056"));
  @override
  Future<List<MovieDBService>?> getItemToService() async {
  
    try{
      final response = await _dio.get("https://api.themoviedb.org/3/movie/popular?api_key=9c8a0751997faa2018f84eabd0bab056");
      if(response.statusCode == HttpStatus.ok){
        final _datas = response.data;
        if(_datas is List){
          return _datas.map((e)=> MovieDBService.fromJson(e)).toList();
        }
      }
    }on DioException catch (exception){
      _ShowDebug.showDioError(exception,this);
    }
    return null;

  }

}class _ShowDebug {
  static void showDioError<T>(DioException error, T type) {
    if (kDebugMode) {
      print(error.message);
      print(type);
      print("---------");
    }
  }
}

