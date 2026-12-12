# Render multilayer symbols

Show different kinds of multilayer symbols on a map similar to some pre-defined 2D simple symbol styles.

![Image of render multilayer symbols](render_multilayer_symbols.png)

## Use case

Allows you to customize a graphic with a multilayer symbol. For example, you may want more customizable symbols than the one that is provided with the API to display a unique representation of a landmark.

## How to use the sample

The sample loads multilayer symbols for points, polylines, and polygons.

## How it works

1. Create multilayer symbols for each predefined 2D simple symbol style.
    * For multilayer point symbols, use the `MultilayerPointSymbol` constructor.
    * For multilayer polyline symbols, use the `MultilayerPolylineSymbol` constructor.
    * For multilayer polygon symbols, use the `MultilayerPolygonSymbol` constructor.
2. Create graphics by passing in a geometry and the associated symbol.
3. Add graphics to the graphics overlay with `overlay.graphics.add(graphic)`

## Relevant API

* [Graphic](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Graphic-class.html)
* [GraphicsOverlay](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/GraphicsOverlay-class.html)
* [MultilayerPointSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/MultilayerPointSymbol-class.html)
* [MultilayerPolygonSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/MultilayerPolygonSymbol-class.html)
* [MultilayerPolylineSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/MultilayerPolylineSymbol-class.html)
* [PictureMarkerSymbolLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/PictureMarkerSymbolLayer-class.html)
* [SolidFillSymbolLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SolidFillSymbolLayer-class.html)
* [SolidStrokeSymbolLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SolidStrokeSymbolLayer-class.html)
* [VectorMarkerSymbolLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/VectorMarkerSymbolLayer-class.html)

## About the data

The [campsite picture marker symbol](https://static.arcgis.com/images/Symbols/OutdoorRecreation/Camping.png) is constructed from a URL.

## Tags

graphic, marker, multilayer, picture, symbol
