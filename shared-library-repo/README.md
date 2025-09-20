# org-internal-utils

Biblioteca de exemplo publicada no **Artifact Registry** (Python).

## Uso local

```python
from org_internal.greeter import greet
print(greet("Lucas"))
# -> "Olá, Lucas! Bem-vindo ao repo interno."
```

## Build & Publish

```bash
poetry build
pip install --upgrade keyring keyrings.google-artifactregistry-auth twine
gcloud auth application-default login
python -m twine upload \
  --repository-url "${REPO_URL}" \
  dist/*
```
