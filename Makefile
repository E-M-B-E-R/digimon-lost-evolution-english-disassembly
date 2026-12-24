ROM     ?= Digimon Story - Lost Evolution Patched.nds
PY      ?= .venv/bin/python
OUT     := build/rebuilt.nds

.PHONY: all setup extract asm verify rom check clean pak
all: extract asm verify rom check

setup:
	python3 -m venv .venv && .venv/bin/pip install -q capstone

extract:
	python3 tools/nds.py extract "$(ROM)" extracted

asm: extract
	$(PY) tools/disasm.py extracted asm

verify:
	$(PY) tools/verify_asm.py extracted asm

# Unpack every PAK archive (LZSS) into extracted/pak/<name>/NNNN.<ext>
pak:
	python3 tools/pak.py extract-all extracted/data extracted/pak

# Rebuild the ROM from the extracted components and compare with the original
rom:
	@mkdir -p build
	python3 tools/nds.py build extracted $(OUT)

check: rom
	@echo "$$(cat rom.sha1)  $(OUT)" | sha1sum -c -

clean:
	rm -rf build
