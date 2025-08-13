import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hikari_anime/screens/all_videos_page.dart';
import 'package:hikari_anime/screens/search_page.dart';
import 'package:provider/provider.dart';

import '../models/home_model.dart';
import '../models/latest_videos_model.dart';
import '../notifiers/hikari_notifier.dart';
import 'details_page.dart';
import 'latest_videos_page.dart';
import 'most_view_videos_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  LatestVideosModel? _latestVideosModel;
  List<LatestVideo>? _latestList;
  List<FeaturedVideos>? _featuresList;
  List<MostViewed>? _mostViewed;
  List<AllVideoCat>? _allVideoCat;
  bool _isLoadingFeatures = false;
  bool _isLoadingLatest = false;
  bool _isLoadingMostViewed = false;
  bool _isLoadingAllCategories = false;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getAll();
    });
    super.initState();
  }

  void _getAll() async {
    setState(() {
      _isLoadingFeatures = true;
      _isLoadingLatest = true;
      _isLoadingMostViewed = true;
      _isLoadingAllCategories = true;
    });
    try {
      await Provider.of<HikariNotifier>(context, listen: false).getHome();
    } catch (e) {
      return Future.error(e);
    } finally {
      setState(() {
        _isLoadingFeatures = false;
        _isLoadingLatest = false;
        _isLoadingMostViewed = false;
        _isLoadingAllCategories = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Hikari Anime'),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) {
                  return const SearchPage();
                }));
              },
              icon: const Icon(Icons.search))
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _getAll();
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Consumer<HikariNotifier>(builder: (context, notifier, _) {
            _latestList = notifier.homeModel.hdvideo?.latestVideo;
            _featuresList = notifier.homeModel.hdvideo?.featuredVideos;
            _mostViewed = notifier.homeModel.hdvideo?.mostViewed;
            _allVideoCat = notifier.homeModel.hdvideo?.allVideoCat;
            _latestVideosModel = notifier.latestVideosModel;
            return ListView(
              physics: Platform.isIOS
                  ? const BouncingScrollPhysics()
                  : const ClampingScrollPhysics(),
              children: [
                const Row(
                  children: [
                    Text(
                      'Features',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    // Wrap with SizedBox
                    width: 30, // Set the width
                    child: Divider(
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(
                  height: 240,
                  child: _isLoadingFeatures
                      ? const Center(child: CircularProgressIndicator())
                      : GridView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _featuresList?.length,
                          itemBuilder: (context, index) {
                            if (_featuresList == null ||
                                index >= _featuresList!.length) {
                              return const SizedBox.shrink();
                            }
                            return SizedBox(
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (_) {
                                    return DetailsPage(
                                        id: int.parse(
                                            _featuresList![index].id ?? "0"));
                                  }));
                                },
                                child: Card(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Expanded(
                                        child: CachedNetworkImage(
                                          imageUrl: _featuresList![index]
                                                  .videoThumbnailB ??
                                              "",
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              const SizedBox(
                                            width: 200,
                                            child: Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              const Icon(Icons.error),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(2.0),
                                        child: Text(
                                          _featuresList![index].videoTitle ??
                                              "",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1, childAspectRatio: 1.7 / 1),
                        ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Latest',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) {
                            return const AllVideosPage();
                          }));
                        },
                        child: const Text(
                          'see more',
                          style: TextStyle(color: Colors.red, fontSize: 16),
                        )),
                  ],
                ),
                const Align(
                  alignment: Alignment.centerLeft, // ADD Align
                  child: SizedBox(
                    // Wrap with SizedBox
                    width: 30, // Set the width
                    child: Divider(
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(
                  height: 240,
                  child: _isLoadingLatest
                      ? const Center(child: CircularProgressIndicator())
                      : GridView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _latestList?.length,
                          itemBuilder: (context, index) {
                            if (_latestList == null ||
                                index >= _latestList!.length) {
                              return const SizedBox.shrink();
                            }
                            return InkWell(
                              onTap: () {
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (_) {
                                  return DetailsPage(
                                      id: int.parse(
                                          _latestList![index].id ?? "0"));
                                }));
                              },
                              child: Card(
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: CachedNetworkImage(
                                        imageUrl: _latestList![index]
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
                                    Text(
                                      _latestList![index].videoTitle ?? "",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  childAspectRatio: 1.7 / 1, crossAxisCount: 1),
                        ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Popular',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) {
                            return const MostViewVideosPage();
                          }));
                        },
                        child: const Text(
                          'see more',
                          style: TextStyle(color: Colors.red, fontSize: 16),
                        )),
                  ],
                ),
                const Align(
                  alignment: Alignment.centerLeft, // ADD Align
                  child: SizedBox(
                    // Wrap with SizedBox
                    width: 30, // Set the width
                    child: Divider(
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(
                  height: 240,
                  child: _isLoadingMostViewed
                      ? const Center(child: CircularProgressIndicator())
                      : GridView.builder(
                          // REMOVE Expanded
                          scrollDirection: Axis.horizontal,
                          itemCount: _mostViewed?.length,
                          itemBuilder: (context, index) {
                            if (_mostViewed == null ||
                                index >= _mostViewed!.length) {
                              return const SizedBox.shrink();
                            }
                            return InkWell(
                              onTap: () {
                                Navigator.push(context,
                                    MaterialPageRoute(builder: (_) {
                                  return DetailsPage(
                                      id: int.parse(
                                          _mostViewed![index].id ?? "0"));
                                }));
                              },
                              child: Card(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: CachedNetworkImage(
                                        imageUrl: _mostViewed![index]
                                                .videoThumbnailB ??
                                            "",
                                        fit: BoxFit.cover,
                                        height: 200,
                                        placeholder: (context, url) =>
                                            const SizedBox(
                                          width: 200,
                                          height: 200,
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
                                        _mostViewed![index].videoTitle ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1, childAspectRatio: 1.7 / 1),
                        ),
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Text(
                      'Categories',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    )
                  ],
                ),
                const Align(
                  alignment: Alignment.centerLeft, // ADD Align
                  child: SizedBox(
                    // Wrap with SizedBox
                    width: 30, // Set the width
                    child: Divider(
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(
                  height: 100,
                  width: 100,
                  child: _isLoadingAllCategories
                      ? const Center(child: CircularProgressIndicator())
                      : GridView.builder(
                          // REMOVE Expanded
                          scrollDirection: Axis.horizontal,
                          itemCount: _allVideoCat?.length,
                          itemBuilder: (context, index) {
                            if (_allVideoCat == null ||
                                index >= _allVideoCat!.length) {
                              return const SizedBox.shrink();
                            }
                            return InkWell(
                              onTap: () {},
                              child: Card(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Expanded(
                                      child: CachedNetworkImage(
                                        imageUrl: _allVideoCat![index]
                                                .categoryImageThumb ??
                                            "",
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            const SizedBox(
                                          width: 200,
                                          height: 200,
                                          child: Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      ),
                                    ),
                                    /*Text(
                                      _allVideoCat![index].categoryName ?? "",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    )*/
                                  ],
                                ),
                              ),
                            );
                          },
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1, childAspectRatio: 1 / 1),
                        ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
