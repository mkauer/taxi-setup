#!/bin/sh

if [ `ps ux | grep -v grep | grep -E "field_hub|dump_hist" | wc -l` -gt 0 ]; then
    echo "killing field_hub"
    ps ux | grep -v grep | grep -E "field_hub|dump_hist" | awk '{printf("%d ",$2)}' | xargs kill -s 9
else echo "nothing to kill ;)"
fi
