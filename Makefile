PREFIX ?= /usr/local
DESTDIR ?=

BINDIR = $(DESTDIR)$(PREFIX)/bin
MANDIR = $(DESTDIR)$(PREFIX)/share/man/man1
BASH_COMPLETIONDIR = $(DESTDIR)$(PREFIX)/share/bash-completion/completions
ZSH_COMPLETIONDIR = $(DESTDIR)$(PREFIX)/share/zsh/site-functions

install:
	install -Dm755 monitorctl $(BINDIR)/monitorctl
	install -Dm644 monitorctl.1 $(MANDIR)/monitorctl.1
	install -Dm644 completions/bash/monitorctl $(BASH_COMPLETIONDIR)/monitorctl
	install -Dm644 completions/zsh/_monitorctl $(ZSH_COMPLETIONDIR)/_monitorctl

uninstall:
	rm -f $(BINDIR)/monitorctl
	rm -f $(MANDIR)/monitorctl.1
	rm -f $(BASH_COMPLETIONDIR)/monitorctl
	rm -f $(ZSH_COMPLETIONDIR)/_monitorctl

.PHONY: install uninstall
