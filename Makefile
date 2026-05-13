IMAGE       ?= localhost/xmms2:latest
QUADLET_DIR ?= $(HOME)/.config/containers/systemd
PODMAN      ?= podman
SYSTEMCTL   ?= systemctl --user

QUADLET_FILES = xmms2.container xmms2.volume

.PHONY: all build install uninstall reload clean

all: build install

build:
	$(PODMAN) build -t $(IMAGE) .

install: $(addprefix $(QUADLET_DIR)/,$(QUADLET_FILES)) reload

$(QUADLET_DIR)/%: % | $(QUADLET_DIR)
	install -m 0644 $< $@

$(QUADLET_DIR):
	mkdir -p $@

reload:
	$(SYSTEMCTL) daemon-reload

uninstall:
	rm -f $(addprefix $(QUADLET_DIR)/,$(QUADLET_FILES))
	$(SYSTEMCTL) daemon-reload

clean:
	-$(PODMAN) image rm $(IMAGE)
