# Identify layer features

Identify features in all layers in a map.

![Image of identify layer features](identify_layer_features.png)

## Use case

This sample allows users to tap on a map, returning features at that location across multiple layers. Because some layer types have sublayers, the sample recursively counts results for sublayers within each layer.

## How to use the sample

Tap to identify features. A banner will list layers with features under the tapped location, as well as a layer count.

## How it works

1. The tapped position is passed to `ArcGISMapViewController.identifyLayers`.
2. For each `IdentifyLayerResult` in the results, features are counted.

Note: there is one identify result per layer with matching features; if the feature count is 0, that means a sublayer contains the matching features.

## Relevant API

* [GeoViewController.identifyLayers](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/GeoViewController/identifyLayers.html)
* [IdentifyLayerResult](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/IdentifyLayerResult-class.html)
* [LayerContent.name](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/LayerContent/name.html)
* [IdentifyLayerResult.sublayerResults](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/IdentifyLayerResult/sublayerResults.html)

## Additional information

The `GeoViewController` supports two methods of identify: `identifyLayer()`, which identifies features within a specific layer, and `identifyLayers()`, which identifies features for all layers in the current view.

## Tags

identify, recursion, recursive, sublayers
