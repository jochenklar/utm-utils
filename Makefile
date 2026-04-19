SHELL := bash

ISO_PATH := ~/data/iso/cloud-init.iso

.PHONY: build clean

build: clean
	hdiutil makehybrid -o $(ISO_PATH) -hfs -joliet -iso -default-volume-name cidata ./cloud-init/

clean:
	rm -f $(ISO_PATH)
