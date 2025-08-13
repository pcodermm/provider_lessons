class AllVideoModel {
  AllVideoModel({
    List<HdVideo>? hdvideo,
  }) {
    _hdvideo = hdvideo;
  }

  AllVideoModel.fromJson(dynamic json) {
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
    String? num,
    String? id,
    String? catId,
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
    String? cid,
    String? categoryName,
    String? categoryImage,
    String? categoryImageThumb,
  }) {
    _num = num;
    _id = id;
    _catId = catId;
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
    _cid = cid;
    _categoryName = categoryName;
    _categoryImage = categoryImage;
    _categoryImageThumb = categoryImageThumb;
  }

  HdVideo.fromJson(dynamic json) {
    _num = json['num'];
    _id = json['id'];
    _catId = json['cat_id'];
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
    _cid = json['cid'];
    _categoryName = json['category_name'];
    _categoryImage = json['category_image'];
    _categoryImageThumb = json['category_image_thumb'];
  }
  String? _num;
  String? _id;
  String? _catId;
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
  String? _cid;
  String? _categoryName;
  String? _categoryImage;
  String? _categoryImageThumb;

  String? get num => _num;
  String? get id => _id;
  String? get catId => _catId;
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
  String? get cid => _cid;
  String? get categoryName => _categoryName;
  String? get categoryImage => _categoryImage;
  String? get categoryImageThumb => _categoryImageThumb;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['num'] = _num;
    map['id'] = _id;
    map['cat_id'] = _catId;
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
    map['cid'] = _cid;
    map['category_name'] = _categoryName;
    map['category_image'] = _categoryImage;
    map['category_image_thumb'] = _categoryImageThumb;
    return map;
  }
}
