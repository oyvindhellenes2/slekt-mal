VERKTOY := $(CURDIR)/../verktøy
GO := go run -C "$(VERKTOY)" .

.PHONY: kontroll bygg pdf nett opne
kontroll: ; $(GO) kontroll "$(CURDIR)"
bygg:     ; $(GO) bygg "$(CURDIR)"
pdf:      ; $(GO) pdf "$(CURDIR)"
nett:     ; $(GO) nett "$(CURDIR)"
opne: bygg ; open eksport/index.html
