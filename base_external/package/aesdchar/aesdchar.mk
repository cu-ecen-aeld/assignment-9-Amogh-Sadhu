AESDCHAR_VERSION = 5eb77c44273a12b2e60a1a2e576f372e3fdcd309
AESDCHAR_SITE = git@github.com:cu-ecen-aeld/assignments-3-and-later-Amogh-Sadhu.git
AESDCHAR_SITE_METHOD = git

AESDCHAR_MODULE_SUBDIRS = aesd-char-driver
AESDCHAR_GIT_SUBMODULES = YES

$(eval $(kernel-module))
$(eval $(generic-package))

define AESDCHAR_INSTALL_TARGET_CMDS
	# Install the kernel modules (.ko files)
	$(INSTALL) -m 0755 -D $(@D)/aesd-char-driver/aesdchar.ko $(TARGET_DIR)/lib/modules/$(LINUX_VERSION_PROBED)/extra/aesdchar.ko

	# Install the LOAD/UNLOAD scripts to /usr/bin so the S98 script can find them
	$(INSTALL) -m 0755 -D $(@D)/aesd-char-driver/aesdchar_load $(TARGET_DIR)/usr/bin/aesdchar_load
	$(INSTALL) -m 0755 -D $(@D)/aesd-char-driver/aesdchar_unload $(TARGET_DIR)/usr/bin/aesdchar_unload

	$(INSTALL) -m 0755 $(@D)/assignment-autotest/test/assignment8/drivertest.sh $(TARGET_DIR)/usr/bin/
endef

