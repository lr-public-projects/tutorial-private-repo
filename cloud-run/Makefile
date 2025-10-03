FUNCTION_NAME := cloud-run
FUNCTION_FOLDER := $(subst -,_,$(FUNCTION_NAME))
PROJECT_ID ?= drrs-gcp
REGION := us-central1


clean:
	rm -rf __pycache__
	rm -rf .pytest_cache
	rm -rf ./__pycache__
	rm -f *.zip

requirements:
	poetry export --without-hashes --output ./$(FUNCTION_FOLDER)/requirements.txt

package:
	@echo "Submitting build to Google Cloud Build..."
	gcloud builds submit . \
		--project=${PROJECT_ID} \
		--config=cloudbuild.yaml \
		--region=${REGION} \
		--gcs-log-dir=gs://drrs-gcp-terraform-state

publish: clean requirements package
