import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../notifiers/hikari_notifier.dart';
import '../utils/movie_header.dart';
import '../utils/story_line.dart';

class DetailsPage extends StatefulWidget {
  DetailsPage({super.key, required this.id});
  int id;

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  bool _isLoading = false;
  bool _isError = false;

  @override
  void initState() {
    _getDetails();
    super.initState();
  }

  Future<void> _getDetails() async {
    setState(() {
      _isLoading = true;
    });
    try {
      await Provider.of<HikariNotifier>(context, listen: false)
          .getDetails(id: widget.id);
    } catch (e) {
      setState(() {
        _isError = true;
      });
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
        title: const Text('Details'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Consumer<HikariNotifier>(
              builder: (BuildContext context, notifier, Widget? _) {
                return Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: ListView(
                    children: [
                      MovieHeader(
                        notifier: notifier,
                      ),
                      const SizedBox(height: 20.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (notifier
                              .detailsModel.hdvideo![0].downloadUrl!.isNotEmpty)
                            FilledButton.icon(
                              style: ButtonStyle(
                                iconColor:
                                    WidgetStateProperty.all(Colors.white),
                                backgroundColor:
                                    WidgetStateProperty.all(Colors.green),
                              ),
                              onPressed: () {},
                              icon: const Icon(Icons.download),
                              label: const Text(
                                'Download',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          const SizedBox(width: 10.0),
                          Align(
                            child: TextButton.icon(
                              style: ButtonStyle(
                                side: WidgetStateProperty.all(
                                  const BorderSide(
                                    color: Colors.blue,
                                    width: 2.0,
                                  ),
                                ),
                                iconColor: WidgetStateProperty.all(Colors.blue),
                              ),
                              onPressed: () {},
                              icon: const Icon(Icons.play_circle),
                              label: const Text(
                                'Watch Now',
                                style: TextStyle(color: Colors.blue),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (notifier.detailsModel.hdvideo![0].videoDescription!
                          .isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Storyline(notifier
                                  .detailsModel.hdvideo![0].videoDescription ??
                              ''),
                        ),
                      /*if (notifier
                          .detailsModel.hdvideo![0].videoDescription!.isEmpty)
                        const SizedBox(
                          height: 10,
                        ),
                      const Align(
                        child: Text(
                          'This video have no Description.',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),*/
                    ],
                  ),
                );
              },
            ),
    );
  }
}
