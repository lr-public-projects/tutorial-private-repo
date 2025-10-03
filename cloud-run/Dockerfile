FROM python:3.12-slim-bullseye

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV GOOGLE_FUNCTION_TARGET=hello
ENV PORT=8080
ENV PATH="/usr/local/lib/python3.12/site-packages/bin:$PATH"

WORKDIR /app

# Copy the virtual environment and the application source code from the builder stage
COPY deps /usr/local/lib/python3.12/site-packages
COPY cloud_run/ .

USER 33:33

# Run the functions-framework entrypoint
CMD exec functions-framework --target ${GOOGLE_FUNCTION_TARGET} --port ${PORT}
