# Application checks

Start with one representative behavior and a failing test. Add a deterministic dependency setup and update the Makefile so every target works on a fresh checkout. Keep tests isolated, set timeouts on external calls and use temporary data stores. Include a failure case and a recovery case for each critical operation.

## Backend matrix

Set `ENABLE_BACKEND=true` or run **Backend** manually. Each root manifest below adds one runner to the matrix. Multiple matches for one runtime produce a single job.

| Root file | Runtime |
| --- | --- |
| `package.json` | Node 24 |
| `pyproject.toml` or `requirements.txt` | Python 3.13 |
| `go.mod` | Go version from the module |
| `pom.xml` or `build.gradle*` | Temurin Java 21 |

Each job sets up its runtime and calls `make verify`. Add dependency installation to the contract or explicit setup steps. If a project needs several runtimes together, provision all of them in each job that needs them, including core CI and the release workflows.

## Before merge

Test a clean build and a failed build. Verify boundary inputs, authorization, compatibility with existing stored data and rollback. Record the commands and expected runtime configuration in the project README. Keep sensitive configuration in the secret store.
