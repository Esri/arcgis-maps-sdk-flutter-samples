# Search symbol style dictionary

Find symbols within the mil2525d specification using one or more search criteria, such as name, tag, symbol class, category, or key.

| Search form                                        | Search results                                         |
| -------------------------------------------------- | ------------------------------------------------------ |
| ![Search form](search_symbol_style_dictionary.png) | ![Search results](search_symbol_style_dictionary2.png) |

## Use case

You can use support for military symbology to allow users to report changes in the field using the correct military symbols.

## How to use the sample

By default, leaving the fields blank and hitting search will find all symbols.

To search for certain symbols, enter text into one or more search boxes and tap 'Search for symbols'. Results are shown on a separate page, and the back button returns to the search form. Pressing 'Clear' will reset the search.

## How it works

1. Create a `DictionarySymbolStyle` from the military symbology `.stylx` file using `DictionarySymbolStyle.withFileUri(...)`.
2. Create `SymbolStyleSearchParameters`.
3. Add values to the `names`, `tags`, `symbolClasses`, `categories`, and `keys` lists on the search parameters.
4. Search for matching symbols with `DictionarySymbolStyle.searchSymbols(...)`.
5. Get the `ArcGISSymbol` from each returned `SymbolStyleSearchResult`.
6. Display the symbols in detail in a list.

## Relevant API

* [ArcGISSymbol](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/ArcGISSymbol-class.html)
* [DictionarySymbolStyle](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/DictionarySymbolStyle-class.html)
* [SymbolStyleSearchParameters](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SymbolStyleSearchParameters-class.html)
* [SymbolStyleSearchResult](https://developers.arcgis.com/flutter/api-reference/reference/arcgis_maps/SymbolStyleSearchResult-class.html)

## Additional information

This sample features the mil2525D specification. ArcGIS Maps SDK supports other military symbology standards, including mil2525C and mil2525B (change 2). See the [Military Symbology Styles](https://solutions.arcgis.com/defense/help/military-symbology-styles/) overview on *ArcGIS Solutions for Defense* for more information about support for military symbology.

## Tags

CIM, defense, look up, MIL-STD-2525B, MIL-STD-2525C, MIL-STD-2525D, mil2525b, mil2525c, mil2525d, military, military symbology, search, symbology
