# Makefile for auto-backup package

PACKAGE_NAME = auto-backup
VERSION = 1.0.0
PREFIX ?= /usr
BINDIR ?= $(PREFIX)/bin
DATADIR ?= $(PREFIX)/share/$(PACKAGE_NAME)
MANDIR ?= $(PREFIX)/share/man/man1
CONFDIR ?= /etc/$(PACKAGE_NAME)
DOCDIR ?= $(PREFIX)/share/doc/$(PACKAGE_NAME)

.PHONY: all install uninstall clean

all:
	@echo "Nothing to compile (shell script package)"
	@echo "Run 'make install' to install"

install:
	# Install executables (755 = rwxr-xr-x)
	install -d $(DESTDIR)$(BINDIR)
	install -m 755 src/auto-backup $(DESTDIR)$(BINDIR)/auto-backup

	# Install shared library (644 = rw-r--r--)
	install -d $(DESTDIR)$(DATADIR)
	install -m 644 src/auto-backup-lib.sh $(DESTDIR)$(DATADIR)/auto-backup-lib.sh

	# Install configuration (644 = rw-r--r--)
	install -d $(DESTDIR)$(CONFDIR)
	install -m 644 src/auto-backup.conf $(DESTDIR)$(CONFDIR)/auto-backup.conf

	# Install man pages (644 = rw-r--r--)
	install -d $(DESTDIR)$(MANDIR)
	install -m 644 man/auto-backup.1 $(DESTDIR)$(MANDIR)/auto-backup.1

	# Install documentation
	install -d $(DESTDIR)$(DOCDIR)
	install -m 644 README.md $(DESTDIR)$(DOCDIR)/ || true

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/auto-backup
	rm -rf $(DESTDIR)$(DATADIR)
	rm -rf $(DESTDIR)$(CONFDIR)
	rm -f $(DESTDIR)$(MANDIR)/auto-backup.1*
	rm -rf $(DESTDIR)$(DOCDIR)

clean:
	rm -rf build/
	@echo "Cleaned build directory"
