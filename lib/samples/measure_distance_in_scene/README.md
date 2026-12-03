# Measure distance in scene

Measure distances between two points in 3D.

![Image of measure distance in scene](measure_distance_in_scene.png)

## Use case

The distance measurement analysis allows you to add to your app the same interactive measuring experience found in ArcGIS Pro, City Engine, and the ArcGIS API for JavaScript. You can set the unit system of measurement (metric or imperial). The units automatically switch to one appropriate for the current scale.

## How to use the sample

Choose a unit system for the measurement. Tap and hold on a location in the scene to start measuring. While continuing to hold, drag to position the end location.

## How it works

1. Specify the start location and end location to create an `ExploratoryLocationDistanceMeasurement` object.
2. Create an `AnalysisOverlay` and add it to the analysis overlay collection of the `ArcGISSceneViewController`.
3. Add the location distance measurement analysis to the analysis overlay.
4. The `onMeasurementChanged` callback will trigger if the distances change. You can get the new values for the `directDistance`, `horizontalDistance`, and `verticalDistance` from the stream data passed through the callback.

## Relevant API

* [AnalysisOverlay](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/AnalysisOverlay-class.html)
* [ExploratoryLocationDistanceMeasurement](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ExploratoryLocationDistanceMeasurement-class.html)

## Additional information

The `ExploratoryLocationDistanceMeasurement` analysis only performs planar distance calculations. This may not be appropriate for large distances where the Earth's curvature must be considered.

## Tags

3D, analysis, distance, measure
