#!/bin/bash
set -e

JAVA_SRC="src/main/java"
RESOURCES="src/main/resources"
OUT_DIR="out"
JAR="assignment-evaluator.jar"
MAIN_CLASS="com.evaluator.Main"

echo "Building Assignment Evaluator..."

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR/classes"

# Collect all Java sources
find "$JAVA_SRC" -name "*.java" > /tmp/ae_sources.txt

# Compile
javac --release 17 -d "$OUT_DIR/classes" @/tmp/ae_sources.txt

# Copy static resources onto classpath
cp -r "$RESOURCES/." "$OUT_DIR/classes/"

# Manifest
echo "Main-Class: $MAIN_CLASS" > "$OUT_DIR/MANIFEST.MF"

# Package
jar cfm "$JAR" "$OUT_DIR/MANIFEST.MF" -C "$OUT_DIR/classes" .

echo ""
echo "Build successful: $JAR"
echo "Run with: ./run.sh"
