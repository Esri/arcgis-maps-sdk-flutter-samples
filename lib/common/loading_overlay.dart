//
// Copyright 2024 Esri
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//   https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//

import 'package:material_ui/material_ui.dart';

///
/// A widget that displays a circular progress indicator when [visible] is true.
/// - [visible] : A boolean value to determine the visibility of the loading
///                 indicator.
/// - [text] : An optional text message to display below the indicator.
class LoadingOverlay extends StatefulWidget {
  const LoadingOverlay({required this.visible, this.text, super.key});
  final bool visible;
  final String? text;

  @override
  State<LoadingOverlay> createState() => _LoadingOverlayState();
}

class _LoadingOverlayState extends State<LoadingOverlay> {
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      child: SizedBox.expand(
        child: ColoredBox(
          color: Theme.of(context).colorScheme.scrim.withValues(alpha: 0.32),
          child: Center(
            child: Material(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: .min,
                  children: [
                    const CircularProgressIndicator(),
                    if (widget.text != null) ...[
                      const SizedBox(height: 16),
                      Text(
                        widget.text!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
