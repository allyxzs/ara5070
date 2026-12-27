CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5070-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5070 demo
grafico:
	./bin/ara5070 grafico assets/grafico.svg
serve:
	./bin/ara5070 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5070 demo
	./bin/ara5070 grafico /tmp/ara5070-grafico.svg
	diff assets/grafico.svg /tmp/ara5070-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5070-bin
clean:
	rm -f bin/ara5070-bin
