# Configure electronic navigational charts

Display and configure electronic navigational charts per ENC specification.

![Image of Configure electronic navigational charts sample](configure_electronic_navigational_charts.png)

## Use case

The S-52 standard defines how Electronic Navigational Chart (ENC) content should be displayed to ensure that data is presented consistently across every charting system. S-52 defines several display options, including variations on symbology to ensure that charts are readable both at night and in direct sunlight.

## How to use the sample

When opened, the sample displays an electronic navigational chart. Tap on the map to select ENC features and view the feature's acronyms and descriptions shown in a callout. Tap "Display Settings" and use the options to adjust some of the ENC mariner display settings, such as the colors and symbology.

## How it works

1. To display ENC content:
    1. On `EncLayer.getEnvironmentSettings()`, set `resourceUri` to the local hydrography data directory and `sencDataUri` to a temporary directory.
    2. Create an `EncExchangeSet` using URIs to the local ENC exchange set files and load it.
    3. Make an `EncCell` for each of the `EncExchangeSet.datasets` and then make an `EncLayer` from each cell.
    4. Add the layers to the map using `ArcGISMap.operationalLayers.addAll()` and create an `ArcGISMapView` to display the map.
2. To select ENC features:
    1. Use `ArcGISMapView.onTap` to get the screen point from the tapped location.
    2. Use `ArcGISMapViewController.identifyLayers()` to identify nearby features to the tapped location.
    3. From the resulting `IdentifyLayerResult`, get the `EncLayer` from `layerContent` and the `EncFeature` from `geoElements`.
    4. Use `EncLayer.selectFeature()` to select the ENC feature.
3. To set ENC display settings:
    1. Get the `EncDisplaySettings` instance from `EncLayer.getEnvironmentSettings().displaySettings`.
    2. Use `marinerSettings`, `textGroupVisibilitySettings`, and `viewingGroupSettings` to access the settings instances and set their properties.
    3. Reset the display settings using `resetToDefaults()` on the settings instances.

## Relevant API

* [EncCell](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncCell-class.html)
* [EncDataset](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncDataset-class.html)
* [EncDisplaySettings](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncDisplaySettings-class.html)
* [EncEnvironmentSettings](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncEnvironmentSettings-class.html)
* [EncExchangeSet](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncExchangeSet-class.html)
* [EncLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncLayer-class.html)
* [EncMarinerSettings](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncMarinerSettings-class.html)
* [EncTextGroupVisibilitySettings](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncTextGroupVisibilitySettings-class.html)
* [EncViewingGroupSettings](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/EncViewingGroupSettings-class.html)
* [IdentifyLayerResult](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/IdentifyLayerResult-class.html)

## Offline data

This sample automatically downloads the [ENC Exchange Set without updates](https://www.arcgis.com/home/item.html?id=9d2987a825c646468b3ce7512fb76e2d) item from *ArcGIS Online*.

The Hydrography Data is a separate resource from the ENC exchange set. If it is not already provided with your sample data, download it from the [*Esri Developer* downloads](https://developers.arcgis.com/downloads/). The `S57DataDictionary.xml` file is included in that download.

## Additional information

Read more about [displaying](https://developers.arcgis.com/flutter/layers/display-electronic-navigational-charts/) and [deploying](https://developers.arcgis.com/flutter/license-and-deployment/deployment/#enc-electronic-navigational-charts-style-directory) electronic navigational charts on *Esri Developer*.

## Tags

ENC, hydrography, identify, IHO, layers, maritime, nautical chart, S-52, S-57, select, settings, symbology
