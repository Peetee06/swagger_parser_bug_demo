# swagger_parser Import Path Bug Demo

Minimal reproduction of a swagger_parser bug where generated import paths don't match the actual file structure.

## Bug Description

When using OpenAPI tags with alphanumeric suffixes (e.g., `"Items - 2a3"`), swagger_parser generates inconsistent naming:

1. **Directory created**: `items_2a3/` (with underscores)
2. **Import in test_api_client.dart**: `items2a3/items2a3_client.dart` (without underscores) ❌
3. **Part directive in client**: `part 'items2a3_client.g.dart';` (without underscores) ❌

These mismatches cause:
- Import errors (can't find the file)
- Build_runner warnings about missing part directives

## Setup

```bash
# Clone/download this project
cd swagger_parser_bug_demo

# Install dependencies
dart pub get

# IMPORTANT: Remove the generated directory to see the bug from scratch
rm -rf lib/generated

# Generate the client
dart run swagger_parser

# Run build_runner to generate .g.dart files
dart run build_runner build
```

## Reproduce the Bug

1. Check the generated files:
   ```bash
   ls lib/generated/
   # Shows: items_2a3/ (with underscores)
   ```

2. Check the import in `lib/generated/test_api_client.dart`:
   ```dart
   import 'items2a3/items2a3_client.dart';  // WITHOUT underscores - wrong!
   ```

3. See the part directive issue in `lib/generated/items_2a3/items_2a3_client.dart`:
   ```dart
   part 'items2a3_client.g.dart';  // WITHOUT underscores - wrong!
   ```

4. Build_runner shows warnings:
   ```
   items_2a3_client.g.dart must be included as a part directive in the input library
   ```

## Expected Behavior

All paths and names should be consistent:
```dart
// In test_api_client.dart:
import 'items_2a3/items_2a3_client.dart';  // WITH underscores

// In items_2a3_client.dart:
part 'items_2a3_client.g.dart';  // WITH underscores
```

## Files

- `api.json` - OpenAPI spec with problematic tag `"Items - 2a3"`
- `pubspec.yaml` - swagger_parser configuration
- `build.yaml` - Build runner configuration