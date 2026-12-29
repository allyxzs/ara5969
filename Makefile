CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5969-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5969 demo
grafico:
	./bin/ara5969 grafico assets/grafico.svg
serve:
	./bin/ara5969 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5969 demo
	./bin/ara5969 grafico /tmp/ara5969-grafico.svg
	diff assets/grafico.svg /tmp/ara5969-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5969-bin
clean:
	rm -f bin/ara5969-bin
