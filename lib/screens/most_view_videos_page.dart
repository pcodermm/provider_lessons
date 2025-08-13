import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/most_views_model.dart';
import '../notifiers/hikari_notifier.dart';
import 'details_page.dart';

class MostViewVideosPage extends StatefulWidget {
  const MostViewVideosPage({
    super.key,
  });
  @override
  State<MostViewVideosPage> createState() => _MostViewVideosPageState();
}

class _MostViewVideosPageState extends State<MostViewVideosPage> {
  MostViewsModel? _mostViewVideosModel;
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
          .getMostViewVideos();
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
        title: const Text('Popular Videos'),
        centerTitle: true,
      ),
      body: Consumer<HikariNotifier>(
        builder: (BuildContext context, HikariNotifier notifier, Widget? _) {
          _mostViewVideosModel = notifier.mostViewsVideosModel;
          return _isLoading
              ? const Center(child: CircularProgressIndicator())
              : GridView.builder(
                  itemCount: _mostViewVideosModel?.hdvideo?.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, childAspectRatio: 0.7 / 1.2),
                  itemBuilder: (context, index) {
                    return SizedBox(
                        child: InkWell(
                            onTap: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) {
                                return DetailsPage(
                                    id: int.parse(_mostViewVideosModel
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
                                      imageUrl: _mostViewVideosModel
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
                                      _mostViewVideosModel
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
