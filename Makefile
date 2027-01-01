PREFIX ?= /usr
DESTDIR ?=

.PHONY: build install

build:
	go build -trimpath -o brief-table .

install: build
	install -Dm755 brief-table "$(DESTDIR)$(PREFIX)/bin/brief-table"
