################################################################################
#
# p2plink
#
################################################################################

P2PLINK_SITE = git@github.com:danielbanar/p2p-link.git
P2PLINK_SITE_METHOD = git
P2PLINK_VERSION = d3dc8a3ecf143c7546226e16990875044b51136f

define P2PLINK_BUILD_CMDS
	$(MAKE) CC="$(TARGET_CC)" CFLAGS="$(TARGET_CFLAGS)" LDFLAGS="$(TARGET_LDFLAGS)" -C $(@D)
endef

define P2PLINK_INSTALL_TARGET_CMDS
	$(INSTALL) -m 755 -D $(@D)/build/p2plink $(TARGET_DIR)/usr/bin/p2plink
	$(INSTALL) -m 755 -D $(P2PLINK_PKGDIR)/files/S81p2plink $(TARGET_DIR)/etc/init.d/S81p2plink
endef

$(eval $(generic-package))
