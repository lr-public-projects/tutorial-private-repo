ARTIFACT_REPO := gcp-artifacts
REGION := us-central1

publish:
	@echo 'before, run poetry config http-basic.${ARTIFACT_REPO} oauth2accesstoken $$(gcloud auth print-access-token)'
	poetry publish --build --repository ${ARTIFACT_REPO}
