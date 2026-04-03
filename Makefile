PYTHON = python
DIST_DIR = dist

.PHONY: clean
clean:
	rm -rf build/
	rm -rf $(DIST_DIR)/
	rm -rf *.egg-info
	rm -rf .pytest_cache
	find . -name "__pycache__" -exec rm -rf {} +

.PHONY: build
build: clean
	$(PYTHON) -m build

.PHONY: check
check:
	$(PYTHON) -m twine check $(DIST_DIR)/*

.PHONY: upload
upload:
	$(PYTHON) -m twine upload $(DIST_DIR)/*

.PHONY: upload-test
upload-test:
	$(PYTHON) -m twine upload --repository testpypi $(DIST_DIR)/*

.PHONY: release
release: build check upload
