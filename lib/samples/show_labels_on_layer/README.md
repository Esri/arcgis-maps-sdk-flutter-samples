# Show labels on layer

Display custom labels on a feature layer.

![Image of show labels on layer](show_labels_on_layer.png)

## Use case

Labeling features is useful to visually display a key piece of information or attribute of a feature on a map. For example, you may want to label rivers or streets with their names.

## How to use the sample

Pan and zoom around the United States. Labels for congressional districts will be shown in red for Republican districts and blue for Democrat districts. Notice how labels pop into view as you zoom in.

## How it works

1. Create a `ServiceFeatureTable` using a feature service URL.
2. Create a `FeatureLayer` from the service feature table.
3. Create a `TextSymbol` to use for displaying the label text.
4. Create an `ArcadeLabelExpression` for the label definition.
    * You can use fields of the feature by using `$feature.field_name` in the expression.
5. Create a new `LabelDefinition` from the arcade label expression and text symbol.
6. Add the definitions to the feature layer with `featureLayer.labelDefinitions.addAll([labelDefinitions])`.
7. Lastly, enable labels on the layer using `featureLayer.labelsEnabled = true`.

## Relevant API

* [ArcadeLabelExpression](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcadeLabelExpression-class.html)
* [FeatureLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/FeatureLayer-class.html)
* [LabelDefinition](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/LabelDefinition-class.html)
* [TextSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/TextSymbol-class.html)

## About the data

This sample uses the [USA 116th Congressional Districts](https://www.arcgis.com/home/item.html?id=cc6a869374434bee9fefad45e291b779) feature layer hosted on ArcGIS Online.

## Additional information

Help regarding the Arcade label expression script for defining a label definition can be found on the [ArcGIS Developers site](https://developers.arcgis.com/arcade/).

## Tags

arcade, attribute, deconfliction, label, labeling, string, symbol, text, visualization
