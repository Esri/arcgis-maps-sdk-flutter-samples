# Show extruded features

Extrude features based on their attributes.

![Image of show extruded features](show_extruded_features.png)

## Use case

Extrusion is the process of stretching a flat, 2D shape vertically to create a 3D object in a scene. For example, you can extrude building polygons by a height value to create three-dimensional building shapes.

## How to use the sample

Tap the button to switch between using population density and total population for extrusion. Higher extrusion directly corresponds to higher attribute values.

## How it works

1. Create a `ServiceFeatureTable` from a URL.
2. Create a feature layer from the service feature table.
   * Make sure to set the rendering mode to dynamic, `featureLayer.renderingMode = FeatureRenderingMode.dynamic`.
3. Apply a `SimpleRenderer` to the feature layer.
4. Set `ExtrusionMode` of renderer, `sceneProperties.extrusionMode = ExtrusionMode.absoluteHeight`.
5. Set extrusion expression of renderer, `sceneProperties.extrusionExpression = '[POP2007]/ 10'`.

## Relevant API

* [RendererSceneProperties.extrusionExpression](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/RendererSceneProperties/extrusionExpression.html)
* [ExtrusionMode](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ExtrusionMode.html)
* [FeatureLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/FeatureLayer-class.html)
* [FeatureLayer.sceneProperties](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/FeatureLayer/sceneProperties.html)
* [ServiceFeatureTable](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ServiceFeatureTable-class.html)
* [SimpleRenderer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SimpleRenderer-class.html)

## Tags

3D, extrude, extrusion, extrusion expression, height, renderer, scene
