import 'package:flutter/material.dart';

import '../models/all_video_model.dart';
import '../models/details_model.dart';
import '../models/home_model.dart';
import '../models/latest_videos_model.dart';
import '../models/most_views_model.dart';
import '../models/search_model.dart';
import '../services/rest.dart';

class HikariNotifier extends ChangeNotifier {
  //Services Instance
  final ApiService _apiService = ApiService();
  bool hasMore = true; // Flag to know if there is more data

  //Home Model
  HomeModel _homeModel = HomeModel();
  HomeModel get homeModel => _homeModel;

  //Details Model
  DetailsModel _detailsModel = DetailsModel();
  DetailsModel get detailsModel => _detailsModel;

  //Latest videos model
  LatestVideosModel _latestVideosModel = LatestVideosModel();
  LatestVideosModel get latestVideosModel => _latestVideosModel;

  //Most View videos model
  MostViewsModel _mostViewsVideosModel = MostViewsModel();
  MostViewsModel get mostViewsVideosModel => _mostViewsVideosModel;

  //SearchModel
  SearchModel _searchModel = SearchModel();
  SearchModel get searchModel => _searchModel;

  //All Videos
  AllVideoModel? _allVideoModel;
  AllVideoModel? get allVideoModel => _allVideoModel;

  Future<void> getHome() async {
    try {
      _homeModel = await _apiService.getHomePage();
      notifyListeners();
    } catch (e) {
      return Future.error(e);
    }
  }

  //Get Details
  Future<void> getDetails({required int id}) async {
    try {
      _detailsModel = await _apiService.getVideoDetails(id: id);
      notifyListeners();
    } catch (e) {
      return Future.error(e);
    }
  }

  //Get Latest Videos
  Future<void> getLatestVideos() async {
    try {
      _latestVideosModel = await _apiService.getLatestVideos();
      notifyListeners();
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<void> getMostViewVideos() async {
    try {
      _mostViewsVideosModel = await _apiService.getMostViewVideos();
      notifyListeners();
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<void> getSearchVideos({required String query}) async {
    try {
      _searchModel = await _apiService.getSearchVideo(query: query);
      notifyListeners();
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<void> getAllVideos({required int currentPage}) async {
    try {
      final newAllVideoModel =
          await _apiService.getAllVideos(currentPage: currentPage);

      if (_allVideoModel == null) {
        // First page: just assign the new data
        if (newAllVideoModel.hdvideo == null ||
            newAllVideoModel.hdvideo!.isEmpty) {
          hasMore = false;
        } else {
          hasMore = true;
        }
        _allVideoModel = newAllVideoModel;
      } else {
        // Subsequent pages: append new videos, but check for duplicates
        if (newAllVideoModel.hdvideo == null ||
            newAllVideoModel.hdvideo!.isEmpty) {
          hasMore = false;
        } else {
          hasMore = true;

          // final existingIds =
          //     _allVideoModel?.hdvideo?.map((video) => video.id).toSet();
          //
          // final uniqueNewVideos = newAllVideoModel.hdvideo?.where((video) {
          //   return !existingIds!.contains(video.id);
          // }).toList();

          _allVideoModel?.hdvideo?.addAll(newAllVideoModel.hdvideo ?? []);
          print(_allVideoModel?.hdvideo?.length);
          print('....');
          print(newAllVideoModel.hdvideo?.length);
          print('current page is $currentPage');
        }
      }
      notifyListeners(); // Notify the UI to update
    } catch (e) {
      // Handle error
      print("Error fetching videos: $e");
    }
  }
}
