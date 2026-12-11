// Copyright 2026 Esri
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

import 'package:arcgis_maps/arcgis_maps.dart';
import 'package:arcgis_maps_sdk_flutter_samples/common/common.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;

class FilterMosaicDatasetRasterByTimeExtent extends StatefulWidget {
  const FilterMosaicDatasetRasterByTimeExtent({super.key});

  @override
  State<FilterMosaicDatasetRasterByTimeExtent> createState() =>
      _FilterMosaicDatasetRasterByTimeExtentState();
}

class _FilterMosaicDatasetRasterByTimeExtentState
    extends State<FilterMosaicDatasetRasterByTimeExtent>
    with SampleStateSupport {
  // Create a controller for the map view.
  final _mapViewController = ArcGISMapView.createController();
  // Format the selected UTC date with two-digit months and days.
  final _dateFormat = DateFormat('MM/dd/yyyy', 'en_US');
  // Store the acquisition timestamps in chronological order.
  var _timestamps = <DateTime>[];
  // Track the selected timestamp by its index.
  var _selectedIndex = 0;
  // Keep the loaded layer available for opacity changes.
  RasterLayer? _rasterLayer;
  // Show a progress indicator until the raster setup finishes.
  var _loading = true;

  // Display the map, date stepper, and opacity slider.
  @override
  Widget build(BuildContext context) {
    final canGoBack = _selectedIndex > 0;
    final canGoForward = _selectedIndex + 1 < _timestamps.length;
    final rasterLayer = _rasterLayer;

    return Scaffold(
      body: SafeArea(
        top: false,
        left: false,
        right: false,
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  // Add a map view to the widget tree and set a controller.
                  child: ArcGISMapView(
                    controllerProvider: () => _mapViewController,
                    onMapViewReady: onMapViewReady,
                  ),
                ),
                Row(
                  children: [
                    // Jump to the first timestamp or step back one timestamp.
                    IconButton(
                      tooltip: 'First timestamp',
                      onPressed: canGoBack ? () => _selectTimestamp(0) : null,
                      icon: const Icon(Icons.first_page),
                    ),
                    IconButton(
                      tooltip: 'Previous timestamp',
                      onPressed: canGoBack
                          ? () => _selectTimestamp(_selectedIndex - 1)
                          : null,
                      icon: const Icon(Icons.chevron_left),
                    ),
                    // Show the selected acquisition date in UTC.
                    Expanded(
                      child: Text(
                        _loading
                            ? 'Loading dates'
                            : _timestamps.isEmpty
                            ? 'No dates available'
                            : _dateFormat.format(
                                _timestamps[_selectedIndex].toUtc(),
                              ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    // Step forward one timestamp or jump to the last timestamp.
                    IconButton(
                      tooltip: 'Next timestamp',
                      onPressed: canGoForward
                          ? () => _selectTimestamp(_selectedIndex + 1)
                          : null,
                      icon: const Icon(Icons.chevron_right),
                    ),
                    IconButton(
                      tooltip: 'Last timestamp',
                      onPressed: canGoForward
                          ? () => _selectTimestamp(_timestamps.length - 1)
                          : null,
                      icon: const Icon(Icons.last_page),
                    ),
                  ],
                ),
                // Adjust the raster opacity to compare it with the basemap.
                const Text('Raster opacity'),
                Slider(
                  value: rasterLayer?.opacity ?? 1,
                  onChanged: rasterLayer == null
                      ? null
                      : (value) => setState(() => rasterLayer.opacity = value),
                ),
              ],
            ),
            // Block interaction while the raster and its timestamps load.
            LoadingIndicator(visible: _loading),
          ],
        ),
      ),
    );
  }

  // Load the downloaded mosaic dataset and zoom to its imagery.
  Future<void> onMapViewReady() async {
    // Display an imagery basemap behind the raster layer.
    final map = ArcGISMap.withBasemapStyle(BasemapStyle.arcGISImageryStandard);
    _mapViewController.arcGISMap = map;

    try {
      // Open the mosaic dataset in the downloaded mobile geodatabase.
      final downloadPaths = GoRouter.of(context).state.extra! as List<String>;
      final databaseUri = path.toUri(
        path.join(downloadPaths.first, 'el_toro.geodatabase'),
      );
      final names = MosaicDatasetRaster.getNames(databaseUri: databaseUri);
      final raster = MosaicDatasetRaster(
        databaseUri: databaseUri,
        name: names.first,
      );

      // Load the raster layer and get the distinct acquisition timestamps.
      final rasterLayer = RasterLayer.withRaster(raster);
      map.operationalLayers.add(rasterLayer);
      await rasterLayer.load();
      final timestamps = await raster.getDistinctTimestamps();
      if (!mounted) return;

      // Filter the layer to the first timestamp and zoom to the dataset extent.
      rasterLayer.isTimeFilteringEnabled = true;
      setState(() {
        _rasterLayer = rasterLayer;
        _timestamps = timestamps;
      });
      if (_timestamps.isNotEmpty) _selectTimestamp(0);
      await _mapViewController.setViewpointGeometry(
        rasterLayer.fullExtent!,
        paddingInDiPs: 30,
      );
    } on Exception catch (exception) {
      if (mounted) {
        showExceptionDialog('Failed to load the mosaic dataset', exception);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // Filter the map to a single timestamp and update the displayed date.
  void _selectTimestamp(int index) {
    _mapViewController.timeExtent = TimeExtent.withTimeInstant(
      _timestamps[index],
    );
    setState(() => _selectedIndex = index);
  }
}
