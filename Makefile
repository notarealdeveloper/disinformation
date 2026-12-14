PKG 	   := $(shell basename $(PWD))
PYTHON	   := python
PIP    	   := $(PYTHON) -m pip
PYTEST 	   := $(PYTHON) -m pytest -v

build:
	pip install build
	python -m build

install: clean build
	$(PIP) install .

develop:
	$(PIP) install -e .

check: with-pytest
	$(PYTEST) tests

uninstall:
	$(PIP) uninstall --yes $(PKG)

clean:
	@rm -rf build dist src/*.egg-info
	@find . -depth -type d -name __pycache__ -exec rm -rf '{}' ';'

push-test:
	pip install twine
	python -m twine upload --repository testpypi dist/*

pull-test:
	pip install -i https://test.pypi.org/simple/ $(PKG)

push-prod:
	pip install twine
	python -m twine upload dist/*

pull-prod:
	pip install $(PKG)

# helpers

with-%:
	@$(PYTHON) -c "import $*" 2>/dev/null || $(PIP) install $*



.PHONY: db
db: ; @cat -- README.md
