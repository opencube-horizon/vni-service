.PHONY: main.go

TAG ?= 1.3

all: main

main: src/main.go
	podman build \
		--tag vni_service_endpoint:$(TAG) \
		--build-arg VERSION="$(TAG)" \
		--build-arg TIMESTAMP="$$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
		--squash \
		.