.PHONY: deps run test

deps:
	pip install -r requirements.txt
	pip install -r test_requirements.txt

run:
	python main.py

test:
	PYTHONPATH=. pytest
lint:
	flake8 hello_world test
