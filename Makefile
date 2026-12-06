.PHONY: *
all: *

init:
	mkdir -p out/
osawi: init
	typst compile --font-path vendor/fonts/  osawi/osawi.typ    out/osawi.pdf
	python3 scripts/set_pdf_page_layout.py out/osawi.pdf
kemeka: init
	typst compile --font-path vendor/fonts/  kemeka/kemeka.typ  out/kemeka.pdf
	python3 scripts/set_pdf_page_layout.py out/kemeka.pdf
wasona: init
	typst compile --font-path vendor/fonts/  wasona/wasona.typ  out/wasona.pdf
	python3 scripts/set_pdf_page_layout.py out/wasona.pdf
linku: init
	typst compile --font-path vendor/fonts/  linku/linku.typ    out/linku.pdf
	python3 scripts/set_pdf_page_layout.py out/linku.pdf
format:
	find . -type f -name '*.typ' -print0 | xargs -0 -r typstyle --inplace
