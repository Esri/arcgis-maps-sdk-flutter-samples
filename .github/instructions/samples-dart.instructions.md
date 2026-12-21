---
applyTo: "lib/samples/**/*.dart"
---

# Purpose of Sample Code

When modifying files under `lib/samples/**/*.dart`, keep changes sample-focused, follow existing sample structure and naming patterns, and avoid altering shared infrastructure.

This sample code is intended to serve as a tutorial for specific workflows. The goal is clarity, not production-ready robustness.

Focus on demonstrating the key concepts and patterns clearly, even if it means simplifying other aspects of the implementation.

# Common Patterns

Apply common patterns from other samples when available.

Use a `_ready` variable with a `LoadingOverlay` widget following the pattern of other samples. Do not provide extra logic to manage the UI state when there is an exception loading the data -- for simplicity, it is preferred to leave the `LoadingOverlay` visible. Also, note that a `LoadingOverlay` prevents interaction with widgets below it in a `Stack`, so it is not necessary to provide extra logic in widget callbacks to check for the `_ready` state.

When presenting a modeless bottom sheet, use the `BottomSheetSettings` widget following the pattern of other samples. Construct the `BottomSheetSettings` widget in a separate method with the signture `Widget buildSettings(BuildContext context)`.

When ignoring a `Future` return value, use `.ignore()` rather than `unawaited()`.

Use "dot shorthand syntax" for enums when possible (e.g., `.center` instead of `MainAxisAlignment.center`).

# Naming Convention

Member variables should be named with a leading underscore, to distinguish them from local variables inside a method.

Methods should not be named with a leading underscore, as we are not concerned about public/private access in a simple tutorial.

# Comments

Comments are intended to explain the specific sample workflow. Provide comments with simple, declarative language for:
- Each step in the workflow
- Each member variable in the primary state class
- Each method in the primary state class
- Important widgets in the primary `build()` method

# Error Handling

Avoid introducing complex error handling that is not directly relevant to the sample's instructional purpose.

For exception handling, use large try-catch blocks that catch the base `Exception` class and feed exceptions to the `showExceptionDialog()` helper function. Do not provide logic to reconcile the UI state -- we want failures to leave the UI as-is to keep the instructional flow uncluttered.

Assume that the test data is correctly configured and available. Do not add error handling to check whether the test data has the expected properties or numbers of items.

Do not provide error handling for download paths received from `GoRouter.of(context).state.extra`. Assume it will provide the correct number of items of the correct type. Assume the paths will be valid and accessible. If a downloaded item is a "zip" file, it will have been unzipped and the path will be to a directory that contains the contents of the zip archive -- in this case, combine the directory path with the filename of the expected file.
