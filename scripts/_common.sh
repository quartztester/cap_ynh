#!/bin/bash

# Wait until cap answers 200 on /health (app AND redis healthy).
cap_wait_ready() {
    local cap_ready=""
    for i in $(seq 1 30); do
        if curl -s --max-time 3 "http://127.0.0.1:$port/health" | grep -q '"ok"'; then
            cap_ready=1
            break
        fi
        sleep 1
    done
    if [ -z "$cap_ready" ]; then
        journalctl --quiet --no-pager --lines=50 --unit="$app" >&2 || true
        ynh_die "cap did not become healthy on http://127.0.0.1:$port"
    fi
}
