"""Repository definitions for non-module dependencies."""

load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

def _repos_impl(module_ctx):
    """Implementation of repos extension."""
    http_archive(
        name = "one_liner",
        integrity = "sha256-aXmSbjTL6gbVulVjEgWiM8e6bR+sH81EGCbxo/Bi2QI=",
        strip_prefix = "one-liner-main",
        url = "https://github.com/AllenNeuralDynamics/one-liner/archive/refs/heads/main.zip",
    )

repos = module_extension(
    implementation = _repos_impl,
)
