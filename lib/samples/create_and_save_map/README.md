# Create and save map

Create and save a map as a web map item to an ArcGIS portal.

![Image of create and save map](create_and_save_map.png)

## Use case

Maps can be created programmatically in code and then serialized and saved as an ArcGIS portal item. In this case, the portal item is a web map which can be shared with others and opened in various applications and APIs throughout the platform, such as ArcGIS Pro, ArcGIS Online, the JavaScript API, Collector, and Explorer.

## How to use the sample

When you run the sample, you will be challenged for an ArcGIS Online login. Enter a username and password for an ArcGIS Online named user account (such as your ArcGIS for Developers account). Then, choose the basemap and layers for your new map. To save the map, add a title, tags and description (optional), and a folder on your portal (you will need to create one in your portal's My Content section if you don't already have one). Tap the "Save to Portal" button to save the map to the chosen folder.

## How it works

1. Add an `Authenticator` widget (from the Toolkit) to handle the authentication workflow.
2. Create a new `Portal` and load it to invoke the authentication challenge.
3. Access the `PortalUserContent` with `portal.user!.fetchContent()`, to get the user's list of portal folders with `content.folders`.
4. Create an `ArcGISMap` with a `BasemapStyle` and a few operational layers.
5. Call `map.saveAs()` to save a new `ArcGISMap` with the specified title, tags, and folder to the portal.

## Relevant API

* [ArcGISMap](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISMap-class.html)
* [Portal](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Portal-class.html)

## Tags

ArcGIS Online, ArcGIS Pro, portal, publish, share, web map
