import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../config/constant.dart';
import '../models/all_video_model.dart';
import '../models/details_model.dart';
import '../models/home_model.dart';
import '../models/latest_videos_model.dart';
import '../models/most_views_model.dart';
import '../models/search_model.dart';

class ApiService {
  //Dio Instance
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Constant.baseUrl,
    ),
  )..interceptors.add(PrettyDioLogger(responseBody: false));

  //Get Home from Server
  Future<HomeModel> getHomePage() async {
    final response = await _dio.get(Constant.home);
    return HomeModel.fromJson(response.data);
  }

  //Get Details from Server
  Future<DetailsModel> getVideoDetails({required int id}) async {
    final response = await _dio.get('${Constant.details}$id');
    return DetailsModel.fromJson(response.data);
  }

  Future<LatestVideosModel> getLatestVideos() async {
    final response = await _dio.get(Constant.latest);
    return LatestVideosModel.fromJson(response.data);
  }

  Future<MostViewsModel> getMostViewVideos() async {
    final response = await _dio.get(Constant.mostViews);
    return MostViewsModel.fromJson(response.data);
  }

  Future<SearchModel> getSearchVideo({required String query}) async {
    final response = await _dio.get('${Constant.search}$query');
    return SearchModel.fromJson(response.data);
  }

  Future<AllVideoModel> getAllVideos({required int currentPage}) async {
    final response = await _dio.get('${Constant.allVideos}$currentPage');
    return AllVideoModel.fromJson(response.data);
  }
}
