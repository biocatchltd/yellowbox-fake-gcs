#!/bin/sh
set -e
coverage run --branch --context=blackbox --include="yellowbox_fake_gcs/*" -m pytest tests/blackbox "$@"
coverage html
coverage report -m
coverage xml
