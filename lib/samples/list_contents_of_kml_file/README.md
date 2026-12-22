# List contents of KML file

List the contents of a KML file.

![Image of list contents of KML file](list_contents_of_kml_file.png)

## Use case

KML files can contain a hierarchy of features, including network links to other KML content. A user may wish to traverse through the contents of KML nodes to know what data is contained within each node and, recursively, their children.

## How to use the sample

The contents of the KML file are shown in a tree. Select a node to zoom to that node. Not all nodes can be zoomed to (e.g. screen overlays).

## How it works

1. Add the KML file to the scene as a layer.
2. Explore the root nodes of the `KmlDataset` recursively explored to create a view model.
  * Each node is enabled for display at this step. KML files may include nodes that are turned off by default.
3. When a node is selected, use the node's extent to determine a viewpoint and set the `ArcGISSceneView` object's viewpoint to it.

## Relevant API

* [KmlContainer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlContainer-class.html)
* [KmlDataset](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlDataset-class.html)
* [KmlDocument](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlDocument-class.html)
* [KmlFolder](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlFolder-class.html)
* [KmlGroundOverlay](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlGroundOverlay-class.html)
* [KmlLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlLayer-class.html)
* [KmlNetworkLink](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlNetworkLink-class.html)
* [KmlNode](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlNode-class.html)
* [KmlPhotoOverlay](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlPhotoOverlay-class.html)
* [KmlPlacemark](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlPlacemark-class.html)
* [KmlScreenOverlay](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlScreenOverlay-class.html)

## Tags

Keyhole, KML, KMZ, layers, OGC
