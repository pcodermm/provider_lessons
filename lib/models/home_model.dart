class HomeModel {
  final HdVideoModel? hdvideo;

  HomeModel({this.hdvideo});

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      hdvideo: json['HD_VIDEO'] != null
          ? HdVideoModel.fromJson(json['HD_VIDEO'])
          : null,
    );
  }
}

class HdVideoModel {
  final List<FeaturedVideos>? featuredVideos;
  final List<MostViewed>? mostViewed;
  final List<LatestVideo>? latestVideo;
  final List<AllVideoCat>? allVideoCat;

  HdVideoModel({
    this.featuredVideos,
    this.mostViewed,
    this.latestVideo,
    this.allVideoCat,
  });

  factory HdVideoModel.fromJson(Map<String, dynamic> json) {
    return HdVideoModel(
      featuredVideos: (json['featured_videos'] as List?)
          ?.map((e) => FeaturedVideos.fromJson(e))
          .toList(),
      mostViewed: (json['most_viewed'] as List?)
          ?.map((e) => MostViewed.fromJson(e))
          .toList(),
      latestVideo: (json['latest_video'] as List?)
          ?.map((e) => LatestVideo.fromJson(e))
          .toList(),
      allVideoCat: (json['all_video_cat'] as List?)
          ?.map((e) => AllVideoCat.fromJson(e))
          .toList(),
    );
  }
}

class AllVideoCat {
  final String? cid;
  final String? categoryName;
  final String? categoryImage;
  final String? categoryImageThumb;

  AllVideoCat({
    this.cid,
    this.categoryName,
    this.categoryImage,
    this.categoryImageThumb,
  });

  factory AllVideoCat.fromJson(Map<String, dynamic> json) {
    return AllVideoCat(
      cid: json['cid'],
      categoryName: json['category_name'],
      categoryImage: json['category_image'],
      categoryImageThumb: json['category_image_thumb'],
    );
  }
}

class LatestVideo {
  final String? id;
  final String? catId;
  final String? videoType;
  final String? videoTitle;
  final String? videoUrl;
  final String? downloadUrl;
  final String? videoId;
  final String? videoThumbnailB;
  final String? videoThumbnailS;
  final String? videoDuration;
  final String? videoDescription;
  final String? totalViews;
  final String? cid;
  final String? categoryName;
  final String? categoryImage;
  final String? categoryImageThumb;

  LatestVideo({
    this.id,
    this.catId,
    this.videoType,
    this.videoTitle,
    this.videoUrl,
    this.downloadUrl,
    this.videoId,
    this.videoThumbnailB,
    this.videoThumbnailS,
    this.videoDuration,
    this.videoDescription,
    this.totalViews,
    this.cid,
    this.categoryName,
    this.categoryImage,
    this.categoryImageThumb,
  });

  factory LatestVideo.fromJson(Map<String, dynamic> json) {
    return LatestVideo(
      id: json['id'],
      catId: json['cat_id'],
      videoType: json['video_type'],
      videoTitle: json['video_title'],
      videoUrl: json['video_url'],
      downloadUrl: json['download_url'],
      videoId: json['video_id'],
      videoThumbnailB: json['video_thumbnail_b'],
      videoThumbnailS: json['video_thumbnail_s'],
      videoDuration: json['video_duration'],
      videoDescription: json['video_description'],
      totalViews: json['total_views'],
      cid: json['cid'],
      categoryName: json['category_name'],
      categoryImage: json['category_image'],
      categoryImageThumb: json['category_image_thumb'],
    );
  }
}

class MostViewed {
  final String? id;
  final String? catId;
  final String? videoType;
  final String? videoTitle;
  final String? videoUrl;
  final String? downloadUrl;
  final String? videoId;
  final String? videoThumbnailB;
  final String? videoThumbnailS;
  final String? videoDuration;
  final String? videoDescription;
  final String? totalViews;
  final String? cid;
  final String? categoryName;
  final String? categoryImage;
  final String? categoryImageThumb;

  MostViewed({
    this.id,
    this.catId,
    this.videoType,
    this.videoTitle,
    this.videoUrl,
    this.downloadUrl,
    this.videoId,
    this.videoThumbnailB,
    this.videoThumbnailS,
    this.videoDuration,
    this.videoDescription,
    this.totalViews,
    this.cid,
    this.categoryName,
    this.categoryImage,
    this.categoryImageThumb,
  });

  factory MostViewed.fromJson(Map<String, dynamic> json) {
    return MostViewed(
      id: json['id'],
      catId: json['cat_id'],
      videoType: json['video_type'],
      videoTitle: json['video_title'],
      videoUrl: json['video_url'],
      downloadUrl: json['download_url'],
      videoId: json['video_id'],
      videoThumbnailB: json['video_thumbnail_b'],
      videoThumbnailS: json['video_thumbnail_s'],
      videoDuration: json['video_duration'],
      videoDescription: json['video_description'],
      totalViews: json['total_views'],
      cid: json['cid'],
      categoryName: json['category_name'],
      categoryImage: json['category_image'],
      categoryImageThumb: json['category_image_thumb'],
    );
  }
}

class FeaturedVideos {
  final String? id;
  final String? catId;
  final String? videoType;
  final String? videoTitle;
  final String? videoUrl;
  final String? downloadUrl;
  final String? videoId;
  final String? videoThumbnailB;
  final String? videoThumbnailS;
  final String? videoDuration;
  final String? videoDescription;
  final String? totalViews;
  final String? cid;
  final String? categoryName;
  final String? categoryImage;
  final String? categoryImageThumb;

  FeaturedVideos({
    this.id,
    this.catId,
    this.videoType,
    this.videoTitle,
    this.videoUrl,
    this.downloadUrl,
    this.videoId,
    this.videoThumbnailB,
    this.videoThumbnailS,
    this.videoDuration,
    this.videoDescription,
    this.totalViews,
    this.cid,
    this.categoryName,
    this.categoryImage,
    this.categoryImageThumb,
  });

  factory FeaturedVideos.fromJson(Map<String, dynamic> json) {
    return FeaturedVideos(
      id: json['id'],
      catId: json['cat_id'],
      videoType: json['video_type'],
      videoTitle: json['video_title'],
      videoUrl: json['video_url'],
      downloadUrl: json['download_url'],
      videoId: json['video_id'],
      videoThumbnailB: json['video_thumbnail_b'],
      videoThumbnailS: json['video_thumbnail_s'],
      videoDuration: json['video_duration'],
      videoDescription: json['video_description'],
      totalViews: json['total_views'],
      cid: json['cid'],
      categoryName: json['category_name'],
      categoryImage: json['category_image'],
      categoryImageThumb: json['category_image_thumb'],
    );
  }
}
