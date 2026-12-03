# Set min and max scale

Restrict zooming between specific scale ranges.

![Image of set min and max scale](set_min_and_max_scale.png)

## Use case

Data may only appear at a certain scale on a map, and may be visually lost if zooming too far in or out. Setting the minimum and maximum scales ensures the zoom extents are appropriately limited for the purposes of the map.

## How to use the sample

Zoom in and out of the map. The zoom extents of the map are limited between the given minimum and maximum scales.

## How it works

1. Instantiate an `ArcGISMap` object.
2. Set min and max scales of map with `maxScale` and `minScale` properties of `ArcGISMap`.
3. Set the map to an `ArcGISMapView` object.

## Relevant API

* [ArcGISMap](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISMap-class.html)
* [ArcGISMapView](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISMapView-class.html)
* [Basemap](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Basemap-class.html)
* [Viewpoint](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Viewpoint-class.html)

## Tags

area of interest, level of detail, maximum, minimum, scale, viewpoint
