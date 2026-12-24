.PHONY: build build-js build-py clean serve deploy fmt lint

build: build-js build-py

build-js:
	npm install
	npm run build

build-py:
	uv run python build.py

clean:
	rm -rf output static/dist

serve: build-py
	npx vite

deploy: build
	rsync -av output/ fmor.in:/data/fmor.in/htdocs

test:
	uv run pytest

fmt:
	uv run --only-group dev ruff format .
	uv run --only-group dev ruff check --fix .
	npm run fmt

lint:
	uv run --only-group dev ruff check .
	npm run lint

upgrade:
	uv sync -U
