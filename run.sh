#!/bin/bash
JAR="assignment-evaluator.jar"

if [ ! -f "$JAR" ]; then
  echo "JAR not found — building first..."
  ./build.sh
fi

echo "Starting Assignment Evaluator..."
java -jar "$JAR"
