# Style graphics with renderer

A renderer allows you to change the style of all graphics in a graphics overlay by referencing a single symbol style. A renderer will only affect graphics that do not specify their own symbol style.

![Image of style graphics with renderer](style_graphics_with_renderer.png)

## Use case

A renderer allows you to change the style of all graphics in an overlay by only changing one copy of the symbol. For example, a user may wish to display a number of graphics on a map of parkland which represent trees, all sharing a common symbol.

## How to use the sample

Pan and zoom on the map to view graphics for points, lines, and polygons (including polygons with curved segments), which are stylized using renderers.

## How it works

1. Create a `GraphicsOverlay` and add it to the `ArcGISMapViewController`.
2. Create a `Graphic`, specifying only a `Geometry`.
3. Create a single `ArcGISSymbol` such as a `SimpleMarkerSymbol`.
4. Create a renderer with `SimpleRenderer()`, passing in an `ArcGISSymbol`.
5. Set the renderer for the `GraphicsOverlay`.

## Relevant API

* [CubicBezierSegment](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/CubicBezierSegment-class.html)
* [EllipticArcSegment](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EllipticArcSegment-class.html)
* [GeodesicEllipseParameters](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/GeodesicEllipseParameters-class.html)
* [Geometry](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Geometry-class.html)
* [GeometryEngine.ellipseGeodesic](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/GeometryEngine/ellipseGeodesic.html)
* [Graphic](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Graphic-class.html)
* [GraphicsOverlay](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/GraphicsOverlay-class.html)
* [MutablePart](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/MutablePart-class.html)
* [PolygonBuilder](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/PolygonBuilder-class.html)
* [PolylineBuilder](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/PolylineBuilder-class.html)
* [SimpleFillSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleFillSymbol-class.html)
* [SimpleLineSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleLineSymbol-class.html)
* [SimpleMarkerSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleMarkerSymbol-class.html)
* [SimpleRenderer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleRenderer-class.html)

## Tags

arc, bezier, curve, display, ellipse, graphics, marker, overlay, renderer, segment, symbol, true curve
