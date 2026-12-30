TOP := ics55_vref
ANALOGLIB ?= ../ics55_ecos_analoglib
-include local.mk
include $(ANALOGLIB)/ref.mk
