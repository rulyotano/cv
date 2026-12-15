TYPST_VERSION := 0.15.1

# Private values used by `secret("...")` in the templates. These are fake ones;
# override them with: SECRETS='emailraul=...;phoneraul=...' make compile
SECRETS ?= emailraul=fake@email.com;phoneraul=00-00-000;emailrachel=fake-rachel@email.com;phonerachel=00-00-000
export SECRETS

templates := $(basename $(notdir $(wildcard templates/*.typ)))

.PHONY: all pdf compile compile-rachel-es

# Build every CV
all:
	@for template in $(templates); do $(MAKE) pdf TEMPLATE="$$template" || exit 1; done

# Build one CV: make pdf TEMPLATE=Raul-Otano.en
#
# Sources go in through stdin and the PDF comes out through stdout. A bind mount
# would be simpler, but some Docker VMs on macOS serve stale files through it, so
# recent edits could be missing from the PDF.
# `$$SECRETS` is expanded inside the container, so the real values are not logged.
pdf:
	@test -n "$(TEMPLATE)" || { echo "Usage: make pdf TEMPLATE=<name without .typ>"; exit 1; }
	mkdir -p out
	COPYFILE_DISABLE=1 tar -cf - fonts lib templates | \
		docker run --rm -i -e SECRETS --entrypoint sh ghcr.io/typst/typst:$(TYPST_VERSION) -c ' \
			mkdir /tmp/cv && cd /tmp/cv && tar -xf - && \
			typst compile --root . --font-path fonts --ignore-system-fonts \
				--input secrets="$$SECRETS" "templates/$(TEMPLATE).typ" - \
		' > "out/$(TEMPLATE).tmp" && mv "out/$(TEMPLATE).tmp" "out/$(TEMPLATE).pdf"

compile:
	$(MAKE) pdf TEMPLATE=Raul-Otano.en

compile-rachel-es:
	$(MAKE) pdf TEMPLATE=Rachel-bolufe.es
