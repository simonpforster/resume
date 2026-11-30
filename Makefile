SRC := simon-forster-cv.md
PDF := simon-forster-cv.pdf

.PHONY: all lint build clean

all: lint build

$(PDF): $(SRC)
	pandoc $< -o $@ -V geometry:margin=2cm -V pagestyle=empty

build: $(PDF)
	@echo "Built $(PDF)"

lint:
	markdownlint-cli2 "**/*.md"
	yamllint --strict .github/workflows/
	lychee $(SRC)

clean:
	rm -f $(PDF)
