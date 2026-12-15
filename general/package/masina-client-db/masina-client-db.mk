################################################################################
#
# masina client
#
################################################################################

MASINA_CLIENT_DB_SITE = https://github.com/danielbanar/masina-client.git
MASINA_CLIENT_DB_SITE_METHOD = git
MASINA_CLIENT_DB_VERSION = stable

define MASINA_CLIENT_DB_BUILD_CMDS
	$(MAKE) CC="$(TARGET_CC)" CXX="$(TARGET_CXX)" OUTPUT=$(@D) -C $(@D)
endef

define MASINA_CLIENT_DB_INSTALL_TARGET_CMDS
	$(INSTALL) -m 755 -d $(TARGET_DIR)/usr/bin
	$(INSTALL) -m 755 -t $(TARGET_DIR)/usr/bin $(@D)/masinaclient
	$(INSTALL) -m 755 -t $(TARGET_DIR)/usr/bin $(@D)/masinatelemetry
	$(INSTALL) -m 755 -t $(TARGET_DIR)/usr/bin $(@D)/modem_link
	$(INSTALL) -m 755 -t $(TARGET_DIR)/usr/bin $(@D)/modem_alink
	$(INSTALL) -m 755 -t $(TARGET_DIR)/usr/bin $(@D)/update_masina

	$(INSTALL) -m 755 -d $(TARGET_DIR)/etc
	$(INSTALL) -m 644 -t $(TARGET_DIR)/etc $(@D)/masina.conf
	$(INSTALL) -m 644 -t $(TARGET_DIR)/etc $(@D)/alink_presets.conf

	$(INSTALL) -m 755 -d $(TARGET_DIR)/etc/init.d
	$(INSTALL) -m 755 -t $(TARGET_DIR)/etc/init.d $(@D)/S90masinaclient
	$(INSTALL) -m 755 -t $(TARGET_DIR)/etc/init.d $(@D)/S91masinatelemetry
	$(INSTALL) -m 755 -t $(TARGET_DIR)/etc/init.d $(@D)/S92modemlink
	$(INSTALL) -m 755 -t $(TARGET_DIR)/etc/init.d $(@D)/S93modemalink

	$(INSTALL) -m 755 -D $(@D)/usb0-recover.sh $(TARGET_DIR)/lib/mdev/usb0-recover.sh
endef

# The rootfs overlay replaces /etc/mdev.conf after the install step.
define MASINA_CLIENT_DB_MDEV_RULE
	grep -q usb0-recover $(TARGET_DIR)/etc/mdev.conf || \
		echo 'usb0 root:root 660 @/lib/mdev/usb0-recover.sh' >> $(TARGET_DIR)/etc/mdev.conf
endef
MASINA_CLIENT_DB_ROOTFS_PRE_CMD_HOOKS += MASINA_CLIENT_DB_MDEV_RULE

$(eval $(generic-package))
