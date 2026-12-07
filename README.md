# Name Generator

A page that gives a Dungeons & Dragons character a name: one first name and
one last name of its race.

| File | What it is |
|------|------------|
| `index.html` | The page |
| `races.json` | The color, 10 first names and 10 last names of each race |
| `config.json` | The race that the page shows first |
| `kustomization.yaml`, `deployment.yaml`, `service.yaml` | The Kubernetes manifests |
| `.github/workflows/deploy.yml` | The pipeline |

A push to the branch `live` deploys the page. The branch `main` holds the
start state of the page.

## Development

Before you run the tests, run the setup script to prepare the environment:

```shell
./scripts/setup.sh
```

Then run the tests:

```shell
./tests/test.sh
```
