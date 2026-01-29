import 'package:flutter/material.dart';

class MasonryLayout extends StatelessWidget {
  final List<Widget> children;
  final int columns;
  final double spacing;

  const MasonryLayout({
    super.key,
    required this.children,
    this.columns = 1,
    this.spacing = 24,
  });

  @override
  Widget build(BuildContext context) {
    if (columns <= 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children
            .map(
              (c) => Padding(
                padding: EdgeInsets.only(bottom: spacing),
                child: c,
              ),
            )
            .toList(),
      );
    }

    final List<List<Widget>> columnChildren = List.generate(columns, (_) => []);

    for (int i = 0; i < children.length; i++) {
      columnChildren[i % columns].add(children[i]);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(columns, (colIndex) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: colIndex < columns - 1 ? spacing : 0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: columnChildren[colIndex]
                  .map(
                    (c) => Padding(
                      padding: EdgeInsets.only(bottom: spacing),
                      child: c,
                    ),
                  )
                  .toList(),
            ),
          ),
        );
      }),
    );
  }
}
