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

import 'dart:async';
import 'dart:io';

import 'package:arcgis_maps/arcgis_maps.dart';
import 'package:arcgis_maps_sdk_flutter_samples/common/common.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;

class GetFieldFunctionValueFromAPoint extends StatefulWidget {
  const GetFieldFunctionValueFromAPoint({super.key});

  @override
  State<GetFieldFunctionValueFromAPoint> createState() =>
      _GetFieldFunctionValueFromAPointState();
}

class _GetFieldFunctionValueFromAPointState
    extends State<GetFieldFunctionValueFromAPoint>
    with SampleStateSupport {
  // Create a controller for the map view.
  final _mapViewController = ArcGISMapView.createController();

  // Store the aircraft position and its marker.
  late ArcGISPoint _aircraftPosition;
  final _aircraftGraphic = Graphic();

  // The aircraft's altitude as provided by a FloatSupplier.
  final _aircraftAltitude = FloatSupplier(2000);

  // Sample the elevation and clearance fields at the aircraft position.
  late final ContinuousFieldSampleFunction _elevationSampleFunction;
  late final BooleanFieldSampleFunction _clearanceSampleFunction;

  // Record the marker's screen position at the start of a drag.
  Offset? _dragOrigin;

  // Track the active sample and whether another update was requested.
  var _sampling = false;
  var _samplePending = false;

  // Track each field analysis that is still rendering.
  final _updatingAnalyses = <Analysis>{};
  StreamSubscription<({Analysis analysis, AnalysisViewState viewState})>?
  _analysisSubscription;

  // Control when the map can be used and when to show settings.
  var _ready = false;
  var _settingsVisible = false;

  @override
  void dispose() {
    // Stop receiving analysis updates when the sample closes.
    _analysisSubscription?.cancel().ignore();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Display the map and its controls with the sample's shared loading overlay.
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
                  child: Stack(
                    children: [
                      // Add a map view to the widget tree and set a controller.
                      ArcGISMapView(
                        controllerProvider: () => _mapViewController,
                        onMapViewReady: onMapViewReady,
                        // Tap the map to move the sample point.
                        onTap: sampleAtScreenPoint,
                      ),
                      // Long-press and drag the aircraft to sample along the map.
                      Positioned.fill(
                        child: GestureDetector(
                          behavior: .translucent,
                          onLongPressStart: (details) {
                            _dragOrigin = details.localPosition;
                            sampleAtScreenPoint(details.localPosition);
                          },
                          onLongPressMoveUpdate: (details) {
                            final origin = _dragOrigin;
                            if (origin != null) {
                              sampleAtScreenPoint(
                                origin + details.localOffsetFromOrigin,
                              );
                            }
                          },
                          onLongPressEnd: (_) => _dragOrigin = null,
                          onLongPressCancel: () => _dragOrigin = null,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    // Show the altitude controls.
                    ElevatedButton(
                      onPressed: () => setState(() => _settingsVisible = true),
                      child: const Text('Settings'),
                    ),
                  ],
                ),
              ],
            ),
            // Block interaction until the initial field sample is ready.
            LoadingOverlay(visible: !_ready),
          ],
        ),
      ),
      // The bottom sheet to adjust the aircraft altitude.
      bottomSheet: _settingsVisible ? buildSettings(context) : null,
    );
  }

  Widget buildSettings(BuildContext context) {
    // Read the altitude supplier to use in the altitude slider.
    final altitude = _aircraftAltitude.value!;
    final altitudeLabel = '${altitude.toStringAsFixed(0)} m';

    return BottomSheetSettings(
      onCloseIconPressed: () => setState(() => _settingsVisible = false),
      settingsWidgets: (context) => [
        // A slider to adjust the aircraft altitude.
        Text('Aircraft altitude (MSL): $altitudeLabel'),
        Slider(
          value: altitude,
          min: 1500,
          max: 2595,
          divisions: 100,
          label: altitudeLabel,
          onChanged: (value) {
            setState(() => _aircraftAltitude.value = value);
            sampleFields().ignore();
          },
        ),
      ],
    );
  }

  Future<void> onMapViewReady() async {
    try {
      // Read the terrain raster from the downloaded archive.
      final destinations = GoRouter.of(context).state.extra! as List<String>;
      final elevationFile = File(path.join(destinations.first, 'Meribel.tif'));
      final elevation = await ContinuousField.createFromFiles(
        filePaths: [elevationFile.uri],
        band: 0,
      );

      // Load the helicopter image for the aircraft symbol.
      final helicopter = await ArcGISImage.fromAsset(
        'assets/field_sample_helicopter.png',
      );

      // Create the map and set it on the map view controller.
      final map = ArcGISMap.withBasemapStyle(.arcGISHillshadeDark);
      _mapViewController.arcGISMap = map;
      await map.load();
      if (!mounted) return;

      // Mark the center of the terrain as the first sampling location.
      _aircraftPosition = elevation.extent.center;

      // Create the aircraft graphic with the initial position and symbol.
      _aircraftGraphic
        ..geometry = _aircraftPosition
        ..symbol = (PictureMarkerSymbol.withImage(helicopter)
          ..width = 28
          ..height = 28);

      // Create a graphics overlay and add the aircraft graphic to it.
      final graphicsOverlay = GraphicsOverlay();
      graphicsOverlay.graphics.add(_aircraftGraphic);
      _mapViewController.graphicsOverlays.add(graphicsOverlay);

      // Prepare functions that compare terrain elevation to the supplied altitude at every location.
      final elevationFunction = ContinuousFieldSupplier(elevation);
      final clearanceFunction = elevationFunction.isLessThanFunction(
        _aircraftAltitude,
      );
      _elevationSampleFunction = ContinuousFieldSampleFunction(
        field: elevationFunction,
      );
      _clearanceSampleFunction = BooleanFieldSampleFunction(
        field: clearanceFunction,
      );

      // Render the elevation field and shade locations without clearance in red.
      final elevationRenderer = StretchRenderer(
        stretchParameters: MinMaxStretchParameters(
          minValues: const [1199],
          maxValues: const [2740],
        ),
        gammas: const [1],
        estimateStatistics: false,
        colorRamp: ColorRamp.fromColors(
          colors: const [Color(0xFF606294), Colors.white],
          size: 256,
        ),
      );
      final clearanceRenderer = ColormapRenderer.withColormap(
        Colormap(const [Color(0xFFD23C3C), Colors.transparent]),
      );

      // Create an analysis overlay and add the field analyses to it.
      final analysisOverlay = AnalysisOverlay();
      analysisOverlay.analyses.addAll([
        FieldAnalysis.withContinuousFieldFunction(
          function: elevationFunction,
          renderer: elevationRenderer,
        )..opacity = 0.5,
        FieldAnalysis.withBooleanFieldFunction(
          function: clearanceFunction,
          renderer: clearanceRenderer,
        )..opacity = 0.5,
      ]);

      // Add the overlay to the map view.
      _mapViewController.analysisOverlays.add(analysisOverlay);

      // Listen for changes in the analysis view state.
      _analysisSubscription = _mapViewController.onAnalysisViewStateChanged
          .listen(onAnalysisViewStateChanged);

      // Center the view on the aircraft's initial position.
      await _mapViewController.setViewpointCenter(
        _aircraftPosition,
        scale: 50000,
      );
      if (!mounted) return;

      // Sample the fields at the initial position.
      await sampleFields();

      // Mark the sample as ready.
      if (mounted) setState(() => _ready = true);
    } on Exception catch (error) {
      if (mounted) {
        showExceptionDialog('Failed to initialize field analysis', error);
      }
    }
  }

  void onAnalysisViewStateChanged(
    ({Analysis analysis, AnalysisViewState viewState}) event,
  ) {
    if (!mounted) return;

    // Track rendering independently for both analyses and report any failure.
    final status = event.viewState.status;
    setState(() {
      if (status == .updating) {
        _updatingAnalyses.add(event.analysis);
      } else {
        _updatingAnalyses.remove(event.analysis);
      }
    });
    if (status == .error) {
      final error = event.viewState.error;
      if (error != null) {
        showExceptionDialog('Failed to display field analysis', error);
      } else {
        showMessageDialog('Failed to display field analysis.', title: 'Error');
      }
    }
  }

  void sampleAtScreenPoint(Offset screenPoint) {
    // Move the marker and sample the fields at the new map location.
    final position = _mapViewController.screenToLocation(screen: screenPoint);
    if (position == null) return;

    _aircraftPosition = position;
    _aircraftGraphic.geometry = position;

    sampleFields().ignore();
  }

  Future<void> sampleFields() async {
    // Finish the active evaluation before resampling the latest inputs.
    _samplePending = true;
    if (_sampling) return;

    _sampling = true;
    try {
      // Continue sampling while there are pending requests.
      while (mounted && _samplePending) {
        _samplePending = false;
        final position = _aircraftPosition;
        final altitude = _aircraftAltitude.value!;

        // Evaluate both sample functions at the same map point.
        _elevationSampleFunction.position = position;
        _clearanceSampleFunction.position = position;
        final elevation = (await _elevationSampleFunction.evaluate()).value;
        if (!mounted || _samplePending) continue;
        final isClear = (await _clearanceSampleFunction.evaluate()).value;
        if (!mounted || _samplePending) continue;

        // Use the sampled elevation to calculate clearance in meters.
        final clearance = elevation == null ? null : altitude - elevation;
        final status = switch (isClear) {
          true => 'Clear',
          false => 'Not clear',
          null => 'No data',
        };

        // Display the sampled elevation and clearance information in a callout.
        _mapViewController.callout.showAt(
          position,
          detail:
              'Elevation (m): ${elevation?.toStringAsFixed(2) ?? 'No data'}\n'
              'Clearance (m): ${clearance?.toStringAsFixed(2) ?? 'No data'}\n'
              'Ground clearance status: $status',
          animated: false,
        );
      }
    } on Exception catch (error) {
      if (mounted) showExceptionDialog('Failed to sample field values', error);
    } finally {
      _sampling = false;
    }
  }
}
