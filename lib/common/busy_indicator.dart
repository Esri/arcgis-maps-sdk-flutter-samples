import 'package:material_ui/material_ui.dart';

// This is a widget that is meant to sit atop the widget stack to indicate
// that the system is doing something without blocking user interaction.
// The widget consists of a [CircularProgressIndicator] and a very short [Text]
// label.
class BusyIndicator extends StatelessWidget {
  const BusyIndicator({
    required this.labelText,
    required this.visible,
    super.key,
  });

  final String labelText;
  final bool visible;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Visibility(
      visible: visible,
      child: Center(
        child: SizedBox(
          width: 110,
          height: 90,
          child: Material(
            color: colorScheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(10),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                SizedBox(
                  width: 30,
                  height: 30,
                  child: CircularProgressIndicator(
                    backgroundColor: colorScheme.surfaceContainerHighest,
                  ),
                ),
                Text(labelText, style: TextStyle(color: colorScheme.onSurface)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
