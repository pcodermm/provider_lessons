import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hikari_anime/models/search_model.dart';
import 'package:provider/provider.dart';

import '../notifiers/hikari_notifier.dart';
import 'details_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  late SearchModel? _searchModel;
  bool _isLoading = false;
  Future<void> _getSearch({required String query}) async {
    setState(() {
      _isLoading = true;
    });
    try {
      await Provider.of<HikariNotifier>(context, listen: false)
          .getSearchVideos(query: query);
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
        centerTitle: true,
        title: const Text('Search'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                          onPressed: () {
                            _getSearch(query: _searchController.text.trim());
                          },
                          icon: const Icon(Icons.search)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      hintText: 'Search here...',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 12,
            ),
            Consumer<HikariNotifier>(
              builder:
                  (BuildContext context, HikariNotifier notifier, Widget? _) {
                _searchModel = notifier.searchModel;
                return _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Expanded(
                        child: _searchModel?.hdvideo == null ||
                                _searchModel!.hdvideo!.isEmpty
                            ? const Center(child: Text('No data found!'))
                            : Column(
                                children: [
                                  Text(
                                      'Results of ${_searchModel?.hdvideo?.length} are found!'),
                                  Expanded(
                                    child: GridView.builder(
                                        itemCount:
                                            _searchModel?.hdvideo?.length ?? 0,
                                        gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 3,
                                                childAspectRatio: 0.7 / 1.2),
                                        itemBuilder: (context, index) {
                                          return SizedBox(
                                              child: InkWell(
                                                  onTap: () {
                                                    Navigator.push(context,
                                                        MaterialPageRoute(
                                                            builder: (_) {
                                                      return DetailsPage(
                                                          id: int.parse(
                                                              _searchModel
                                                                      ?.hdvideo?[
                                                                          index]
                                                                      .id ??
                                                                  "0"));
                                                    }));
                                                  },
                                                  child: Card(
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Expanded(
                                                          child:
                                                              CachedNetworkImage(
                                                            imageUrl: _searchModel
                                                                    ?.hdvideo?[
                                                                        index]
                                                                    .videoThumbnailB ??
                                                                "",
                                                            fit: BoxFit.cover,
                                                            placeholder: (context,
                                                                    url) =>
                                                                const SizedBox(
                                                              width: 200,
                                                              child: Center(
                                                                child:
                                                                    CircularProgressIndicator(),
                                                              ),
                                                            ),
                                                            errorWidget: (context,
                                                                    url,
                                                                    error) =>
                                                                const Icon(Icons
                                                                    .error),
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(2.0),
                                                          child: Text(
                                                            _searchModel
                                                                    ?.hdvideo?[
                                                                        index]
                                                                    .videoTitle ??
                                                                "",
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  )));
                                        }),
                                  ),
                                ],
                              ),
                      );
              },
            )
          ],
        ),
      ),
    );
  }
}
