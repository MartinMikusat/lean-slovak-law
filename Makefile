SNAPSHOT_DATE ?= $(shell date -u +%Y-%m-%d)
LAKE_JOBS ?= 2

.PHONY: verify update update-full plain-cross web-data web-build web-dev

verify:
	python3 tools/build_lean.py --jobs $(LAKE_JOBS) --cross-jobs 1
	python3 tools/audit.py --ci
	cd web && bun run check && bun run build

web-data:
	python3 tools/build_web_data.py --snapshot-date $(SNAPSHOT_DATE)

web-build: web-data
	cd web && bun run check && bun run build

web-dev:
	cd web && bun run dev

update:
	python3 tools/sync_slovlex.py --mode fast --snapshot-date $(SNAPSHOT_DATE)
	python3 tools/generate_lean.py --shard-size 40
	python3 tools/generate_plain_cross.py
	python3 tools/generate_verify_faults.py
	python3 tools/generate_verify_plain_cross.py
	python3 tools/generate_verify_cross_top.py
	python3 tools/generate_verify_plain_internal_top.py
	python3 tools/generate_verify_external_faults.py
	python3 tools/generate_verify_gaps.py
	python3 tools/precision_audit.py
	python3 tools/build_lean.py --jobs $(LAKE_JOBS) --cross-jobs 1
	python3 tools/audit.py
	python3 tools/build_web_data.py --snapshot-date $(SNAPSHOT_DATE)
	cd web && bun run check && bun run build

update-full:
	python3 tools/sync_slovlex.py --mode full --snapshot-date $(SNAPSHOT_DATE)
	python3 tools/generate_lean.py --shard-size 40
	python3 tools/generate_plain_cross.py
	python3 tools/generate_verify_faults.py
	python3 tools/generate_verify_plain_cross.py
	python3 tools/generate_verify_cross_top.py
	python3 tools/generate_verify_plain_internal_top.py
	python3 tools/generate_verify_external_faults.py
	python3 tools/generate_verify_gaps.py
	python3 tools/precision_audit.py
	python3 tools/build_lean.py --jobs $(LAKE_JOBS) --cross-jobs 1
	python3 tools/audit.py
	python3 tools/build_web_data.py --snapshot-date $(SNAPSHOT_DATE)
	cd web && bun run check && bun run build

plain-cross:
	python3 tools/generate_plain_cross.py && python3 tools/generate_verify_faults.py
