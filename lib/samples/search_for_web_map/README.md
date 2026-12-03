# Search for web map

Find web map portal items by using a search term.

![Image of search for web map](search_for_web_map.png)

## Use case

Portals can contain many portal items and at times you may wish to query the portal to find what you're looking for. In this example, we search for web map portal items using a text search.

## How to use the sample

Enter search terms into the search bar. Once the search is complete, a list is populated with the resultant web maps. Tap on a web map to set it to the map view. Scrolling to the bottom of the web map list view will get more results.

## How it works

1. Create a new `Portal`.
2. Create new `PortalQueryParameters`. Set the type to `PortalItemType.webMap` and add the text you want to search for.
3. Use `portal.findItems(params)` to get the first set of matching items (10 by default).
4. Get more results with `portal.findItems(PortalQueryResultSet.nextQueryParameters)`.

## Relevant API

* [Portal](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/Portal-class.html)
* [PortalItem](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/PortalItem-class.html)
* [PortalQueryParameters](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/PortalQueryParameters-class.html)
* [PortalQueryResultSet](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/PortalQueryResultSet-class.html)

## Tags

keyword, query, search, web map
