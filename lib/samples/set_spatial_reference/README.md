# Set spatial reference

Specify a map's spatial reference.

![Image of set spatial reference](set_spatial_reference.png)

## Use case

Choosing the correct spatial reference is important for ensuring accurate projection of data points to a map.

## How to use the sample

 Pan and zoom around the map. Observe how the map is displayed in the World Bonne spatial reference. Pick a different spatial reference and see the map reprojected.

## How it works

1. Instantiate an `ArcGISMap` object using a spatial reference.
2. Instantiate a `Basemap` object using an `ArcGISMapImageLayer` object.
3. Set the basemap to the map.
4. Set the map to an `ArcGISMapViewController` object.
5. Change the map's spatial reference using the `setSpatialReference` method.

The ArcGIS map image layer will reproject into the spatial reference set to the map (such as World Bonne (WKID: 54024)), and not the map service's default spatial reference.

## Relevant API

* [ArcGISMap](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISMap-class.html)
* [ArcGISMapImageLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISMapImageLayer-class.html)
* [ArcGISMapView](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISMapView-class.html)
* [ArcGISMapViewController](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISMapViewController-class.html)
* [Basemap](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Basemap-class.html)
* [SpatialReference](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SpatialReference-class.html)

## About the data

This sample uses a [World Cities Population](https://sampleserver6.arcgisonline.com/arcgis/rest/services/SampleWorldCities/MapServer) map service that displays world cities symbolized based on population.

## Additional information

Operational layers will automatically project to this spatial reference when possible. There are 3 kinds of layer reprojection behaviors:

* Reprojected on device (on-the-fly reprojection), such as a `FeatureLayer` created from a mobile geodatabase
* Reprojected from the service, such as an `ArcGISMapImageLayer`
* Not able to reproject, such as an `ArcGISTiledLayer` with defined spatial reference in its tile cache. These layers might be able to reproject in a future update.

For more information, check out the API reference doc for `setSpatialReference` method.

## Tags

coordinate system, project, projection, spatial reference, Web Mercator, WGS84, WKID
