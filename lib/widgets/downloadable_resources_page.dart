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

import 'package:arcgis_maps/arcgis_maps.dart';
import 'package:arcgis_maps_sdk_flutter_samples/models/offline_data.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

typedef OnComplete = void Function(List<String>);

/// A page that handles downloading resources required by a sample before opening it.
///
/// This page follows the workflow:
/// - Display sample name and downloadable resources requirement
/// - Allow user to start/cancel download
/// - Show progress during download
/// - Navigate to sample once download is complete
class DownloadableResourcesPage extends StatefulWidget {
  const DownloadableResourcesPage({
    required this.sampleTitle,
    required this.offlineData,
    required this.onComplete,
    super.key,
  });

  final String sampleTitle;
  final OfflineData offlineData;
  final OnComplete onComplete;

  @override
  State<DownloadableResourcesPage> createState() =>
      _DownloadableResourcesPageState();
}

class _DownloadableResourcesPageState extends State<DownloadableResourcesPage> {
  var _isDownloading = false;
  var _isComplete = false;
  var _progress = 0;
  var _shouldShowUI = true;

  // To manage cancellation of download
  final _requestCancelToken = RequestCancelToken();

  @override
  void initState() {
    super.initState();

    if (widget.offlineData.allResourcesDownloaded) {
      _isComplete = true;
      _progress = 100;
      _shouldShowUI = false;

      // if the data has already been downloaded, immediately open the sample.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openSample().ignore();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Skip building the UI if resources already exist and we're about to navigate
    if (!_shouldShowUI) {
      return const Center(child: CircularProgressIndicator());
    }

    return PopScope(
      canPop: !_isDownloading,
      onPopInvokedWithResult: (didPop, result) async {
        // didPop will be true if we are not downloading.
        if (didPop) return;

        // Show a dialog that will either cancel the download and pop, or just stay on the page.
        await confirmCancelDownload();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.sampleTitle,
            softWrap: true,
            maxLines: 2,
            overflow: .ellipsis,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: AppBarTheme.of(context).foregroundColor),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(40),
          child: Center(
            child: Column(
              mainAxisSize: .min,
              children: [
                Text(
                  'This sample requires downloadable resources',
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: .center,
                ),
                const SizedBox(height: 20),
                // Download progress indicator
                Visibility(
                  visible: _isDownloading,
                  child: Column(
                    children: [
                      SizedBox(
                        width: 60,
                        height: 60,
                        child: CircularProgressIndicator(
                          value: _progress / 100.0,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        '$_progress% download complete',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: .center,
                      ),
                    ],
                  ),
                ),
                Visibility(
                  visible: _isComplete,
                  child: Text(
                    'The resources have been downloaded.',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: .center,
                  ),
                ),
                // Button [Download|Cancel|Open]
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _isDownloading
                      ? _cancelDownload
                      : _isComplete
                      ? _openSample
                      : _startDownload,
                  child: Text(_isDownloading ? 'Cancel' : 'Download'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> confirmCancelDownload() async {
    final shouldCancel =
        await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Cancel Download'),
            content: const Text(
              'Leaving this page will stop the ongoing download. Do you want to leave this page?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('No'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Yes'),
              ),
            ],
          ),
        ) ??
        false;

    if (!shouldCancel) return;

    if (_isDownloading) {
      _cancelDownload();
    }

    if (mounted) {
      context.pop();
    }
  }

  // Start the download of resources.
  Future<void> _startDownload() async {
    setState(() {
      _isDownloading = true;
      _progress = 0;
    });

    try {
      await widget.offlineData.downloadResources(
        requestCancelToken: _requestCancelToken,
        onProgress: (progress) {
          if (mounted) {
            setState(() => _progress = progress);
          }
        },
      );

      if (!mounted) return;

      setState(() {
        _isComplete = true;
        _isDownloading = false;
      });

      // directly open the sample after downloading
      _openSample().ignore();
    } on Exception catch (e) {
      // show a snackbar with error message
      if (mounted) {
        var message = 'Error downloading resources. Please try again.';
        if (e is ArcGISException &&
            e.errorType == .commonUserDefinedFailure &&
            (e.wrappedException is ArcGISException?) &&
            (e.wrappedException as ArcGISException?)?.errorType ==
                .commonUserCanceled) {
          message = 'Cancelled';
        }

        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
      }

      widget.offlineData.cleanupFiles();

      if (mounted) {
        setState(() {
          _isDownloading = false;
          _isComplete = false;
          _progress = 0;
        });
      }
    }
  }

  // Cancel the ongoing download.
  void _cancelDownload() {
    _requestCancelToken.cancel();
  }

  // Call back to onComplete.
  Future<void> _openSample() async {
    final downloadPaths = await widget.offlineData.downloadedFilePaths();
    if (mounted) widget.onComplete(downloadPaths);
  }
}
