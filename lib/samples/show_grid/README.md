# Show grid

Display coordinate system grids including Latitude/Longitude, MGRS, UTM and USNG on a map view or scene view. Also, toggle label visibility and change the color of grid lines and grid labels.

![Image of Show grid](show_grid.png)

## Use case

Grids are often used on printed maps, but can also be helpful on 2D maps or 3D scenes, to identify locations on a map.

## How to use the sample

Tap on the `Change Grid` button in the toolbar to open a settings view. You can change the view from 2D (MapView) or 3D (SceneView), can select type of grid from `Grid Type` (LatLong, MGRS, UTM and USNG) and modify its properties like label visibility, grid line color, and grid label color.

## How it works

1. Create an instance of one of the `Grid` types.
2. Grid lines and labels can be styled per grid level with `setLineSymbol(level, lineSymbol)` and `setTextSymbol(level, textSymbol)` methods on the grid.
3. The label position can be set with the `labelPosition` property on the grid.
   * MGRS, UTM, and USNG grids in a SceneView only support the Geographic label position
4. For the `LatitudeLongitudeGrid` type, you can specify a label format of `decimal_degrees` or `degrees_minutes_seconds`.
5. To set the grid, use the `grid` property on the map view.

## Relevant API

* [ArcGISMapView](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISMapView-class.html)
* [ArcGISSceneView](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISSceneView-class.html)
* [Grid](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Grid-class.html)
* [LatitudeLongitudeGrid](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/LatitudeLongitudeGrid-class.html)
* [MgrsGrid](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/MgrsGrid-class.html)
* [SimpleLineSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleLineSymbol-class.html)
* [TextSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/TextSymbol-class.html)
* [UsngGrid](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/UsngGrid-class.html)
* [UtmGrid](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/UtmGrid-class.html)

## Tags

coordinates, degrees, graticule, grid, latitude, longitude, MGRS, minutes, seconds, USNG, UTM
