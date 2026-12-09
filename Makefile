DISTRO ?= ubuntu
IMAGE ?= $(DISTRO)-stress
DOCKER_USER ?= 
REMOTE_TAG ?= $(DOCKER_USER)/$(IMAGE):latest

.PHONY: build exec tag push build-all push-all

build:
	docker build -f Dockerfile.$(DISTRO) -t $(IMAGE) .

exec:
	docker run -it --rm -u root $(IMAGE) bash

tag:
	docker tag $(IMAGE) $(REMOTE_TAG)

push: tag
	docker push $(REMOTE_TAG)

build-all:
	$(MAKE) build DISTRO=ubuntu
	$(MAKE) build DISTRO=debian
	$(MAKE) build DISTRO=alpine

push-all:
	$(MAKE) push DISTRO=ubuntu
	$(MAKE) push DISTRO=debian
	$(MAKE) push DISTRO=alpine
