import 'package:flutter/material.dart';
import 'package:hikari_anime/notifiers/hikari_notifier.dart';
import 'package:hikari_anime/utils/poster.dart';

import '../models/details_model.dart';
import 'arc_banner_image.dart';

class MovieHeader extends StatefulWidget {
  MovieHeader({super.key, required this.notifier});
  HikariNotifier notifier;
  @override
  State<MovieHeader> createState() => _MovieHeaderState();
}

class _MovieHeaderState extends State<MovieHeader> {
  DetailsModel? detailsModel;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 140.0),
          child: ArcBannerImage(
              widget.notifier.detailsModel.hdvideo![0].videoThumbnailB ?? ''),
        ),
        Positioned(
          bottom: 0.0,
          left: 16.0,
          right: 16.0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Poster(
                    widget.notifier.detailsModel.hdvideo![0].videoThumbnailB ??
                        '',
                    height: 180.0,
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Card(
                      elevation: 8.0,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                              widget.notifier.detailsModel.hdvideo![0]
                                      .videoTitle ??
                                  '',
                              style: const TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  widget.notifier.detailsModel.hdvideo![0]
                                          .videoDuration ??
                                      '',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                                Text(
                                  '${widget.notifier.detailsModel.hdvideo![0].totalViews} views' ??
                                      '',
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  widget.notifier.detailsModel.hdvideo![0]
                                          .categoryName ??
                                      '',
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
