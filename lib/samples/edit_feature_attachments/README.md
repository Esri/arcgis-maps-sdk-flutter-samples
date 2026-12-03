# Edit feature attachments

Add, delete, and download attachments for features from a service.

![Image of edit feature attachments](edit_feature_attachments.png)

## Use case

Attachments provide a flexible way to manage additional information that is related to your features. Attachments allow you to add files to individual features, including: PDFs, text documents, or any other type of file. For example, if you have a feature representing a building, you could use attachments to add multiple photographs of the building taken from several angles, along with PDF files containing the building's deed and tax information.

## How to use the sample

Tap a feature on the map to open a bottom sheet displaying the number of attachments. Tap on the view icon button to view the attachments. Tap the delete button to remove the attachments. Tap the Add Attachment button to add attachments to the feature.

## How it works

1. Create a `ServiceFeatureTable` from a URL.
2. Create a `FeatureLayer` object from the service feature table.
3. Select features from the feature layer with `selectFeatures()`.
4. To fetch the feature's attachments, cast to an `ArcGISFeature` and use `ArcGISFeature.fetchAttachments()`.
5. To add an attachment to the selected `ArcGISFeature`, create an attachment and use `ArcGISFeature.addAttachment()`.
6. To delete an attachment from the selected `ArcGISFeature`, use `ArcGISFeature.deleteAttachment()`.
7. After a change, apply the changes to the server using `ServiceFeatureTable.applyEdits()`.

## Relevant API

* [ArcGISFeature.addAttachment](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISFeature/addAttachment.html)
* [ServiceFeatureTable.applyEdits](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ServiceFeatureTable/applyEdits.html)
* [ArcGISFeature](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISFeature-class.html)
* [ArcGISFeature.deleteAttachment](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISFeature/deleteAttachment.html)
* [FeatureLayer](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/FeatureLayer-class.html)
* [ArcGISFeature.fetchAttachments](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISFeature/fetchAttachments.html)
* [ServiceFeatureTable](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ServiceFeatureTable-class.html)

## Additional information

Attachments can only be added to and accessed on service feature tables when their `hasAttachments` property is true.

## Tags

Edit and manage data, image, JPEG, PDF, picture, PNG, TXT
