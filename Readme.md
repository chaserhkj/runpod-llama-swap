# Runpod pod image and worker image for llama-swap

Pod image and worker image build files to run [llama-swap](https://github.com/mostlygeek/llama-swap) on runpod as a pod or
a worker such that multiple different LLMs could be served from the same pod/serverless endpoint.

This also features a set of inference engines (llama.cpp/vLLM) that are of newer versions such that newer model architectures
could be run.