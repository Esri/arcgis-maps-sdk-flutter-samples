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

import 'dart:math';

import 'package:material_ui/material_ui.dart';

///
/// The widget has a column layout with a title and a close icon button on the top.
/// The title and close button remain fixed while the widgets returned by
/// [settingsWidgets] scroll in the remaining space.
///  - [onCloseIconPressed] is called when the close icon is pressed.
///  - [settingsWidgets] is a list of widgets to display in the container.
///  - optional [padding] can be provided to customize the padding of the container.
///  - optional [title] can be provided to customize the title of the container.
///    If not provided, the default title is "Settings".
class BottomSheetSettings extends StatelessWidget {
  const BottomSheetSettings({
    required this.onCloseIconPressed,
    required this.settingsWidgets,
    this.padding,
    this.title,
    super.key,
  });
  final VoidCallback onCloseIconPressed;
  final List<Widget> Function(BuildContext) settingsWidgets;
  final EdgeInsets? padding;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? bottomSheetPadding(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 0,
                    vertical: 10,
                  ),
                  child: Text(
                    title ?? 'Settings',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: onCloseIconPressed,
              ),
            ],
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: settingsWidgets(context),
            ),
          ),
        ],
      ),
    );
  }
}

EdgeInsets bottomSheetPadding(BuildContext context) {
  return EdgeInsets.fromLTRB(
    20,
    5,
    20,
    max(
      20,
      5 +
          View.of(context).viewPadding.bottom /
              View.of(context).devicePixelRatio,
    ),
  );
}
