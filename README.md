# GCP Artifact Registry – Python Internal Packages (Demo)

Este repositório contém o **código de exemplo** do post: publicar uma biblioteca Python em um repositório privado do **Artifact Registry** e consumi‑la em **Cloud Functions (Gen 2)** e **Cloud Run** via **Cloud Build**.

> **Avisos rápidos**
> - Para a infraestrutura (Terraform), defina `project_id` em um arquivo `terraform.tfvars` no diretório `infra/`. Outras variáveis como `location` e `py_repo_name` têm valores padrão.
> - Para Cloud Functions e Cloud Run, substitua os placeholders nos arquivos de configuração: `PROJECT_ID`, `LOCATION`, `PY_REPO` e `IMAGE_REPO`.
> - Não commit credenciais. Use ADC (Application Default Credentials) e contas de serviço.
> - Para upload da biblioteca, usamos `poetry build` + `twine upload`.
> - Para Cloud Run, o download do pacote privado acontece **no Cloud Build** (baixamos para `wheelhouse/` e instalamos offline no Docker build).

## Estrutura

```text
lib/                      # biblioteca Python publicada no Artifact Registry
  ├─ src/org_internal/    # código da lib (ex.: org_internal.greeter)
  └─ pyproject.toml
cloud-functions/          # função HTTP (Gen 2) consumindo a lib interna
  ├─ main.py
  └─ requirements.txt
cloud-run/                # serviço FastAPI no Cloud Run consumindo a lib
  ├─ app/main.py
  ├─ Dockerfile
  └─ cloudbuild/cloudbuild.yaml
infra/                    # Código Terraform e scripts para a infraestrutura
  ├─ main.tf
  ├─ variables.tf
  ├─ outputs.tf
  ├─ versions.tf
  └─ publish_with_twine.sh
```

## Pré‑requisitos

- **gcloud CLI** autenticado no projeto (`gcloud config set project PROJECT_ID`).
- **Python 3.11+** e **Poetry 1.6+**.
- **Twine** para upload (`pip install twine`).

## Passo 1 — Criar repositório Python no Artifact Registry

```bash
LOCATION=southamerica-east1
PROJECT_ID=<seu-projeto>
PY_REPO=python-internal

gcloud services enable artifactregistry.googleapis.com

gcloud artifacts repositories create ${PY_REPO}       --repository-format=python       --location=${LOCATION}       --description="Private PyPI for internal packages"
```

## Passo 2 — Build & Publish da biblioteca

Dentro de `lib/`:

```bash
cd lib
# constrói wheel/sdist via Poetry
poetry build

# publica com Twine usando token do gcloud (sem salvar segredos)
export LOCATION=southamerica-east1
export PROJECT_ID=<seu-projeto>
export PY_REPO=python-internal
export REPO_URL="https://${LOCATION}-python.pkg.dev/${PROJECT_ID}/${PY_REPO}/"

python -m twine upload       --repository-url "${REPO_URL}"       -u oauth2accesstoken       -p "$(gcloud auth print-access-token)"       dist/*
```

## Passo 3 — Cloud Functions (Gen 2) usando a lib privada

Edite `cloud-functions/requirements.txt` substituindo `PROJECT_ID`/`PY_REPO`/`LOCATION`.
Em seguida:

```bash
cd cloud-functions
gcloud functions deploy hello-internal       --gen2       --runtime=python312       --region=${LOCATION}       --entry-point=hello       --trigger-http       --allow-unauthenticated
```

## Passo 4 — Cloud Run com Cloud Build (instalação offline da lib)

No diretório `cloud-run/cloudbuild/` atualize as variáveis de substituição ao disparar o build:

```bash
gcloud builds submit ../..       --config cloud-run/cloudbuild/cloudbuild.yaml       --substitutions=_PY_REPO=python-internal,_PKG_NAME=org-internal-utils,LOCATION=${LOCATION},PROJECT_ID=${PROJECT_ID},_IMAGE_REPO=cr-repo,_SERVICE_NAME=ar-demo
```

O pipeline baixa o wheel para `wheelhouse/` autenticando com o **keyring do Artifact Registry** e, depois, o Dockerfile instala o pacote offline durante o build de imagem.

---

### Licença

MIT
