SNAPSHOT_DATE ?= $(shell date -u +%Y-%m-%d)

.PHONY: verify update update-full web-data web-build web-dev

verify:
	lake build
	python3 tools/audit.py --ci
	cd web && npm run check && npm run build

web-data:
	python3 tools/build_web_data.py --snapshot-date $(SNAPSHOT_DATE)

web-build: web-data
	cd web && npm run check && npm run build

web-dev:
	cd web && npm run dev

update:
	python3 tools/sync_slovlex.py --mode fast --snapshot-date $(SNAPSHOT_DATE)
	python3 tools/generate_lean.py --shard-size 40
	lake build
	python3 tools/audit.py
	python3 tools/build_web_data.py --snapshot-date $(SNAPSHOT_DATE)
	cd web && npm run check && npm run build

update-full:
	python3 tools/sync_slovlex.py --mode full --snapshot-date $(SNAPSHOT_DATE)
	python3 tools/generate_lean.py --shard-size 40
	lake build
	python3 tools/audit.py
	python3 tools/build_web_data.py --snapshot-date $(SNAPSHOT_DATE)
	cd web && npm run check && npm run build
