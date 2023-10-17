#!/bin/bash

echo "Cleanup :"
if [ -d "./build" ]; then
  echo "Deleting ./build/"
  rm -r "./build"
fi

if [ -d "./install" ]; then
  echo "Deleting ./install/"
  rm -r "./install"
fi