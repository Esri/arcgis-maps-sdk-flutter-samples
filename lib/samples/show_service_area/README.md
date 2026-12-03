# Show service area

Find the service area within a network from a given point.

![Image of show service area](show_service_area.png)

## Use case

A service area shows locations that can be reached from a facility based off a certain impedance, such as travel time or distance. Barriers can increase impedance by either adding to the time it takes to pass through the barrier or by altogether preventing passage.

You might calculate the region around a hospital in which ambulances can service in 30 minutes or less.

## How to use the sample

In order to find any service areas at least one facility needs to be added to the map view.

* To add a facility, tap the facility button, then tap anywhere on the map.
* To add a barrier, tap the barrier button, and tap multiple locations on the map.
* To show service areas around facilities that were added, tap the service areas button.
* The reset button clears all graphics and resets the service area task.

## How it works

1. Create a new `ServiceAreaTask` from a network service.
2. Create default `ServiceAreaParameters` from the service area task.
3. Set the parameters to return polygons (true) to return all service areas.
4. Add a `ServiceAreaFacility` to the parameters.
5. Get the `ServiceAreaResult` by solving the service area task using the parameters.
6. Get any `ServiceAreaPolygons` that were returned, `serviceAreaResult.getResultPolygons(facilityIndex)`.
7. Display the service area polygons as graphics in a `GraphicsOverlay` on the `ArcGISMapView`.

## Relevant API

* [PolylineBarrier](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/PolylineBarrier-class.html)
* [ServiceAreaFacility](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ServiceAreaFacility-class.html)
* [ServiceAreaParameters](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ServiceAreaParameters-class.html)
* [ServiceAreaPolygon](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ServiceAreaPolygon-class.html)
* [ServiceAreaResult](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ServiceAreaResult-class.html)
* [ServiceAreaTask](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ServiceAreaTask-class.html)

## Tags

barriers, facilities, impedance, logistics, routing
