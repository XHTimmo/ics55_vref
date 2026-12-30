TOP := ics55_vref
ANALOGLIB ?= ../ics55_analoglib
-include local.mk
include $(ANALOGLIB)/ref.mk
