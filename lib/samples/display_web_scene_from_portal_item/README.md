# Display web scene from portal item

Open a web scene from a portal item.

![Image of display web scene from portal item](display_web_scene_from_portal_item.png)

## Use case

A scene is symbolized geospatial content that allows you to visualize and analyze geographic information in an intuitive and interactive 3D environment. Web scenes are an ArcGIS format for storing scenes in ArcGIS Online or portal. Scenes can be used to visualize a complex 3D environment like a city.

## How to use the sample

When the sample opens, it will automatically display the scene from ArcGIS Online. Pan and zoom to explore the scene.

## How it works

To open a web scene from a portal item:

1. Create a `PortalItem` with an item ID pointing to a web scene.
2. Create an `ArcGISScene` passing in the portal item.
3. Set the scene to a `ArcGISSceneView` to display it.

## Relevant API

* [ArcGISScene](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISScene-class.html)
* [ArcGISSceneView](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISSceneView-class.html)
* [PortalItem](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/PortalItem-class.html)

## About the data

This sample uses a [Geneva, Switzerland Scene](https://www.arcgis.com/home/item.html?id=c6f90b19164c4283884361005faea852) hosted on ArcGIS Online.

## Tags

portal, scene, web scene
