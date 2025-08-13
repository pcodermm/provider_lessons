import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/all_video_model.dart';
import '../notifiers/hikari_notifier.dart';
import 'details_page.dart';

class AllVideosPage extends StatefulWidget {
  const AllVideosPage({super.key});

  @override
  State<AllVideosPage> createState() => _AllVideosPageState();
}

class _AllVideosPageState extends State<AllVideosPage> {
  AllVideoModel? _allVideoModel;
  int currentPage = 1;
  bool _isLoading = false;
  bool _isAtEnd = false; // Flag to know if the SnackBar has been shown
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    /*WidgetsBinding.instance.addPostFrameCallback((_) {
      _getAllVideos(page: currentPage);
    });*/
    _getAllVideos(page: currentPage);
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    // Check if the user has scrolled close to the end
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      _loadMoreItems();
    }
  }

  Future<void> _loadMoreItems() async {
    if (_isLoading) {
      return;
    }
    setState(() {
      _isLoading = true;
    });
    currentPage = currentPage + 1;
    await _getAllVideos(page: currentPage);
    setState(() {
      _isLoading = false;
      _isAtEnd = false; // Reset when loading new data
    });
  }

  Future<void> _getAllVideos({required int page}) async {
    setState(() {
      _isLoading = true;
    });
    try {
      await Provider.of<HikariNotifier>(context, listen: false)
          .getAllVideos(currentPage: currentPage);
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
        title: const Text('All Videos'),
      ),
      body: Consumer<HikariNotifier>(
        builder: (context, notifier, _) {
          _allVideoModel = notifier.allVideoModel;
          if (!notifier.hasMore && currentPage > 1 && !_isAtEnd) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('No more videos!'),
                  duration: const Duration(seconds: 3), // Display for 3 seconds
                  action: SnackBarAction(
                    label: 'Close',
                    onPressed: () {
                      // Some code to undo the change.
                    },
                  ),
                ),
              );
              _isAtEnd = true;
            });
          }
          return GridView.builder(
              controller: _scrollController,
              itemCount: (_allVideoModel?.hdvideo?.length ?? 0) + 1,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, childAspectRatio: 0.7 / 1.2),
              itemBuilder: (context, index) {
                if (index < (_allVideoModel?.hdvideo?.length ?? 0)) {
                  return SizedBox(
                      child: InkWell(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (_) {
                              return DetailsPage(
                                  id: int.parse(
                                      _allVideoModel?.hdvideo?[index].id ??
                                          "0"));
                            }));
                          },
                          child: Card(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  child: CachedNetworkImage(
                                    imageUrl: _allVideoModel
                                            ?.hdvideo?[index].videoThumbnailB ??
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
                                    _allVideoModel
                                            ?.hdvideo?[index].videoTitle ??
                                        "",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                )
                              ],
                            ),
                          )));
                } else {
                  return _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : const SizedBox.shrink();
                }
              });
        },
      ),
    );
  }
}
