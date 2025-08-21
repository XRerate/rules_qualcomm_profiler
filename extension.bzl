load(":rules.bzl", "qprof_repository")

def _qprof_repository_extension_impl(ctx):
    qprof_repository(
        name = "qprof",
    )

qprof_repository_extension = module_extension(
    implementation = _qprof_repository_extension_impl,
)
