#!/bin/bash

run_setup_hook() {
    # Run setup hook if SETUP_HOOK_URL is set
    if [[ -n "$SETUP_HOOK_URL" ]]; then
        echo "Fetching setup hook..."
        wget -O /tmp/setup_hook "$SETUP_HOOK_URL"
        if [[ $? -ne 0 ]]; then
            echo "Fail to fetch setup hook, skipping"
            return
        fi
        chmod +x /tmp/setup_hook
        if [[ -n "$SETUP_HOOK_SOURCE_SYNC" ]]; then
            echo "Running setup hook synchronously with source"
            source /tmp/setup_hook
        else
            echo "Running setup hook asynchronously"
            /tmp/setup_hook &
        fi
        # Clean setup hook env since we are finished
        unset SETUP_HOOK_URL
        unset SETUP_HOOK_SOURCE_SYNC
    fi
}

run_setup_hook

if [[ -n "$LLAMA_SWAP_CONFIG_URL" ]]; then
    wget -O /llama-swap/fetched-config.yaml "$LLAMA_SWAP_CONFIG_URL"
    unset LLAMA_SWAP_CONFIG_URL
fi

llama-swap -config /llama-swap/config.yaml -listen :9999 -watch-config

