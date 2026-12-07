#!/bin/sh
# test.sh: check races.json and config.json of the name generator.
set -e
cd "$(dirname "$0")/.."
jq -e 'length > 0 and all(.[];
  (.color | test("^#[0-9a-f]{6}$"))
  and (.first | unique | length == 10)
  and (.last | unique | length == 10))' races.json >/dev/null
jq -e --slurpfile races races.json '.race as $race | $races[0] | has($race)' config.json >/dev/null
echo "tests passed"
