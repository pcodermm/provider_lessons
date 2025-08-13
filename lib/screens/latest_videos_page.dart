import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/latest_videos_model.dart';
import '../notifiers/hikari_notifier.dart';
import 'details_page.dart';

class LatestVideosPage extends StatefulWidget {
  const LatestVideosPage({
    super.key,
  });
  @override
  State<LatestVideosPage> createState() => _LatestVideosPageState();
}

class _LatestVideosPageState extends State<LatestVideosPage> {
  LatestVideosModel? _latestVideosModel;
  bool _isLoading = false;
  @override
  void initState() {
    _getLatest();
    super.initState();
  }

  Future<void> _getLatest() async {
    setState(() {
      _isLoading = true;
    });
    try {
      await Provider.of<HikariNotifier>(context, listen: false)
          .getLatestVideos();
    } catch (e) {
      return Future.error(e);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latest Videos'),
        centerTitle: true,
      ),
      body: Consumer<HikariNotifier>(
        builder: (BuildContext context, HikariNotifier notifier, Widget? _) {
          _latestVideosModel = notifier.latestVideosModel;
          return _isLoading
              ? const Center(child: CircularProgressIndicator())
              : GridView.builder(
                  itemCount: _latestVideosModel?.hdvideo?.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, childAspectRatio: 0.7 / 1.2),
                  itemBuilder: (context, index) {
                    return SizedBox(
                        child: InkWell(
                            onTap: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) {
                                return DetailsPage(
                                    id: int.parse(_latestVideosModel
                                            ?.hdvideo?[index].id ??
                                        "0"));
                              }));
                            },
                            child: Card(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: CachedNetworkImage(
                                      imageUrl: _latestVideosModel
                                              ?.hdvideo?[index]
                                              .videoThumbnailB ??
                                          "",
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) =>
                                          const SizedBox(
                                        width: 200,
                                        child: Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          const Icon(Icons.error),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Text(
                                      _latestVideosModel
                                              ?.hdvideo?[index].videoTitle ??
                                          "",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  )
                                ],
                              ),
                            )));
                  });
        },
      ),
    );
  }
}
