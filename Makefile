THESIS_DIR := HPI___Bachelor_and_Master_Thesis_Template__3_

.PHONY: thesis
thesis:
	cd $(THESIS_DIR) && tectonic -X compile thesis.tex --outdir ..
	@echo "wrote thesis.pdf"
