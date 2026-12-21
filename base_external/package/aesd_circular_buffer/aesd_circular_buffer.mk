###############################################################
#
# aesd_circular_buffer
#
###############################################################
AESD_CIRCULAR_BUFFER_VERSION = origin/master
AESD_CIRCULAR_BUFFER_SITE = 'git@github.com:juhlj/aeld-assignment-7-juhlj'
AESD_CIRCULAR_BUFFER_SITE_METHOD = git
AESD_CIRCULAR_BUFFER_LICENSE = GPL-2.0
AESD_CIRCULAR_BUFFER_MODULE_SUBDIRS += aesd-char-driver/
AESD_CIRCULAR_BUFFER_MODULE_MAKE_OPTS = KVERSION=$(LINUX_VERSION_PROBED)
define AESD_CIRCULAR_BUFFER_BUILD_CMDS
	$(MAKE) $(TARGET_CONFIGURE_OPTS) $(@D)/aesd-char-driver/
endef
$(eval $(kernel-module))


define AESD_CIRCULAR_BUFFER_INSTALL_TARGET_CMDS
	$(INSTALL) -m 0755 $(@D)/aesd-char-driver/aesdchar_load $(TARGET_DIR)/bin/aesdchar_load 
	$(INSTALL) -m 0755 $(@D)/aesd-char-driver/aesdchar_unload $(TARGET_DIR)/bin/aesdchar_unload
endef
$(eval $(generic-package))
