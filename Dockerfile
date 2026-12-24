FROM amazonlinux:2023
RUN dnf install -y java-21-amazon-corretto-devel ant git ca-certificates && dnf clean all
WORKDIR /workspace
COPY . /workspace
# Build example: replace with a real application entrypoint for deployments.
CMD ["/bin/sh", "-c", "java -version && ant -version"]
