SERVICE_NAME=hello-world-printer
DOCKER_IMG_NAME=$(SERVICE_NAME)

.PHONY: deps run test test_verbose lint docker_build docker_run docker_stop docker_start docker_remove
.DEFAULT_GOAL := test

deps:
	pip install -r requirements.txt
	pip install -r test_requirements.txt

run:
	python main.py

test:
	PYTHONPATH=. pytest

test_verbose:
	PYTHONPATH=. pytest --verbose -s

lint:
	flake8 hello_world test

docker_build:
	sudo docker build -t $(DOCKER_IMG_NAME) .

docker_run: docker_build
	sudo docker run --name $(SERVICE_NAME)-dev -p 5000:5000 -d $(DOCKER_IMG_NAME)

docker_stop:
	sudo docker stop $(SERVICE_NAME)-dev

docker_start:
	sudo docker start $(SERVICE_NAME)-dev

docker_remove:
	sudo docker rm $(SERVICE_NAME)-dev
