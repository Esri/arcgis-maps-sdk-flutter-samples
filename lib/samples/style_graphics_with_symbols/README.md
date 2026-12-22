# Style graphics with symbols

Use a symbol style to display a graphic on a graphics overlay.

![image of style graphics with symbols](style_graphics_with_symbols.png)

## Use case

Allows you to customize a graphic by assigning a unique symbol. For example, you may wish to display
individual graphics for different landmarks across a region, and to style each one with a unique
symbol.

## How to use the sample

Pan and zoom around the map. Observe the graphics on the map.

## How it works

1. Create a `GraphicsOverlay` and add it to the `ArcGISMapView`.
2. Create a `ArcGISSymbol` such as `SimpleMarkerSymbol`, `SimpleLineSymbol` or `SimpleFillSymbol`.
3. Create a `Graphic`, specifying a `Geometry` and a `ArcGISSymbol`.
4. Add the `Graphic` to the `GraphicsOverlay`.

## Relevant API

* [Geometry](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Geometry-class.html)
* [Graphic](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Graphic-class.html)
* [GraphicsOverlay](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/GraphicsOverlay-class.html)
* [SimpleFillSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleFillSymbol-class.html)
* [SimpleLineSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleLineSymbol-class.html)
* [SimpleMarkerSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleMarkerSymbol-class.html)

## Tags

display, fill, graphics, line, marker, overlay, point, symbol
