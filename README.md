# mise-shared-tasks

Shared [mise](https://mise.jdx.dev) release tasks for the repaint.io projects.

- `github-release [mode]`: tags a release with semverbot, publishes it to Maven
  Central, then (after confirmation) pushes the release branch and tag and
  creates the GitHub release with JReleaser.
- `release [mode]`: the Maven Central half, run only via `github-release`.

The tasks work with bld projects (a `./bld` wrapper) and Maven projects (a
`pom.xml`), in jujutsu checkouts (a `.jj` directory) or plain git ones.

## Use

In a project's `mise.toml`:

```toml
[vars]
release_branch = "main"

[task_config]
includes = ["git::https://github.com/repaint-io/mise-shared-tasks.git//tasks?ref=main"]
```

mise caches the clone; run `mise cache clear` to pick up new commits on `main`.
