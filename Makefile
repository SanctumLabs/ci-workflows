ROOT_DIR:=$(shell dirname $(realpath $(lastword $(MAKEFILE_LIST))))

include $(ROOT_DIR)/.make/common.mk

include $(ROOT_DIR)/.make/test.mk
