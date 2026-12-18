# Play KML tour

Play tours in KML files.

![Image of play KML tour](play_kml_tour.png)

## Use case

KML, the file format used by Google Earth, supports creating tours, which can control the viewpoint of the scene, hide and show content, and play audio. Tours allow you to easily share tours of geographic locations, which can be augmented with rich multimedia. ArcGIS Maps SDKs allow you to consume these tours using a simple API.

## How to use the sample

The sample will load the downloaded KMZ file. When a tour is found, the _Play_ button will be enabled. Use _Play_ and _Pause_ to control the tour. When you're ready to show the tour, use the _Reset_ button to return the tour to the unplayed state.

## How it works

1. Load the KML file and add it to a layer.
2. Create the KML tour controller. Wire up the buttons to the `Play`, `Pause`, and `Reset` methods.
3. Explore the tree of KML content to find the first KML tour. Once a tour is found, provide it to the KML tour controller.
4. Enable the buttons to allow the user to play, pause, and reset the tour.

## Relevant API

* [KmlTour](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlTour-class.html)
* [KmlTour.onTourStatusChanged](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlTour/onTourStatusChanged.html)
* [KmlTour.tourStatus](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlTour/tourStatus.html)
* [KmlTourController](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlTourController-class.html)
* [KmlTourController.pause()](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlTourController/pause.html)
* [KmlTourController.play()](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlTourController/play.html)
* [KmlTourController.reset()](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlTourController/reset.html)
* [KmlTourController.tour](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/KmlTourController/tour.html)

## Offline data

Data will be downloaded by the sample viewer automatically.

* [Esri_tour.kmz](https://arcgisruntime.maps.arcgis.com/home/item.html?id=f10b1d37fdd645c9bc9b189fb546307c)

## About the data

This sample uses a custom tour created by a member of the ArcGIS Maps SDK samples team. When you play the tour, you'll see a narrated journey through some of Esri's offices.

## Additional information

See [Touring in KML](https://developers.google.com/kml/documentation/touring) in _Keyhole Markup Language_ for more information.

## Tags

animation, interactive, KML, narration, pause, play, story, tour
