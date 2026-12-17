//
// Copyright 2025 Esri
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

import 'dart:async';
import 'dart:math';

import 'package:arcgis_maps_sdk_flutter_samples/models/category.dart';
import 'package:arcgis_maps_sdk_flutter_samples/models/sample.dart';
import 'package:arcgis_maps_sdk_flutter_samples/widgets/sample_list_view.dart';
import 'package:material_ui/material_ui.dart';

const applicationTitle = 'ArcGIS Maps SDK for Flutter Samples';

/// A page that displays the samples in a category.
class SampleViewerPage extends StatefulWidget {
  const SampleViewerPage({
    required this.allSamples,
    required this.category,
    this.isSearchable = true,
    super.key,
  });

  final List<Sample> allSamples;
  final SampleCategory category;
  final bool isSearchable;

  @override
  State<SampleViewerPage> createState() => _SampleViewerPageState();
}

class _SampleViewerPageState extends State<SampleViewerPage> {
  final _searchFocusNode = FocusNode();
  final _textEditingController = TextEditingController();
  var _filteredSamples = <Sample>[];
  var _searchHasFocus = false;

  final _searchPrefixes = [
    'Try',
    'Look for',
    'Search',
    'Explore',
    'Type to explore',
    'Check out',
    'Discover',
    'Start typing',
  ];

  final _questionPrefixes = [
    'Need help with',
    'Find out about',
    'Interested in',
    'Dig into',
    'Want to learn',
    'How about',
    "Let's explore",
  ];

  final int _maxHintLength = 50;

  late final List<String> _hintMessages;
  late final List<String> _searchSuggestions;
  int _currentHintIndex = 0;
  Timer? _hintTimer;

  // Subscription to listen for changes in favorites if the current category is favorites.
  StreamSubscription<({String sampleKey, bool value})>?
  _favoriteChangeSubscription;

  @override
  void initState() {
    super.initState();

    _filteredSamples = getSamplesByCategory(widget.category);
    _hintMessages = generateSearchHints(_filteredSamples);
    _searchSuggestions = generateSearchSuggestions(_filteredSamples);

    if (widget.category == .favorites) {
      // Refresh the list of samples when a favorite is added or removed.
      _favoriteChangeSubscription = FavoriteRepository.instance.favoriteChanged
          .listen((_) => onSearchChanged(_textEditingController.text));
    }

    _searchFocusNode.addListener(() {
      if (_searchFocusNode.hasFocus != _searchHasFocus) {
        setState(() => _searchHasFocus = _searchFocusNode.hasFocus);
      }
    });

    if (widget.isSearchable && _hintMessages.length > 1) {
      _hintTimer = Timer.periodic(const Duration(seconds: 3), (_) {
        if (_filteredSamples.isEmpty) {
          setState(() {
            _currentHintIndex = (_currentHintIndex + 1) % _hintMessages.length;
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _hintTimer?.cancel();
    _textEditingController.dispose();
    _searchFocusNode.dispose();
    _favoriteChangeSubscription?.cancel().ignore();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: widget.category == .all
            ? const Text(applicationTitle)
            : Text(widget.category.title),
      ),
      body: Column(
        children: [
          if (widget.isSearchable)
            SafeArea(
              bottom: false,
              top: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextField(
                  focusNode: _searchFocusNode,
                  controller: _textEditingController,
                  onChanged: onSearchChanged,
                  autocorrect: false,
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    suffixIcon: IconButton(
                      icon: Icon(_searchHasFocus ? Icons.cancel : Icons.search),
                      onPressed: onSearchSuffixPressed,
                    ),
                  ),
                ),
              ),
            ),
          if (widget.isSearchable &&
              widget.category != .favorites &&
              _searchHasFocus &&
              _textEditingController.text.isEmpty &&
              _searchSuggestions.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Row(
                children: [
                  const Text('Try'),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 0,
                      children: [
                        for (final suggestion in _searchSuggestions)
                          ActionChip(
                            label: Text(suggestion),
                            onPressed: () =>
                                onSearchSuggestionPressed(suggestion),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: Listener(
              onPointerDown: (_) =>
                  FocusManager.instance.primaryFocus?.unfocus(),
              child: _filteredSamples.isEmpty
                  ? _buildEmptyState()
                  : SampleListView(samples: _filteredSamples),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final isEmptyFavorites =
        widget.category == .favorites && _textEditingController.text.isEmpty;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(
              isEmptyFavorites
                  ? 'Your favorite samples will appear here.'
                  : 'No samples found.',
              textAlign: .center,
            ),
            if (widget.isSearchable && widget.category != .favorites) ...[
              const SizedBox(height: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: Text(
                  _hintMessages[_currentHintIndex],
                  key: ValueKey(_currentHintIndex),
                  textAlign: .center,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void onSearchSuffixPressed() {
    if (_searchHasFocus) {
      _textEditingController.clear();
      FocusManager.instance.primaryFocus?.unfocus();
      onSearchChanged('');
    } else {
      _searchFocusNode.requestFocus();
    }
  }

  void onSearchSuggestionPressed(String suggestion) {
    _textEditingController.text = suggestion;
    _searchFocusNode.unfocus();
    onSearchChanged(suggestion);
  }

  void onSearchChanged(String searchText) {
    var results = getSamplesByCategory(widget.category);
    if (searchText.isNotEmpty) {
      final lowerSearchText = searchText.toLowerCase();
      results = results.where((sample) {
        return sample.title.toLowerCase().contains(lowerSearchText) ||
            (widget.category == .all &&
                sample.category.toLowerCase().contains(lowerSearchText)) ||
            sample.keywords.any(
              (keyword) => keyword.toLowerCase().contains(lowerSearchText),
            );
      }).toList();
    }
    setState(() => _filteredSamples = results);
  }

  List<Sample> getSamplesByCategory(SampleCategory category) {
    switch (category) {
      case .all:
        return widget.allSamples;
      case .favorites:
        return widget.allSamples.where((sample) => sample.isFavorite).toList();
      default:
        return widget.allSamples
            .where(
              (sample) =>
                  sample.category.toLowerCase() == category.title.toLowerCase(),
            )
            .toList();
    }
  }

  List<String> generateSearchHints(List<Sample> samples) {
    if (widget.category == .favorites) {
      return ['Try a different search.'];
    }
    if (samples.isEmpty) {
      return ['Try another category.'];
    }

    final uniqueHints = <String>{};
    final random = Random();

    for (final sample in samples) {
      final title = sample.title;

      if (title.length <= _maxHintLength) {
        final useQuestion = random.nextBool();
        final prefix = useQuestion
            ? _questionPrefixes[random.nextInt(_questionPrefixes.length)]
            : _searchPrefixes[random.nextInt(_searchPrefixes.length)];
        final hint = useQuestion ? '$prefix "$title"?' : '$prefix "$title".';
        uniqueHints.add(hint);
      }

      if (uniqueHints.length >= 20) break;
    }

    final hintsList = uniqueHints.toList()..shuffle();

    return ['Try a different search.', ...hintsList.take(6)];
  }

  List<String> generateSearchSuggestions(List<Sample> samples) {
    final suggestions = <String>{};
    for (final sample in samples) {
      for (final keyword in sample.keywords) {
        final suggestion = keyword.trim();
        if (suggestion.isNotEmpty && suggestion.length <= 24) {
          suggestions.add(suggestion);
        }
      }
    }

    if (suggestions.length < 3) {
      for (final sample in samples) {
        final title = sample.title.trim();
        if (title.isNotEmpty && title.length <= 24) {
          suggestions.add(title);
        }
      }
    }

    final suggestionList = suggestions.toList()..shuffle(Random());
    return suggestionList.take(3).toList();
  }
}
