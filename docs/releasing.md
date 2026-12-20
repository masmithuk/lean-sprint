# Releasing

| What | When |
|---|---|
| Each PR | One line under `## Unreleased` in CHANGELOG.md. No version change |
| Patch (0.1.x) | Fixes only |
| Minor (0.x.0) | A milestone or role's skills complete |
| Major (x.0.0) | 1.0.0 when all role skills, `scripts/usage` and the eval runner are done. After that, any public-interface break |

Steps, on the owner's go-ahead:

| Who | Does |
|---|---|
| Orchestrator session | Bump the version in `plugin/.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` (keep them equal); move Unreleased under the new version; push to main |
| Owner (sessions can't) | GitHub → Releases → new tag `vX.Y.Z` on main; paste the changelog section; publish | Users update with `/plugin marketplace update`.
