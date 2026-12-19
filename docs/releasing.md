# Releasing

| What | When |
|---|---|
| Each PR | One line under `## Unreleased` in CHANGELOG.md. No version change |
| Patch (0.1.x) | Fixes only |
| Minor (0.x.0) | A milestone or role's skills complete |
| Major (x.0.0) | 1.0.0 when all role skills, `scripts/usage` and the eval runner are done. After that, any public-interface break |

Steps (orchestrator, on the owner's go-ahead): bump `plugin/.claude-plugin/plugin.json`; move Unreleased under the new version; tag `vX.Y.Z`; publish a GitHub release with the changelog section. Users update with `/plugin marketplace update`.
