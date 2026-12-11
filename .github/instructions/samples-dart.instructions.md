---
applyTo: "lib/samples/**/*.dart"
---

# Purpose of Sample Code

When modifying files under `lib/samples/**/*.dart`, keep changes sample-focused, follow existing sample structure and naming patterns, and avoid altering shared infrastructure.

This sample code is intended to serve as a tutorial for specific workflows. The goal is clarity, not production-ready robustness.

Focus on demonstrating the key concepts and patterns clearly, even if it means simplifying other aspects of the implementation.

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

Do not provide error handling for download paths received from `GoRouter.of(context).state.extra`. Assume it will provide the correct number of items of the correct type. Assume the paths will be valid and accessible.
