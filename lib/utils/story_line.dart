import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

class Storyline extends StatelessWidget {
  Storyline(this.storyline);
  final String storyline;

  @override
  Widget build(BuildContext context) {
    /*var theme = Theme.of(context);*/
    var textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Html(data: '<h2>Description</h2> \n $storyline'),
        // No expand-collapse in this tutorial, we just slap the "more"
        // button below the text like in the mockup.
        /*Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'more',
              style: textTheme.bodyMedium!
                  .copyWith(fontSize: 16.0, color: Colors.red),
            ),
            const Icon(
              Icons.keyboard_arrow_down,
              size: 18.0,
              color: Colors.red,
            ),
          ],
        ),*/
      ],
    );
  }
}
