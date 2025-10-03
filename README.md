# GCP Artifact Registry – Python Internal Packages (Demo)

Este repositório contém o **código de exemplo** do post: publicar uma biblioteca Python em um repositório privado do **Artifact Registry** e consumi‑la em **Cloud Functions (Gen 2)** e **Cloud Run** via **Cloud Build**.

## Terraform

Para o Terraform, essas são as variáveis esperadas:

* project_id: nome do projeto GCP
* location = região onde os recursos serão criados (Ex: us-central1)
* py_repo_name = nome do seu repositório Python privado
* docker_repo_name = nome do seru repositório Docker para o container do Cloud Run
* terraform_bucket = nome de um bucket no seu ambiente para deploy da Cloud Function

## Autenticação

Para poder publicar e atualizar a biblioteca privada, sempre execute o comando
`poetry config http-basic.gcp-artifacts oauth2accesstoken $(gcloud auth print-access-token)`
para que seja gerado um token de autenticação para o GCP. Embora temporário, é o método mais seguro
para conectar com a base privada.

### Autores

* [Lucas Rosa](https://www.linkedin.com/in/lucas-sio-rosa/)

### Licença

MIT
