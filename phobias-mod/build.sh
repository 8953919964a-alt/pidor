#!/usr/bin/env bash
# Build phobias-1.21.4.jar (Fabric, Minecraft 1.21.4)
#
# Toolchain (assembled in /tmp, see notes below):
#   - Java 21 runtime from PyPI wheel jdk4py 21.0.8.2 (no javac!)
#   - Eclipse ECJ 3.38.0 compiler jar (from codr7/humr on GitHub)
#   - mc-1.21.4-yarn.jar: official server jar remapped obf->yarn with remap.py
#     using Fabric yarn mappings + intermediary tiny (codeload tarballs)
#   - /tmp/mc/libs/*.jar: libraries bundled inside the official server jar
# Compile-only stubs live in src/stubs (Fabric Loader API, client classes and
# Mixin annotations) and are NOT packaged into the mod jar.
set -e
cd "$(dirname "$0")"

JAVA=/tmp/toolchain/jdk4py/jdk4py/java-runtime/bin/java
ECJ=/tmp/toolchain/humr-main/lib/jetty-home-12.0.16/lib/ee10-apache-jsp/org.eclipse.jdt.ecj-3.38.0.jar
REMAP=/tmp/toolchain/remap.py
YARNJAR=/tmp/toolchain/mc-1.21.4-yarn.jar
CP="$YARNJAR:$(ls /tmp/mc/libs/*.jar | paste -sd: -)"

rm -rf build/classes-yarn build/stage build/phobias-yarn.jar build/phobias-1.21.4.jar
mkdir -p build/classes-yarn build/stage

find src/main/java src/stubs -name '*.java' > build/sources.txt
"$JAVA" -jar "$ECJ" -21 -proc:none -encoding UTF-8 -cp "$CP" -d build/classes-yarn @build/sources.txt

# stage: only mod classes (exclude compile-only stubs under net/ and org/) + resources
cp -r build/classes-yarn/phobias build/stage/
cp src/main/resources/* build/stage/

python3 - <<'PY'
import os, zipfile
with zipfile.ZipFile('build/phobias-yarn.jar', 'w', zipfile.ZIP_DEFLATED) as z:
    for root, dirs, files in os.walk('build/stage'):
        for f in files:
            full = os.path.join(root, f)
            arc = os.path.relpath(full, 'build/stage')
            z.write(full, arc)
print('staged jar written')
PY

# yarn -> intermediary (runtime namespace of Fabric Loader)
python3 "$REMAP" yarn2inter build/phobias-yarn.jar build/phobias-1.21.4.jar
cp build/phobias-1.21.4.jar ../phobias-1.21.4.jar
ls -lh build/phobias-1.21.4.jar
