## Customize Makefile settings for nd
## 
## If you need to customize your Makefile, make
## changes here rather than in the main Makefile



# ----------------------------------------
# FMA mirror
# ----------------------------------------
# FMA 5.x names its terms http://purl.org/sig/ont/fma/fmaNNNN, but ND refers to them
# in the OBO form http://purl.obolibrary.org/obo/FMA_NNNN. Without renaming, the import
# step finds none of ND's FMA terms and fma_import.owl comes out empty.
#
# This rule downloads FMA and rewrites the term names using fma-prefix-mappings.tsv.
# FMA is about 200 MB, so the mirror is kept once built: delete mirror/fma.owl to
# download a newer release.

FMA_SOURCE = $(OBOBASE)/fma.owl

ifeq ($(MIR),true)
ifeq ($(IMP_LARGE),true)
$(MIRRORDIR)/fma.owl: fma-prefix-mappings.tsv | $(TMPDIR) $(MIRRORDIR)
	curl -L $(FMA_SOURCE) --create-dirs -o $(TMPDIR)/fma-download.owl --retry 4 --max-time 3600 && \
	$(ROBOT) rename -i $(TMPDIR)/fma-download.owl \
		--prefix-mappings fma-prefix-mappings.tsv -o $@
endif
endif
