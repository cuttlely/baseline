# Web interface

Set `ENABLE_WEB=true` or run **Web UI** manually. The workflow looks for a root `package.json`. Each job uses Node 24, installs with `npm ci` when `package-lock.json` or `npm-shrinkwrap.json` exists and falls back to `npm install`. Commit a lockfile and adjust the install steps together if you use a different package manager.

| Input | Check |
| --- | --- |
| `package.json` | Run available `lint`, `test` and `build` scripts in CI mode |
| `playwright.config.*` | Install browsers and system dependencies, then run the local Playwright suite |
| `a11y` script | Run `npm run a11y`. Include axe-core assertions and fail on violations |
| `a11y.json` without a script | Install `@axe-core/cli` as a development dependency. Set `{"urls":["https://example.org/"]}` to reachable test pages you control. The CLI exits on violations |
| `.lighthouserc*` or `lighthouserc*` | Build, collect and assert Lighthouse budgets. Keep reports in Actions artifacts |

For local test servers use Playwright's `webServer` option, a self-contained `a11y` script and Lighthouse's static directory or server settings. Use synthetic data. Keep authentication tokens and private screenshots out of reports.

Check loading, empty, error and success states at narrow and wide sizes. Pair automated findings with the [manual UX review](ux.md).
