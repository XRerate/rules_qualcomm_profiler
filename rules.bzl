""" Bazel rules for Qualcomm Profiler """

def _get_envvar_or_fail(ctx, name):
    value = ctx.os.environ.get(name, None)
    if not value:
        fail("The environment variable '{}' must be set.".format(name))

    return value

def _qprof_repo_impl(ctx):
    """ Install Qualcomm Profiler """

    qprof_home = _get_envvar_or_fail(ctx, "QPROF_HOME")

    ctx.template(
        "BUILD",
        ctx.attr._build_template,
        {
            "{QPROF_HOME}": qprof_home,
        },
        executable = False,
    )

    if not qprof_home.endswith("/"):
        qprof_home = qprof_home + "/"

    target_dirs = ["include", "target-la"]
    for p in ctx.path(qprof_home).readdir():
        if p.basename not in target_dirs:
            continue
        
        repo_relative_path = str(p).replace(qprof_home, "")
        ctx.symlink(p, repo_relative_path)

qprof_repository = repository_rule(
    attrs = {
        "_build_template": attr.label(default = ":BUILD.tpl", allow_single_file = True),
    },
    implementation = _qprof_repo_impl,
)
