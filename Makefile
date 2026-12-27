CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4726-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4726 demo
grafico:
	./bin/ara4726 grafico assets/grafico.svg
serve:
	./bin/ara4726 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4726 demo
	./bin/ara4726 grafico /tmp/ara4726-grafico.svg
	diff assets/grafico.svg /tmp/ara4726-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4726-bin
clean:
	rm -f bin/ara4726-bin
