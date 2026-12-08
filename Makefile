.PHONY: check install

check:
	sh bin/nova-therm selftest
	sh bin/nova-islc selftest
	sh bin/nova-helper selftest
	sh bin/nova-play selftest
	sh bin/nova-center selftest

PREFIX ?= /usr

install:
	install -d $(DESTDIR)$(PREFIX)/bin $(DESTDIR)$(PREFIX)/share/nova-center
	install -m 755 bin/nova-therm bin/nova-islc bin/nova-helper bin/nova-play bin/nova-center $(DESTDIR)$(PREFIX)/bin/
	install -m 644 catalog/x1502va.cat $(DESTDIR)$(PREFIX)/share/nova-center/x1502va.cat
