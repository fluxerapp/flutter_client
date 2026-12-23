#!/usr/bin/env bash
# Run Flutter tests with the installed Linux Canary's native libraries.
# Run flutter pub get and generate Dart sources before using this helper.
set -euo pipefail

cd "$(dirname "$0")/../.."
flutter_root=${FLUTTER_ROOT:-"$HOME/.cache/oxygen-dev/flutter"}
bundle="$(flatpak info --user --show-location com.fluxer.oxygen.canary)/files/oxygen"
mkdir -p build/local
stage=$(mktemp -d "$PWD/build/local/tests.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT

# Reuse the resolved package graph. Replace build hooks only in this test
# project so neither the checkout nor shared pub cache needs native tools.
python3 - "$stage" "$bundle" <<'PY'
import json
from pathlib import Path
import shutil
import sys
from urllib.parse import unquote, urljoin, urlparse

stage, bundle = map(Path, sys.argv[1:])
config = Path('.dart_tool/package_config.json').resolve()
if not config.is_file():
    sys.exit('Run flutter pub get first.')
graph = json.loads(config.read_text())
manifest = bundle / 'data/flutter_assets/NativeAssetsManifest.json'
assets = json.loads(manifest.read_text())['native-assets']['linux_x64']
libraries = {}
for key, (mode, filename) in assets.items():
    package, name = key.removeprefix('package:').split('/', 1)
    library = bundle / 'lib' / filename
    if mode != 'absolute' or not library.is_file():
        sys.exit(f'Missing or unsupported native library for {key}.')
    libraries.setdefault(package, {})[name] = library.as_uri()

hook = """import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';

void main(List<String> args) async {
  await build(args, (input, output) async {
    if (!input.config.buildCodeAssets) return;
    const libraries = <String, String>LIBRARIES;
    for (final entry in libraries.entries) {
      output.assets.code.add(CodeAsset(
        package: input.packageName,
        name: entry.key,
        linkMode: DynamicLoadingBundled(),
        file: Uri.parse(entry.value),
      ));
    }
  });
}
"""

for entry in graph['packages']:
    package = entry['name']
    uri = urljoin(config.as_uri(), entry['rootUri'])
    source = Path(unquote(urlparse(uri).path))
    entry['rootUri'] = uri
    if not (source / 'hook').is_dir():
        continue
    dest = stage if source == Path.cwd() else stage / 'packages' / package
    dest.mkdir(parents=True, exist_ok=True)
    entry['rootUri'] = dest.as_uri()
    shutil.copyfile(source / 'pubspec.yaml', dest / 'pubspec.yaml')
    (dest / 'lib').symlink_to(source / 'lib')
    if package in libraries:
        (dest / 'hook').mkdir()
        values = json.dumps(libraries.pop(package)).replace('$', r'\$')
        (dest / 'hook/build.dart').write_text(hook.replace('LIBRARIES', values))

if libraries:
    sys.exit(f'Canary native packages missing from checkout: {list(libraries)}')
for path in ['assets', 'linux', 'test']:
    (stage / path).symlink_to(Path.cwd() / path)
(stage / '.dart_tool').mkdir()
for path in ['dart_test.yaml', 'pubspec.lock', '.dart_tool/package_graph.json']:
    shutil.copyfile(path, stage / path)
(stage / '.dart_tool/package_config.json').write_text(json.dumps(graph))
PY

cd "$stage"
"$flutter_root/bin/flutter" test --no-pub "$@"
