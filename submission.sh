#!/bin/bash

# Test 1: Valid config — all services and dependencies present
RESULT=$(python3 solution.py "{'version': '3', 'services': {'web': {'depends_on': ['db']}, 'db': {}}}")
if [ "$RESULT" = "Valid" ]; then
  echo "CHECK:valid_config:PASS"
else
  echo "CHECK:valid_config:FAIL:expected Valid, got $RESULT"
fi

# Test 2: Missing version key
RESULT=$(python3 solution.py "{'services': {'web': {}}}")
if [ "$RESULT" = "Missing version" ]; then
  echo "CHECK:missing_version:PASS"
else
  echo "CHECK:missing_version:FAIL:expected Missing version, got $RESULT"
fi

# Test 3: Missing services key
RESULT=$(python3 solution.py "{'version': '3'}")
if [ "$RESULT" = "Missing services" ]; then
  echo "CHECK:missing_services:PASS"
else
  echo "CHECK:missing_services:FAIL:expected Missing services, got $RESULT"
fi

# Test 4: Missing dependency — redis not defined as a service
RESULT=$(python3 solution.py "{'version': '3', 'services': {'web': {'depends_on': ['redis']}}}")
if [ "$RESULT" = "Missing dependency: redis" ]; then
  echo "CHECK:missing_dependency:PASS"
else
  echo "CHECK:missing_dependency:FAIL:expected Missing dependency: redis, got $RESULT"
fi

# Test 5: Multiple services, no depends_on — should be valid
RESULT=$(python3 solution.py "{'version': '3.8', 'services': {'api': {}, 'worker': {}, 'db': {}}}")
if [ "$RESULT" = "Valid" ]; then
  echo "CHECK:no_depends_on:PASS"
else
  echo "CHECK:no_depends_on:FAIL:expected Valid, got $RESULT"
fi
