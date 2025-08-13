class DetailsModel {
  DetailsModel({
    List<HdVideo>? hdvideo,
  }) {
    _hdvideo = hdvideo;
  }

  DetailsModel.fromJson(dynamic json) {
    if (json['HD_VIDEO'] != null) {
      _hdvideo = [];
      json['HD_VIDEO'].forEach((v) {
        _hdvideo?.add(HdVideo.fromJson(v));
      });
    }
  }
  List<HdVideo>? _hdvideo;

  List<HdVideo>? get hdvideo => _hdvideo;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_hdvideo != null) {
      map['HD_VIDEO'] = _hdvideo?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class HdVideo {
  HdVideo({
    String? catId,
    String? categoryName,
    String? id,
    String? videoType,
    String? videoTitle,
    String? videoUrl,
    String? downloadUrl,
    String? videoId,
    String? videoThumbnailB,
    String? videoThumbnailS,
    String? videoDuration,
    String? videoDescription,
    String? totalViews,
    List<Related>? related,
  }) {
    _catId = catId;
    _categoryName = categoryName;
    _id = id;
    _videoType = videoType;
    _videoTitle = videoTitle;
    _videoUrl = videoUrl;
    _downloadUrl = downloadUrl;
    _videoId = videoId;
    _videoThumbnailB = videoThumbnailB;
    _videoThumbnailS = videoThumbnailS;
    _videoDuration = videoDuration;
    _videoDescription = videoDescription;
    _totalViews = totalViews;
    _related = related;
  }

  HdVideo.fromJson(dynamic json) {
    _catId = json['cat_id'];
    _categoryName = json['category_name'];
    _id = json['id'];
    _videoType = json['video_type'];
    _videoTitle = json['video_title'];
    _videoUrl = json['video_url'];
    _downloadUrl = json['download_url'];
    _videoId = json['video_id'];
    _videoThumbnailB = json['video_thumbnail_b'];
    _videoThumbnailS = json['video_thumbnail_s'];
    _videoDuration = json['video_duration'];
    _videoDescription = json['video_description'];
    _totalViews = json['total_views'];
    if (json['related'] != null) {
      _related = [];
      json['related'].forEach((v) {
        _related?.add(Related.fromJson(v));
      });
    }
  }
  String? _catId;
  String? _categoryName;
  String? _id;
  String? _videoType;
  String? _videoTitle;
  String? _videoUrl;
  String? _downloadUrl;
  String? _videoId;
  String? _videoThumbnailB;
  String? _videoThumbnailS;
  String? _videoDuration;
  String? _videoDescription;
  String? _totalViews;
  List<Related>? _related;

  String? get catId => _catId;
  String? get categoryName => _categoryName;
  String? get id => _id;
  String? get videoType => _videoType;
  String? get videoTitle => _videoTitle;
  String? get videoUrl => _videoUrl;
  String? get downloadUrl => _downloadUrl;
  String? get videoId => _videoId;
  String? get videoThumbnailB => _videoThumbnailB;
  String? get videoThumbnailS => _videoThumbnailS;
  String? get videoDuration => _videoDuration;
  String? get videoDescription => _videoDescription;
  String? get totalViews => _totalViews;
  List<Related>? get related => _related;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['cat_id'] = _catId;
    map['category_name'] = _categoryName;
    map['id'] = _id;
    map['video_type'] = _videoType;
    map['video_title'] = _videoTitle;
    map['video_url'] = _videoUrl;
    map['download_url'] = _downloadUrl;
    map['video_id'] = _videoId;
    map['video_thumbnail_b'] = _videoThumbnailB;
    map['video_thumbnail_s'] = _videoThumbnailS;
    map['video_duration'] = _videoDuration;
    map['video_description'] = _videoDescription;
    map['total_views'] = _totalViews;
    if (_related != null) {
      map['related'] = _related?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Related {
  Related({
    String? relVid,
    String? videoType,
    String? videoTitle,
    String? videoUrl,
    String? downloadUrl,
    String? videoId,
    String? videoDuration,
    String? totalViews,
    String? videoThumbnailB,
    String? videoThumbnailS,
    String? categoryName,
  }) {
    _relVid = relVid;
    _videoType = videoType;
    _videoTitle = videoTitle;
    _videoUrl = videoUrl;
    _downloadUrl = downloadUrl;
    _videoId = videoId;
    _videoDuration = videoDuration;
    _totalViews = totalViews;
    _videoThumbnailB = videoThumbnailB;
    _videoThumbnailS = videoThumbnailS;
    _categoryName = categoryName;
  }

  Related.fromJson(dynamic json) {
    _relVid = json['rel_vid'];
    _videoType = json['video_type'];
    _videoTitle = json['video_title'];
    _videoUrl = json['video_url'];
    _downloadUrl = json['download_url'];
    _videoId = json['video_id'];
    _videoDuration = json['video_duration'];
    _totalViews = json['total_views'];
    _videoThumbnailB = json['video_thumbnail_b'];
    _videoThumbnailS = json['video_thumbnail_s'];
    _categoryName = json['category_name'];
  }
  String? _relVid;
  String? _videoType;
  String? _videoTitle;
  String? _videoUrl;
  String? _downloadUrl;
  String? _videoId;
  String? _videoDuration;
  String? _totalViews;
  String? _videoThumbnailB;
  String? _videoThumbnailS;
  String? _categoryName;

  String? get relVid => _relVid;
  String? get videoType => _videoType;
  String? get videoTitle => _videoTitle;
  String? get videoUrl => _videoUrl;
  String? get downloadUrl => _downloadUrl;
  String? get videoId => _videoId;
  String? get videoDuration => _videoDuration;
  String? get totalViews => _totalViews;
  String? get videoThumbnailB => _videoThumbnailB;
  String? get videoThumbnailS => _videoThumbnailS;
  String? get categoryName => _categoryName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['rel_vid'] = _relVid;
    map['video_type'] = _videoType;
    map['video_title'] = _videoTitle;
    map['video_url'] = _videoUrl;
    map['download_url'] = _downloadUrl;
    map['video_id'] = _videoId;
    map['video_duration'] = _videoDuration;
    map['total_views'] = _totalViews;
    map['video_thumbnail_b'] = _videoThumbnailB;
    map['video_thumbnail_s'] = _videoThumbnailS;
    map['category_name'] = _categoryName;
    return map;
  }
}
