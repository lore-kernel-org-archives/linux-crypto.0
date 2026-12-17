Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466232;
	b=hEggqs/jLeEZcDy61nSKU88POSA/vtiKyqrtPp2KJ8t6GPvNuzoNte9RMJOr3fnf/Rpa
	 FsPHty8d85chazUQFM1siJ8M2mNn7GR8znG43l8Ml7HRKLUSptAYD9bC7pHTKlcKLuIR7
	 rp3mdBjPWpYjgdDHTWW4we3mGJTIdgusJtI91UB2UcMJGvit7zI5Dg+xRUOs3C+qsdjf8
	 /ci4jINuiW21kp9dyi0GsAjktPEWHTT8dey/1udXO/jdeDxaGe/qqI6QzjVqtZjfemXHv
	 lwvj1yrnrvGNvxP/dR+9Z4bqQc+kKynbZO1WycBKP11jAhxCOI6pGCUso6RVfvt0cZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ADyfuOPvZ9eTccneDy2qzy7e+Wm41NeOXdbjnXrtbQA=;
	b=iq72BXAS2mUVboOMjWJNHsC2fHRjgASndEGfLWbC6UjZAa18OF4C3bpkeE9fzeQZXH9p
	 e22qbBC2hqewh13LhVFKjV/41P2l2208tIKYADkqYW6wkQedtwuznZTlhQP/eKKRIz17U
	 R41I2vjXDp23hozVsQkBKDrbYNZoYXE/hQ61RKW7G2dRJsA+wdBvSjv5efiZXXjg1DiMS
	 j7mzhkaoTSEzFnriFOIu/R3kuu/D/HAGtGK6ciOdggjDpqRD5yROWMse/u/NPRDu5HzQT
	 k/FfFv4f2BTZajylTaAYaQkNaqq6zWy5TbflXpZKWnkUeklJZoY2EQ6naiCMLmmwpiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg1p3gV0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C646C606A31D;
	Thu, 17 Dec 2026 00:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bg1p3gV0
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8C6181F00936;
	Thu, 17 Dec 2026 00:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466232;
	bh=ADyfuOPvZ9eTccneDy2qzy7e+Wm41NeOXdbjnXrtbQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bg1p3gV0mOV4D7EvQOSF6nZErqy5XycpDZqmLYIutOcz4kefmOvCQFjKJQWQXrzzZ
	 +ZocKKbgA8ffCBj1ZxjZtXT89bgh7cQgdwMIJZXOjaCPnjX62PgMmAbhVN1vbakeQx
	 xemYASfmkUcz48Bci707i92p45WCr5vuCBYJFfaRYyNmbsMM8bhJHLJ/cOeqdfBHBZ
	 t1vVq8KjK6Jyhalv+TH/CZBmbgVo0a2QFWmlJLbN5ZOrlZyWlWDkQHlYL3AkTchaOI
	 8MYrahjD1Ke+Emprlr3qK2FuaOPNrZ7tNUEXZQH2N4PXG8/E8/CjWY2tMbuFGVk73l
	 3r5AMACv459MQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>,
	David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v4 37/37] selftests: trusted-keys: Exercise TPMKey policies and key recovery
Date: Thu, 17 Dec 2026 02:08:02 +0200
Message-ID: <20261217000802.3450604-38-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

The TPM2 selftests do not exercise TPMKey policies through trusted keys.
Test hierarchy parents, PolicyAuthValue, PolicyAuthorize and PolicyOR.
Verify that recovered keys unlock dm-crypt volumes and restore EVM keys.

For modular trusted keys, also test recovery after reloading trusted.ko
and rebinding the TPM driver.

Link: https://lore.kernel.org/r/20261214021420.1799762-1-jarkko@kernel.org/
Link: https://lore.kernel.org/r/f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/
Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
---
 MAINTAINERS                                   |   1 +
 tools/testing/selftests/Makefile              |   1 +
 .../testing/selftests/trusted-keys/.gitignore |   2 +
 tools/testing/selftests/trusted-keys/Makefile |  17 +
 tools/testing/selftests/trusted-keys/config   |  11 +
 .../testing/selftests/trusted-keys/dm-crypt.c | 292 ++++++++++++++++
 .../testing/selftests/trusted-keys/dm-crypt.h |  11 +
 tools/testing/selftests/trusted-keys/evm.c    |  59 ++++
 tools/testing/selftests/trusted-keys/evm.h    |  11 +
 tools/testing/selftests/trusted-keys/keys.c   |  40 +++
 tools/testing/selftests/trusted-keys/keys.h   |  47 +++
 .../selftests/trusted-keys/lifecycle.c        | 259 ++++++++++++++
 .../selftests/trusted-keys/lifecycle.h        |  11 +
 tools/testing/selftests/trusted-keys/policy.c | 314 +++++++++++++++++
 tools/testing/selftests/trusted-keys/policy.h |  34 ++
 .../testing/selftests/trusted-keys/validate.c | 320 ++++++++++++++++++
 16 files changed, 1430 insertions(+)
 create mode 100644 tools/testing/selftests/trusted-keys/.gitignore
 create mode 100644 tools/testing/selftests/trusted-keys/Makefile
 create mode 100644 tools/testing/selftests/trusted-keys/config
 create mode 100644 tools/testing/selftests/trusted-keys/dm-crypt.c
 create mode 100644 tools/testing/selftests/trusted-keys/dm-crypt.h
 create mode 100644 tools/testing/selftests/trusted-keys/evm.c
 create mode 100644 tools/testing/selftests/trusted-keys/evm.h
 create mode 100644 tools/testing/selftests/trusted-keys/keys.c
 create mode 100644 tools/testing/selftests/trusted-keys/keys.h
 create mode 100644 tools/testing/selftests/trusted-keys/lifecycle.c
 create mode 100644 tools/testing/selftests/trusted-keys/lifecycle.h
 create mode 100644 tools/testing/selftests/trusted-keys/policy.c
 create mode 100644 tools/testing/selftests/trusted-keys/policy.h
 create mode 100644 tools/testing/selftests/trusted-keys/validate.c

diff --git a/MAINTAINERS b/MAINTAINERS
index e0acbdfc9ae1..198aad1137e2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15034,6 +15034,7 @@ F:	Documentation/security/keys/trusted-encrypted.rst
 F:	include/keys/trusted-type.h
 F:	include/keys/trusted_tpm.h
 F:	security/keys/trusted-keys/
+F:	tools/testing/selftests/trusted-keys/
 K:	\bTPMKey\b
 
 KEYS-TRUSTED-CAAM
diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
index 841edc9ff3fd..da1803735843 100644
--- a/tools/testing/selftests/Makefile
+++ b/tools/testing/selftests/Makefile
@@ -144,6 +144,7 @@ TARGETS += timers
 endif
 TARGETS += tmpfs
 TARGETS += tpm2
+TARGETS += trusted-keys
 TARGETS += tty
 TARGETS += ublk
 TARGETS += uevent
diff --git a/tools/testing/selftests/trusted-keys/.gitignore b/tools/testing/selftests/trusted-keys/.gitignore
new file mode 100644
index 000000000000..435967ab4889
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+/validate
diff --git a/tools/testing/selftests/trusted-keys/Makefile b/tools/testing/selftests/trusted-keys/Makefile
new file mode 100644
index 000000000000..3ea62ed73483
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/Makefile
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (C) 2026 Opinsys Oy
+
+CFLAGS += -Wall -Wextra $(KHDR_INCLUDES)
+LDLIBS += -lcrypto
+
+# Use the target headers selected by lib.mk, including for cross builds.
+HAVE_OPENSSL3 = $(shell $(CC) $(CPPFLAGS) $(CFLAGS) $(USERCFLAGS) \
+	-include openssl/crypto.h -E -x c /dev/null 2>/dev/null | \
+	grep -w OPENSSL_hexstr2buf_ex)
+TEST_GEN_PROGS = $(if $(HAVE_OPENSSL3),validate,\
+	$(warning Skipping trusted-keys: OpenSSL 3.0+ required))
+LOCAL_HDRS := dm-crypt.h evm.h keys.h lifecycle.h policy.h
+
+include ../lib.mk
+
+$(OUTPUT)/validate: dm-crypt.c evm.c keys.c lifecycle.c policy.c
diff --git a/tools/testing/selftests/trusted-keys/config b/tools/testing/selftests/trusted-keys/config
new file mode 100644
index 000000000000..2aed62189204
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/config
@@ -0,0 +1,11 @@
+CONFIG_BLK_DEV_DM=y
+CONFIG_BLK_DEV_LOOP=y
+CONFIG_CRYPTO_AES=y
+CONFIG_CRYPTO_XTS=y
+CONFIG_DM_CRYPT=y
+CONFIG_ENCRYPTED_KEYS=y
+CONFIG_KEYS=y
+CONFIG_TCG_TPM=y
+CONFIG_TCG_TPM2_HMAC=y
+CONFIG_TRUSTED_KEYS=y
+CONFIG_TRUSTED_KEYS_TPM=y
diff --git a/tools/testing/selftests/trusted-keys/dm-crypt.c b/tools/testing/selftests/trusted-keys/dm-crypt.c
new file mode 100644
index 000000000000..4399298473a4
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/dm-crypt.c
@@ -0,0 +1,292 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (C) 2026 Opinsys Oy */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/dm-ioctl.h>
+#include <linux/loop.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/random.h>
+#include <sys/stat.h>
+#include <sys/sysmacros.h>
+#include <unistd.h>
+
+#include "dm-crypt.h"
+
+#define VOLUME_SECTORS 2048
+#define SECTOR_SIZE 512
+
+enum sector_op {
+	WRITE_SECTOR,
+	CHECK_CIPHERTEXT,
+	READ_SECTOR,
+};
+
+struct volume {
+	char name[sizeof("trusted-keys-") + 2 * sizeof(unsigned long)];
+	unsigned char sector[SECTOR_SIZE];
+	dev_t loop;
+	int dm;
+};
+
+static int close_fd(int fd, struct key_error *error, int rc, const char *operation)
+{
+	return close(fd) ? key_cleanup(error, rc, operation, -errno) : rc;
+}
+
+static int open_control(const char *path, struct key_error *error)
+{
+	int fd;
+
+	error->operation = path;
+	fd = open(path, O_RDWR | O_CLOEXEC);
+	if (fd < 0) {
+		error->unavailable = errno == ENOENT || errno == ENODEV ||
+				     errno == EACCES || errno == EPERM;
+		return -errno;
+	}
+	return fd;
+}
+
+static int open_loop(int control, int backing, struct key_error *error)
+{
+	struct loop_config config = {
+		.fd = backing,
+		.info.lo_flags = LO_FLAGS_AUTOCLEAR,
+	};
+	int fd, n, rc, i;
+	char path[32];
+
+	error->operation = "configure loop device";
+	for (i = 0; i < 64; i++) {
+		n = ioctl(control, LOOP_CTL_GET_FREE);
+		if (n < 0)
+			return -errno;
+		snprintf(path, sizeof(path), "/dev/loop%d", n);
+		fd = open(path, O_RDWR | O_CLOEXEC);
+		if (fd < 0)
+			return -errno;
+		if (!ioctl(fd, LOOP_CONFIGURE, &config))
+			return fd;
+		rc = close_fd(fd, error, -errno, "close loop device");
+		if (rc != -EBUSY || error->cleanup_error)
+			return rc;
+	}
+	return -EBUSY;
+}
+
+static int dm_ioctl(int fd, unsigned long cmd, const char *name, dev_t *dev)
+{
+	struct dm_ioctl dm = {
+		.version = { DM_VERSION_MAJOR },
+		.data_size = sizeof(dm),
+		.data_start = sizeof(dm),
+	};
+	int retries = 100;
+
+	snprintf(dm.name, sizeof(dm.name), "%s", name);
+	while (ioctl(fd, cmd, &dm)) {
+		if (cmd != DM_DEV_REMOVE || errno != EBUSY || !retries)
+			return -errno;
+		/* Let udev finish probing before falling back to last-close removal. */
+		usleep(10000);
+		if (!--retries)
+			dm.flags = DM_DEFERRED_REMOVE;
+	}
+	if (cmd == DM_DEV_REMOVE && (dm.flags & DM_DEFERRED_REMOVE))
+		return -EBUSY;
+	if (dev)
+		*dev = dm.dev;
+	return 0;
+}
+
+static int dm_load_crypt(const struct volume *vol)
+{
+	struct {
+		struct dm_ioctl dm;
+		struct dm_target_spec spec;
+		char params[128];
+	} table = {
+		.dm = {
+			.version = { DM_VERSION_MAJOR },
+			.data_size = sizeof(table),
+			.data_start = sizeof(struct dm_ioctl),
+			.target_count = 1,
+		},
+		.spec = {
+			.length = VOLUME_SECTORS,
+			.target_type = "crypt",
+		},
+	};
+
+	snprintf(table.dm.name, sizeof(table.dm.name), "%s", vol->name);
+	snprintf(table.params, sizeof(table.params),
+		 "aes-xts-plain64 :64:trusted:%s 0 %u:%u 0", vol->name,
+		 major(vol->loop), minor(vol->loop));
+	return ioctl(vol->dm, DM_TABLE_LOAD, &table) ? -errno : 0;
+}
+
+static int sector_io(int fd, const unsigned char *sector, enum sector_op op,
+		     struct key_error *error)
+{
+	unsigned char readback[SECTOR_SIZE];
+	ssize_t n;
+
+	if (op == WRITE_SECTOR) {
+		error->operation = "write encrypted sector";
+		n = pwrite(fd, sector, SECTOR_SIZE, 0);
+		if (n != SECTOR_SIZE)
+			return n < 0 ? -errno : -EIO;
+		error->operation = "flush encrypted sector";
+		return fsync(fd) ? -errno : 0;
+	}
+
+	error->operation = op == CHECK_CIPHERTEXT ? "read backing sector" :
+						    "read decrypted sector";
+	n = pread(fd, readback, sizeof(readback), 0);
+	if (n != SECTOR_SIZE)
+		return n < 0 ? -errno : -EIO;
+	if (op == CHECK_CIPHERTEXT) {
+		error->operation = "check backing sector for plaintext";
+		return memcmp(sector, readback, sizeof(readback)) ? 0 : -EBADMSG;
+	}
+	error->operation = "compare decrypted sector";
+	return memcmp(sector, readback, sizeof(readback)) ? -EBADMSG : 0;
+}
+
+static int activate_volume(const struct volume *vol,
+			   const struct pcr_policy *policy, char *load,
+			   dev_t *dev, struct key_error *error)
+{
+	int key, rc;
+
+	if (policy) {
+		key = seal_key(vol->name, policy->seal, error);
+	} else {
+		error->operation = "reload volume key";
+		key = add_key("trusted", vol->name, load);
+	}
+	if (key < 0)
+		return key;
+
+	error->operation = "load dm-crypt table";
+	rc = dm_load_crypt(vol);
+	/* The first table load also requests the xts(aes) transform. */
+	if (policy && rc == -ENOENT) {
+		error->operation = "xts(aes) required";
+		error->unavailable = true;
+	}
+	if (!rc) {
+		error->operation = "activate dm-crypt mapping";
+		rc = dm_ioctl(vol->dm, DM_DEV_SUSPEND, vol->name, dev);
+	}
+	if (!rc && policy)
+		rc = policy_payload(key, policy, NULL, NULL, load,
+				    POLICY_LOAD_SIZE, error);
+	return key_cleanup(error, rc, "unlink volume key", unlink_key(key));
+}
+
+static int volume_io(const struct volume *vol, const struct pcr_policy *policy,
+		     char *load, struct key_error *error)
+{
+	int fd, rc, ret;
+	struct stat st;
+	char path[32];
+	dev_t dev;
+
+	error->operation = "create dm-crypt mapping";
+	rc = dm_ioctl(vol->dm, DM_DEV_CREATE, vol->name, NULL);
+	if (rc)
+		return rc;
+	rc = activate_volume(vol, policy, load, &dev, error);
+	if (rc)
+		goto remove;
+
+	error->operation = "open dm-crypt device";
+	snprintf(path, sizeof(path), "/dev/dm-%u", minor(dev));
+	fd = open(path, O_RDWR | O_CLOEXEC);
+	if (fd < 0) {
+		rc = -errno;
+		goto remove;
+	}
+	error->operation = "verify dm-crypt device";
+	if (fstat(fd, &st))
+		rc = -errno;
+	else if (!S_ISBLK(st.st_mode) || st.st_rdev != dev)
+		rc = -ENODEV;
+	else
+		rc = sector_io(fd, vol->sector, policy ? WRITE_SECTOR : READ_SECTOR, error);
+	rc = close_fd(fd, error, rc, "close dm-crypt device");
+remove:
+	ret = dm_ioctl(vol->dm, DM_DEV_REMOVE, vol->name, NULL);
+	return key_cleanup(error, rc, "remove dm-crypt mapping", ret);
+}
+
+int crypt_roundtrip(const struct pcr_policy *policy, struct key_error *error)
+{
+	int control, backing, loop, rc;
+	char load[POLICY_LOAD_SIZE];
+	unsigned long token;
+	struct volume vol;
+	struct stat st;
+	ssize_t n;
+
+	*error = (struct key_error){ .operation = "generate test sector" };
+	n = getrandom(vol.sector, sizeof(vol.sector), 0);
+	if (n != SECTOR_SIZE)
+		return n < 0 ? -errno : -EIO;
+	memcpy(&token, vol.sector, sizeof(token));
+	snprintf(vol.name, sizeof(vol.name), "trusted-keys-%lx", token);
+	vol.dm = open_control("/dev/mapper/control", error);
+	if (vol.dm < 0)
+		return vol.dm;
+	error->operation = "probe dm-crypt target";
+	rc = dm_ioctl(vol.dm, DM_GET_TARGET_VERSION, "crypt", NULL);
+	if (rc) {
+		error->unavailable = rc == -EINVAL;
+		goto close_dm;
+	}
+	control = open_control("/dev/loop-control", error);
+	if (control < 0) {
+		rc = control;
+		goto close_dm;
+	}
+	error->operation = "create backing file";
+	backing = memfd_create(vol.name, MFD_CLOEXEC);
+	if (backing < 0) {
+		rc = -errno;
+		goto close_control;
+	}
+	if (ftruncate(backing, VOLUME_SECTORS * SECTOR_SIZE)) {
+		rc = -errno;
+		goto close_backing;
+	}
+	loop = open_loop(control, backing, error);
+	if (loop < 0) {
+		rc = loop;
+		goto close_backing;
+	}
+	error->operation = "identify loop device";
+	if (fstat(loop, &st)) {
+		rc = -errno;
+		goto close_loop;
+	}
+	vol.loop = st.st_rdev;
+	rc = volume_io(&vol, policy, load, error);
+	if (!rc)
+		rc = sector_io(backing, vol.sector, CHECK_CIPHERTEXT, error);
+	if (!rc)
+		rc = volume_io(&vol, NULL, load, error);
+close_loop:
+	rc = close_fd(loop, error, rc, "close loop device");
+close_backing:
+	rc = close_fd(backing, error, rc, "close backing file");
+close_control:
+	rc = close_fd(control, error, rc, "close loop control");
+close_dm:
+	return close_fd(vol.dm, error, rc, "close mapper control");
+}
diff --git a/tools/testing/selftests/trusted-keys/dm-crypt.h b/tools/testing/selftests/trusted-keys/dm-crypt.h
new file mode 100644
index 000000000000..5759f79bfee5
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/dm-crypt.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright (C) 2026 Opinsys Oy */
+
+#ifndef TRUSTED_KEYS_DM_CRYPT_H
+#define TRUSTED_KEYS_DM_CRYPT_H
+
+#include "policy.h"
+
+int crypt_roundtrip(const struct pcr_policy *policy, struct key_error *error);
+
+#endif
diff --git a/tools/testing/selftests/trusted-keys/evm.c b/tools/testing/selftests/trusted-keys/evm.c
new file mode 100644
index 000000000000..c48462db5de8
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/evm.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (C) 2026 Opinsys Oy */
+
+#include <errno.h>
+#include <string.h>
+
+#include "evm.h"
+
+#define EVM_BLOB_SIZE 512
+
+static int read_evm_key(const struct pcr_policy *policy, char *master_load,
+			const char *load, char *blob, struct key_error *error)
+{
+	int master, evm, rc;
+
+	if (policy) {
+		master = seal_key("master", policy->seal, error);
+	} else {
+		error->operation = "reload trusted master";
+		master = add_key("trusted", "master", master_load);
+	}
+	if (master < 0)
+		return master;
+
+	error->operation = policy ? "create EVM key" : "restore EVM key";
+	evm = add_key("encrypted", "evm-key", policy ? "new trusted:master 32" : load);
+	if (evm < 0) {
+		error->unavailable = policy && evm == -ENODEV;
+		rc = evm;
+		goto unlink_master;
+	}
+	error->operation = policy ? "serialize EVM key" : "read restored EVM key";
+	rc = read_key(evm, blob, EVM_BLOB_SIZE);
+	rc = key_cleanup(error, rc, "unlink EVM key", unlink_key(evm));
+	if (!rc && policy)
+		rc = policy_payload(master, policy, NULL, NULL, master_load,
+				    POLICY_LOAD_SIZE, error);
+unlink_master:
+	return key_cleanup(error, rc, "unlink trusted master", unlink_key(master));
+}
+
+int evm_roundtrip(const struct pcr_policy *policy, struct key_error *error)
+{
+	char load[sizeof("load ") - 1 + EVM_BLOB_SIZE] = "load ";
+	char *blob = load + sizeof("load ") - 1;
+	char master_load[POLICY_LOAD_SIZE];
+	char restored[EVM_BLOB_SIZE];
+	int rc;
+
+	*error = (struct key_error){};
+	rc = read_evm_key(policy, master_load, load, blob, error);
+	if (rc)
+		return rc;
+	rc = read_evm_key(NULL, master_load, load, restored, error);
+	if (rc)
+		return rc;
+	error->operation = "compare EVM key blobs";
+	return strcmp(blob, restored) ? -EBADMSG : 0;
+}
diff --git a/tools/testing/selftests/trusted-keys/evm.h b/tools/testing/selftests/trusted-keys/evm.h
new file mode 100644
index 000000000000..b8892d339f30
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/evm.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright (C) 2026 Opinsys Oy */
+
+#ifndef TRUSTED_KEYS_EVM_H
+#define TRUSTED_KEYS_EVM_H
+
+#include "policy.h"
+
+int evm_roundtrip(const struct pcr_policy *policy, struct key_error *error);
+
+#endif
diff --git a/tools/testing/selftests/trusted-keys/keys.c b/tools/testing/selftests/trusted-keys/keys.c
new file mode 100644
index 000000000000..7f7ec4b2940d
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/keys.c
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (C) 2026 Opinsys Oy */
+
+#include <errno.h>
+#include <linux/keyctl.h>
+#include <string.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "keys.h"
+
+int add_key(const char *type, const char *name, const char *payload)
+{
+	int id;
+
+	id = syscall(SYS_add_key, type, name, payload, strlen(payload), KEY_SPEC_SESSION_KEYRING);
+	return id < 0 ? -errno : id;
+}
+
+int unlink_key(int id)
+{
+	if (syscall(SYS_keyctl, KEYCTL_UNLINK, id, KEY_SPEC_SESSION_KEYRING))
+		return -errno;
+	return 0;
+}
+
+int read_key(int id, char *buf, size_t size)
+{
+	long n;
+
+	if (!size)
+		return -EOVERFLOW;
+	n = syscall(SYS_keyctl, KEYCTL_READ, id, buf, size - 1);
+	if (n < 0)
+		return -errno;
+	if (!n || (size_t)n >= size)
+		return -EOVERFLOW;
+	buf[n] = '\0';
+	return 0;
+}
diff --git a/tools/testing/selftests/trusted-keys/keys.h b/tools/testing/selftests/trusted-keys/keys.h
new file mode 100644
index 000000000000..9298f17fa3cd
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/keys.h
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright (C) 2026 Opinsys Oy */
+
+#ifndef TRUSTED_KEYS_KEYS_H
+#define TRUSTED_KEYS_KEYS_H
+
+#include <errno.h>
+#include <stdbool.h>
+#include <stddef.h>
+
+struct key_error {
+	const char *operation;
+	const char *cleanup;
+	int cleanup_error;
+	bool unavailable;
+};
+
+static inline int key_cleanup(struct key_error *error, int rc, const char *operation, int ret)
+{
+	if (!ret)
+		return rc;
+	if (!rc) {
+		error->operation = operation;
+		return ret;
+	}
+	if (!error->cleanup_error) {
+		error->cleanup = operation;
+		error->cleanup_error = ret;
+	}
+	return rc;
+}
+
+int add_key(const char *type, const char *name, const char *payload);
+int unlink_key(int id);
+int read_key(int id, char *buf, size_t size);
+
+static inline int seal_key(const char *name, const char *payload, struct key_error *error)
+{
+	int id;
+
+	error->operation = "seal trusted key";
+	id = add_key("trusted", name, payload);
+	error->unavailable = id == -ENODEV || id == -ENOKEY;
+	return id;
+}
+
+#endif
diff --git a/tools/testing/selftests/trusted-keys/lifecycle.c b/tools/testing/selftests/trusted-keys/lifecycle.c
new file mode 100644
index 000000000000..fea87c6cfec7
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/lifecycle.c
@@ -0,0 +1,259 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (C) 2026 Opinsys Oy */
+
+#include <fcntl.h>
+#include <libgen.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#include "../kselftest.h"
+#include "lifecycle.h"
+#include "policy.h"
+
+#define TPM "/sys/class/tpm/tpm0"
+#define TRUSTED "/sys/module/trusted"
+
+struct module_list {
+	char names[32][64];
+	size_t count;
+};
+
+static int require_value(const char *path, const char *value, int mismatch)
+{
+	FILE *file = fopen(path, "r");
+	char line[32];
+	int rc;
+
+	if (!file)
+		return -errno;
+	if (!fgets(line, sizeof(line), file))
+		rc = ferror(file) ? -errno : -ENODATA;
+	else
+		rc = strcmp(line, value) ? mismatch : 0;
+	fclose(file);
+	return rc;
+}
+
+static int load_trusted(void)
+{
+	int status = system("modprobe --first-time trusted source=tpm");
+
+	if (status < 0)
+		return -errno;
+	return status ? -EIO : 0;
+}
+
+static int unload_module(const char *name)
+{
+	return syscall(SYS_delete_module, name, O_NONBLOCK) ? -errno : 0;
+}
+
+static int probe_status(int status)
+{
+	if (status < 0)
+		return -errno;
+	if (!WIFEXITED(status))
+		return -EIO;
+	return WEXITSTATUS(status) ? -ENOENT : 0;
+}
+
+static int pending_modules(struct module_list *list)
+{
+	FILE *plan = popen("modprobe -n -v --first-time trusted source=tpm", "r");
+	char *line = NULL, *name, *p;
+	size_t size = 0;
+	bool trusted = false;
+	int rc = 0, ret;
+
+	if (!plan)
+		return -errno;
+	while (getline(&line, &size, plan) >= 0) {
+		if (strncmp(line, "insmod /", 8)) {
+			rc = -EOPNOTSUPP;
+			break;
+		}
+		name = line + strlen("insmod ");
+		name[strcspn(name, " \t\n")] = '\0';
+		name = basename(name);
+		p = strstr(name, ".ko");
+		if (!p || p == name) {
+			rc = -EINVAL;
+			break;
+		}
+		*p = '\0';
+		for (p = name; *p; p++)
+			if (*p == '-')
+				*p = '_';
+		if (list->count == ARRAY_SIZE(list->names) ||
+		    strlen(name) >= sizeof(list->names[0])) {
+			rc = -E2BIG;
+			break;
+		}
+		strcpy(list->names[list->count++], name);
+		if (!strcmp(name, "trusted"))
+			trusted = true;
+	}
+	free(line);
+	if (!rc && !feof(plan))
+		rc = -EIO;
+	ret = probe_status(pclose(plan));
+	if (rc || ret)
+		return rc ?: ret;
+	return trusted ? 0 : -ENOENT;
+}
+
+static int write_device(int fd, const char *name)
+{
+	size_t len = strlen(name);
+	ssize_t n = write(fd, name, len);
+
+	if (n < 0)
+		return -errno;
+	return (size_t)n == len ? 0 : -EIO;
+}
+
+static int rebind_tpm(struct key_error *error)
+{
+	char path[PATH_MAX], driver[PATH_MAX + sizeof("/driver")];
+	int bind, unbind, rc;
+	const char *name;
+
+	error->operation = "resolve TPM device";
+	if (!realpath(TPM "/device", path))
+		return -errno;
+	snprintf(driver, sizeof(driver), "%s/driver", path);
+	name = basename(path);
+	error->operation = "open TPM driver controls";
+	bind = open(TPM "/device/driver/bind", O_WRONLY | O_CLOEXEC);
+	if (bind < 0)
+		return -errno;
+	unbind = open(TPM "/device/driver/unbind", O_WRONLY | O_CLOEXEC);
+	if (unbind < 0) {
+		rc = -errno;
+		goto out;
+	}
+	error->operation = "unbind TPM driver";
+	rc = write_device(unbind, name);
+	close(unbind);
+	if (rc)
+		goto out;
+	if (!access(TPM, F_OK))
+		rc = -EBUSY;
+	else if (errno != ENOENT)
+		rc = -errno;
+	rc = key_cleanup(error, rc, "bind TPM driver", write_device(bind, name));
+	/* The rebound chip need not regain its old TPM number. */
+	if (!rc && access(driver, F_OK)) {
+		error->operation = "find rebound TPM";
+		rc = -errno;
+	}
+out:
+	close(bind);
+	return rc;
+}
+
+static int recover_key(const char *payload, bool rebind, struct key_error *error)
+{
+	char load[POLICY_LOAD_SIZE] = "load ";
+	const size_t prefix = sizeof("load ") - 1;
+	int id, rc;
+
+	id = seal_key("sealed", payload, error);
+	if (id < 0)
+		return id;
+	error->operation = "read sealed key";
+	rc = read_key(id, load + prefix, sizeof(load) - prefix);
+	rc = key_cleanup(error, rc, "unlink sealed key", unlink_key(id));
+	if (rc)
+		return rc;
+	/* A previously loaded module may be using a different trust source. */
+	error->operation = "check TPMKey sealed data OID";
+	if (!strstr(load + prefix, SEALED_DATA))
+		return -EBADMSG;
+
+	error->operation = "unload trusted module";
+	rc = unload_module("trusted");
+	if (rc)
+		return rc;
+	if (rebind) {
+		rc = rebind_tpm(error);
+		if (rc)
+			return rc;
+	}
+	error->operation = "reload trusted module";
+	rc = load_trusted();
+	if (rc)
+		return rc;
+
+	error->operation = "recover sealed key";
+	id = add_key("trusted", "recovered", load);
+	if (id < 0)
+		return id;
+	error->operation = "unlink recovered key";
+	return unlink_key(id);
+}
+
+int lifecycle_roundtrip(const char *payload, bool rebind, struct key_error *error)
+{
+	struct module_list pending = {};
+	bool was_loaded;
+	int rc, ret;
+
+	if (rebind) {
+		error->operation = "QEMU guest required for TPM rebind";
+		rc = require_value("/sys/class/dmi/id/sys_vendor", "QEMU\n", -EOPNOTSUPP);
+		if (rc)
+			goto prerequisite;
+	}
+	/* Probe unload support and permission without naming a real module. */
+	error->operation = "check module unloading";
+	rc = unload_module("");
+	if (rc != -ENOENT)
+		goto prerequisite;
+	error->operation = "check trusted module state";
+	if (access("/sys/module", F_OK)) {
+		rc = -errno;
+		goto prerequisite;
+	}
+	was_loaded = !access(TRUSTED, F_OK);
+	if (!was_loaded && errno != ENOENT)
+		return -errno;
+	if (was_loaded) {
+		error->operation = "check trusted module reference count";
+		rc = require_value(TRUSTED "/refcnt", "0\n", -EBUSY);
+		if (rc)
+			goto prerequisite;
+		error->operation = "trusted module required";
+		rc = probe_status(system("modprobe --show-depends trusted >/dev/null"));
+		if (rc)
+			goto prerequisite;
+	} else {
+		error->operation = "resolve trusted module dependencies";
+		rc = pending_modules(&pending);
+		if (rc)
+			goto prerequisite;
+		error->operation = "load trusted module";
+		rc = load_trusted();
+		if (rc)
+			goto out;
+	}
+	rc = recover_key(payload, rebind, error);
+out:
+	if (was_loaded && access(TRUSTED, F_OK))
+		return key_cleanup(error, rc, "restore trusted module", load_trusted());
+	while (pending.count) {
+		ret = unload_module(pending.names[--pending.count]);
+		if (ret != -ENOENT)
+			rc = key_cleanup(error, rc, "unload test module", ret);
+	}
+	return rc;
+prerequisite:
+	error->unavailable = rc == -ENOENT || rc == -EOPNOTSUPP || rc == -EBUSY ||
+			     rc == -ENOSYS || rc == -EPERM || rc == -EACCES;
+	return rc;
+}
diff --git a/tools/testing/selftests/trusted-keys/lifecycle.h b/tools/testing/selftests/trusted-keys/lifecycle.h
new file mode 100644
index 000000000000..d388ca82284e
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/lifecycle.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright (C) 2026 Opinsys Oy */
+
+#ifndef TRUSTED_KEYS_LIFECYCLE_H
+#define TRUSTED_KEYS_LIFECYCLE_H
+
+#include "keys.h"
+
+int lifecycle_roundtrip(const char *payload, bool rebind, struct key_error *error);
+
+#endif
diff --git a/tools/testing/selftests/trusted-keys/policy.c b/tools/testing/selftests/trusted-keys/policy.c
new file mode 100644
index 000000000000..5aeca432ef18
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/policy.c
@@ -0,0 +1,314 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (C) 2026 Opinsys Oy */
+
+#include <arpa/inet.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <openssl/asn1t.h>
+#include <openssl/crypto.h>
+#include <openssl/evp.h>
+#include <openssl/objects.h>
+#include <openssl/sha.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "policy.h"
+
+#define PCR_BANK "/sys/class/tpm/tpm0/pcr-sha256/"
+
+static const unsigned char selection[] = { 0, 0, 0, 1, 0, 0x0b, 3, 0x80, 8, 0 };
+
+#define TPM_CC_POLICY_OR	0x171
+#define TPM_CC_POLICY_PCR	0x17f
+
+struct tpm_cmd {
+	uint32_t code;
+	ASN1_OCTET_STRING *params;
+};
+
+DEFINE_SPECIAL_STACK_OF(tpm_cmd, struct tpm_cmd)
+#define TPM_POLICY_SEQUENCE STACK_OF(tpm_cmd)
+
+ASN1_SEQUENCE(tpm_cmd) = {
+	ASN1_EXP_EMBED(struct tpm_cmd, code, UINT32, 0),
+	ASN1_EXP(struct tpm_cmd, params, ASN1_OCTET_STRING, 1),
+} static_ASN1_SEQUENCE_END_name(struct tpm_cmd, tpm_cmd)
+
+struct tpm_branch {
+	TPM_POLICY_SEQUENCE *policy;
+};
+
+DEFINE_SPECIAL_STACK_OF(tpm_branch, struct tpm_branch)
+#define TPM_AUTH_POLICY_SEQUENCE STACK_OF(tpm_branch)
+
+ASN1_SEQUENCE(tpm_branch) = {
+	ASN1_EXP_SEQUENCE_OF(struct tpm_branch, policy, tpm_cmd, 1),
+} static_ASN1_SEQUENCE_END_name(struct tpm_branch, tpm_branch)
+
+struct tpm_key {
+	ASN1_OBJECT *type;
+	ASN1_BOOLEAN empty_auth;
+	TPM_POLICY_SEQUENCE *policy;
+	TPM_AUTH_POLICY_SEQUENCE *auth_policy;
+	ASN1_INTEGER *parent;
+	ASN1_OCTET_STRING *pub;
+	ASN1_OCTET_STRING *priv;
+};
+
+ASN1_SEQUENCE(tpm_key) = {
+	ASN1_SIMPLE(struct tpm_key, type, ASN1_OBJECT),
+	ASN1_EXP_OPT(struct tpm_key, empty_auth, ASN1_BOOLEAN, 0),
+	ASN1_EXP_SEQUENCE_OF_OPT(struct tpm_key, policy, tpm_cmd, 1),
+	ASN1_EXP_SEQUENCE_OF_OPT(struct tpm_key, auth_policy, tpm_branch, 3),
+	ASN1_SIMPLE(struct tpm_key, parent, ASN1_INTEGER),
+	ASN1_SIMPLE(struct tpm_key, pub, ASN1_OCTET_STRING),
+	ASN1_SIMPLE(struct tpm_key, priv, ASN1_OCTET_STRING),
+} static_ASN1_SEQUENCE_END_name(struct tpm_key, tpm_key)
+
+ASN1_ITEM_TEMPLATE(policy) =
+	ASN1_EX_TEMPLATE_TYPE(ASN1_TFLG_EXPLICIT | ASN1_TFLG_SEQUENCE_OF,
+			      1, policy, tpm_cmd)
+static_ASN1_ITEM_TEMPLATE_END(policy)
+
+ASN1_ITEM_TEMPLATE(auth_policy) =
+	ASN1_EX_TEMPLATE_TYPE(ASN1_TFLG_EXPLICIT | ASN1_TFLG_SEQUENCE_OF,
+			      3, auth_policy, tpm_branch)
+static_ASN1_ITEM_TEMPLATE_END(auth_policy)
+
+static int decode_steps(struct tpm_key *key, const unsigned char *der,
+			size_t len)
+{
+	const unsigned char *p = der;
+
+	key->policy = (TPM_POLICY_SEQUENCE *)
+		ASN1_item_d2i(NULL, &p, len, policy_it());
+	if (!key->policy)
+		return -EBADMSG;
+	if (p == der + len)
+		return 0;
+	key->auth_policy = (TPM_AUTH_POLICY_SEQUENCE *)
+		ASN1_item_d2i(NULL, &p, der + len - p, auth_policy_it());
+	return key->auth_policy && p == der + len ? 0 : -EBADMSG;
+}
+
+static int add_command(TPM_POLICY_SEQUENCE *policy, uint32_t code,
+		       const unsigned char *params, int len)
+{
+	struct tpm_cmd *cmd;
+
+	cmd = (struct tpm_cmd *)ASN1_item_new(tpm_cmd_it());
+	if (!cmd)
+		return -ENOMEM;
+	cmd->code = code;
+	if (!ASN1_OCTET_STRING_set(cmd->params, params, len) ||
+	    !sk_tpm_cmd_push(policy, cmd)) {
+		ASN1_item_free((ASN1_VALUE *)cmd, tpm_cmd_it());
+		return -ENOMEM;
+	}
+	return 0;
+}
+
+static int add_pcr(TPM_POLICY_SEQUENCE *policy, const unsigned char *digest,
+		   unsigned int size)
+{
+	unsigned char params[sizeof(selection) + EVP_MAX_MD_SIZE];
+
+	memcpy(params, selection, sizeof(selection));
+	memcpy(params + sizeof(selection), digest, size);
+	return add_command(policy, TPM_CC_POLICY_PCR, params, sizeof(selection) + size);
+}
+
+static int encode_pcr(struct tpm_key *key, const struct pcr_policy *pcr)
+{
+	unsigned char params[4 + 2 * (2 + EVP_MAX_MD_SIZE)], *p = params;
+	uint32_t count = htonl(2);
+	uint16_t size = htons(pcr->size);
+	struct tpm_branch *branch;
+	unsigned int i, index;
+	int rc;
+
+	if (!pcr->size || pcr->size > EVP_MAX_MD_SIZE)
+		return -EINVAL;
+	key->policy = sk_tpm_cmd_new_null();
+	if (!key->policy)
+		return -ENOMEM;
+	if (pcr->variant == PCR_DIRECT)
+		return add_pcr(key->policy, pcr->pcr[0], pcr->size);
+
+	key->auth_policy = sk_tpm_branch_new_null();
+	if (!key->auth_policy)
+		return -ENOMEM;
+	memcpy(p, &count, sizeof(count));
+	p += sizeof(count);
+	for (i = 0; i < 2; i++) {
+		memcpy(p, &size, sizeof(size));
+		p += sizeof(size);
+		memcpy(p, pcr->branch[i], pcr->size);
+		p += pcr->size;
+
+		branch = (struct tpm_branch *)ASN1_item_new(tpm_branch_it());
+		if (!branch || !sk_tpm_branch_push(key->auth_policy, branch)) {
+			ASN1_item_free((ASN1_VALUE *)branch, tpm_branch_it());
+			return -ENOMEM;
+		}
+		index = pcr->variant == PCR_OR_MISMATCH ? 1 : i;
+		rc = add_pcr(branch->policy, pcr->pcr[index], pcr->size);
+		if (rc)
+			return rc;
+	}
+	return add_command(key->policy, TPM_CC_POLICY_OR, params, p - params);
+}
+
+int policy_payload(int id, const struct pcr_policy *pcr,
+		   const char *steps, const char *options,
+		   char *payload, size_t size, struct key_error *error)
+{
+	unsigned char der[POLICY_LOAD_SIZE / 2], *out = NULL;
+	static const char prefix[] = "load ";
+	const unsigned char *p = der;
+	struct tpm_key *key;
+	size_t len, optlen;
+	char oid[32];
+	int n, rc;
+
+	*error = (struct key_error){ .operation = "read sealed key" };
+	rc = read_key(id, payload, size);
+	if (rc)
+		return rc;
+	error->operation = "decode TPMKey";
+	if (!OPENSSL_hexstr2buf_ex(der, sizeof(der), &len, payload, 0))
+		return -EBADMSG;
+	key = (struct tpm_key *)ASN1_item_d2i(NULL, &p, len, tpm_key_it());
+	rc = -EBADMSG;
+	if (!key || p != der + len || key->policy || key->auth_policy ||
+	    OBJ_obj2txt(oid, sizeof(oid), key->type, 1) <= 0 ||
+	    strcmp(oid, "2.23.133.10.1.5"))
+		goto out;
+
+	error->operation = "encode TPMKey policy";
+	if (pcr)
+		rc = encode_pcr(key, pcr);
+	else if (steps && OPENSSL_hexstr2buf_ex(der, sizeof(der), &len, steps, 0))
+		rc = decode_steps(key, der, len);
+	else
+		rc = -EBADMSG;
+	if (rc)
+		goto out;
+	n = ASN1_item_i2d((ASN1_VALUE *)key, &out, tpm_key_it());
+	if (n <= 0) {
+		rc = -EIO;
+		goto out;
+	}
+
+	rc = -EOVERFLOW;
+	optlen = options ? strlen(options) : 0;
+	if (size < sizeof(prefix) || optlen > size - sizeof(prefix))
+		goto out;
+	memcpy(payload, prefix, sizeof(prefix) - 1);
+	payload += sizeof(prefix) - 1;
+	size -= sizeof(prefix) - 1;
+	if (!OPENSSL_buf2hexstr_ex(payload, size - optlen, NULL, out, n, 0))
+		goto out;
+	if (options)
+		memcpy(payload + 2 * (size_t)n, options, optlen + 1);
+	rc = 0;
+out:
+	OPENSSL_free(out);
+	ASN1_item_free((ASN1_VALUE *)key, tpm_key_it());
+	return rc;
+}
+
+static int read_pcr(const char *path, unsigned char *pcr, struct key_error *error)
+{
+	char hex[2 * SHA256_DIGEST_LENGTH + 2];
+	size_t len;
+	int fd, rc = 0;
+	ssize_t n;
+
+	error->operation = path;
+	fd = open(path, O_RDONLY | O_CLOEXEC);
+	if (fd < 0) {
+		error->unavailable = errno == ENOENT;
+		return -errno;
+	}
+	n = read(fd, hex, sizeof(hex));
+	if (n < 0) {
+		rc = -errno;
+	} else if (n != 2 * SHA256_DIGEST_LENGTH + 1 || hex[n - 1] != '\n') {
+		rc = -EBADMSG;
+	} else {
+		hex[n - 1] = '\0';
+		if (!OPENSSL_hexstr2buf_ex(pcr, SHA256_DIGEST_LENGTH, &len, hex, 0) ||
+		    len != SHA256_DIGEST_LENGTH)
+			rc = -EBADMSG;
+	}
+	return close(fd) ? key_cleanup(error, rc, "close PCR", -errno) : rc;
+}
+
+static int digest_policy(struct pcr_policy *d, const unsigned char *pcrs,
+			 unsigned char *digest)
+{
+	const EVP_MD *hash = d->variant == PCR_DIRECT ? EVP_sha256() : EVP_sha384();
+	unsigned char input[3 * EVP_MAX_MD_SIZE + 4] = {};
+	uint32_t code = htonl(TPM_CC_POLICY_PCR);
+	unsigned int i, size;
+
+	if (!EVP_Digest(pcrs, 2 * SHA256_DIGEST_LENGTH, d->pcr[0], &size, hash, NULL))
+		return -EIO;
+	d->size = size;
+	memcpy(input + size, &code, sizeof(code));
+	memcpy(input + size + 4, selection, sizeof(selection));
+
+	/* Model the other boot with a nonmatching digest, without extending PCRs. */
+	if (d->variant != PCR_DIRECT) {
+		memcpy(d->pcr[1], d->pcr[0], size);
+		d->pcr[0][0] ^= 1;
+	}
+	for (i = 0; i < (d->variant == PCR_DIRECT ? 1U : 2U); i++) {
+		memcpy(input + size + 4 + sizeof(selection), d->pcr[i], size);
+		if (!EVP_Digest(input, 2 * size + 4 + sizeof(selection),
+				d->branch[i], NULL, hash, NULL))
+			return -EIO;
+	}
+	if (d->variant == PCR_DIRECT) {
+		memcpy(digest, d->branch[0], size);
+		return 0;
+	}
+
+	/* PolicyOR hashes the branch digests without the TPM2B lengths. */
+	code = htonl(TPM_CC_POLICY_OR);
+	memcpy(input + size, &code, sizeof(code));
+	memcpy(input + size + 4, d->branch[0], size);
+	memcpy(input + 2 * size + 4, d->branch[1], size);
+	return EVP_Digest(input, 3 * size + 4, digest, NULL, hash, NULL) ? 0 : -EIO;
+}
+
+int pcr_policy(enum pcr_variant variant, unsigned int key_size,
+	       struct pcr_policy *policy, struct key_error *error)
+{
+	unsigned char pcrs[2 * SHA256_DIGEST_LENGTH], digest[EVP_MAX_MD_SIZE];
+	char hex[2 * EVP_MAX_MD_SIZE + 1];
+	int rc;
+
+	*error = (struct key_error){ .operation = "select PCR policy" };
+	if (variant != PCR_DIRECT && variant != PCR_OR && variant != PCR_OR_MISMATCH)
+		return -EINVAL;
+	rc = read_pcr(PCR_BANK "7", pcrs, error);
+	if (!rc)
+		rc = read_pcr(PCR_BANK "11", pcrs + SHA256_DIGEST_LENGTH, error);
+	if (rc)
+		return rc;
+	error->operation = "digest PCR policy";
+	policy->variant = variant;
+	rc = digest_policy(policy, pcrs, digest);
+	if (rc)
+		return rc;
+	error->operation = "encode PCR policy";
+	if (!OPENSSL_buf2hexstr_ex(hex, sizeof(hex), NULL, digest, policy->size, 0))
+		return -EOVERFLOW;
+	rc = snprintf(policy->seal, sizeof(policy->seal),
+		      "new %u keyhandle=40000001 hash=%s policydigest=%s",
+		      key_size, variant == PCR_DIRECT ? "sha256" : "sha384", hex);
+	return rc < 0 || (size_t)rc >= sizeof(policy->seal) ? -EOVERFLOW : 0;
+}
diff --git a/tools/testing/selftests/trusted-keys/policy.h b/tools/testing/selftests/trusted-keys/policy.h
new file mode 100644
index 000000000000..4c80de98c72f
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/policy.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright (C) 2026 Opinsys Oy */
+
+#ifndef TRUSTED_KEYS_POLICY_H
+#define TRUSTED_KEYS_POLICY_H
+
+#include <openssl/evp.h>
+#include "keys.h"
+
+#define SEALED_DATA "06066781050a0105"
+#define POLICY_LOAD_SIZE 4096
+
+enum pcr_variant {
+	PCR_NONE,
+	PCR_DIRECT,
+	PCR_OR,
+	PCR_OR_MISMATCH,
+};
+
+struct pcr_policy {
+	char seal[80 + 2 * EVP_MAX_MD_SIZE];
+	enum pcr_variant variant;
+	unsigned int size;
+	unsigned char pcr[2][EVP_MAX_MD_SIZE];
+	unsigned char branch[2][EVP_MAX_MD_SIZE];
+};
+
+int pcr_policy(enum pcr_variant variant, unsigned int key_size,
+	       struct pcr_policy *policy, struct key_error *error);
+int policy_payload(int id, const struct pcr_policy *pcr,
+		   const char *steps, const char *options,
+		   char *payload, size_t size, struct key_error *error);
+
+#endif
diff --git a/tools/testing/selftests/trusted-keys/validate.c b/tools/testing/selftests/trusted-keys/validate.c
new file mode 100644
index 000000000000..183982e72cae
--- /dev/null
+++ b/tools/testing/selftests/trusted-keys/validate.c
@@ -0,0 +1,320 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (C) 2026 Opinsys Oy */
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <linux/capability.h>
+#include <linux/keyctl.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+#include "dm-crypt.h"
+#include "evm.h"
+#include "lifecycle.h"
+#include "policy.h"
+
+#define LORE "https://lore.kernel.org/r/"
+#define COVER LORE "20261214021420.1799762-1-jarkko@kernel.org/"
+
+#define OWNER "new 32 keyhandle=40000001"
+#define AUTH_VALUE OWNER " blobauth=test policydigest=" \
+	"8fcd2169ab92694e0c633f1ab772842b8241bbc20288981fc7ac1eddc1fddb0e"
+
+/* TPM2B_PUBLIC of the P-256 signer followed by an empty policyRef. */
+#define SIGNER "00560023000b00040040000000100010000300100020" \
+	"eb9b75c3ebaf5b01a4ae674b728216623caf89183b9e5de4cf7d83cf7b9c9846" \
+	"0020ee6bb1a3452878ab388a57a48bbb380d762795729dc0dc39cff1f0d8a0eda33f" \
+	"0000"
+#define AUTHORIZE "a16a30683066a0040202016aa15e045c" SIGNER "0010"
+
+#define SIGNED_KEY OWNER " policydigest=" \
+	"47e2b161cb9e509ae3131c116c2fbdc8190bf40fed44e0532a1b89547c6c3531"
+#define SIGNED_KEY_384 OWNER " hash=sha384 policydigest=" \
+	"d1d43db5256983b205550fffd3123217d18106d59b74512a7f5bf83847e9ff5e" \
+	"5983d8f91dfcdead5c083db102f46c2d"
+
+/*
+ * PolicyCommandCode followed by PolicyAuthorize. The signer signs a SHA-256
+ * aHash, as the TPM uses the nameAlg of keySign and not the session hash.
+ */
+#define SIGNED_BRANCH(cc, r, s) \
+	"3081c7a181c43081c1300ea0040202016ca1060404" cc \
+	"3081aea0040202016aa181a50481a2" SIGNER "0018000b0020" r "0020" s
+#define UNSEAL_BRANCH SIGNED_BRANCH("0000015e", \
+	"c68de4a41636abacdbfe5257de93b9f9600eda4c0b307c96af834910d1378a0e", \
+	"c5e5d7ed625c9090a3d7af591b6437fe51ab09edc940bed7985a08e621a967db")
+#define DUPLICATE_BRANCH_384 SIGNED_BRANCH("0000014b", \
+	"10dd15140719c3963732b46f2614d09a40fc225e805aee760b5a44d23bb7b857", \
+	"1c6d5b1306608788233fbfc2f981b66639fc926b93bbfb340c11ffe9a86b48da")
+#define UNSEAL_BRANCH_384 SIGNED_BRANCH("0000015e", \
+	"7389716dfc0e74f23ad879c15da6ead2046ddf4d1e224c8a3d4dacd326335d89", \
+	"dcfe4e1d28763998361ae60f4d9403ce48cbcb1294ff15cd680cf9eb7f644b4f")
+
+static const char signed_policy[] = AUTHORIZE "a381cd3081ca" UNSEAL_BRANCH;
+static const char signed_alternatives[] =
+	AUTHORIZE "a382019830820194" DUPLICATE_BRANCH_384 UNSEAL_BRANCH_384;
+
+enum test_op {
+	DIRECT_REQUEST,
+	POLICY_RELOAD,
+	CRYPT_ROUNDTRIP,
+	EVM_ROUNDTRIP,
+	MODULE_RELOAD,
+	TPM_REBIND,
+};
+
+struct test {
+	const char *title;
+	const char *url;
+	enum test_op op;
+	const char *payload;
+	const char *policy;
+	const char *options;
+	unsigned int key_size;
+	enum pcr_variant variant;
+	int expected_errno;
+	bool drop_caps;
+	bool no_owner_required;
+};
+
+static int reload_policy(const struct test *test, const struct pcr_policy *pcr,
+			 int *result, struct key_error *error)
+{
+	char load[POLICY_LOAD_SIZE];
+	int id, rc;
+
+	id = seal_key("sealed", pcr ? pcr->seal : test->payload, error);
+	if (id < 0)
+		return id;
+	rc = policy_payload(id, pcr, test->policy, test->options, load,
+			    sizeof(load), error);
+	rc = key_cleanup(error, rc, "unlink sealed key", unlink_key(id));
+	if (rc)
+		return rc;
+	*result = add_key("trusted", "loaded", load);
+	return 0;
+}
+
+static void check_keyring(struct __test_metadata *_metadata, int ring, int key)
+{
+	int id;
+	long n;
+
+	n = syscall(SYS_keyctl, KEYCTL_READ, ring, &id, sizeof(id));
+	ASSERT_LE(0, n) TH_LOG("read session keyring: %m");
+
+	if (!key) {
+		EXPECT_EQ(0, n);
+		return;
+	}
+
+	ASSERT_EQ((long)sizeof(id), n);
+	EXPECT_EQ(key, id);
+}
+
+static void check_request(struct __test_metadata *_metadata, int ring,
+			  int result, int expected_errno)
+{
+	if (result < 0 && result != -expected_errno)
+		TH_LOG("add_key: %s", strerror(-result));
+	if (expected_errno) {
+		EXPECT_EQ(-expected_errno, result);
+		check_keyring(_metadata, ring, 0);
+	} else {
+		EXPECT_LT(0, result);
+		/* A failed request must not leave a key behind either. */
+		check_keyring(_metadata, ring, result > 0 ? result : 0);
+	}
+}
+
+static void check_key(struct __test_metadata *_metadata,
+		      const struct test *test, int ring)
+{
+	struct key_error error = {};
+	struct pcr_policy policy;
+	int result, rc;
+
+	if (test->variant != PCR_NONE || test->op == CRYPT_ROUNDTRIP ||
+	    test->op == EVM_ROUNDTRIP) {
+		rc = pcr_policy(test->variant, test->key_size, &policy, &error);
+		if (rc)
+			goto fail;
+	}
+
+	switch (test->op) {
+	case DIRECT_REQUEST:
+		result = add_key("trusted", "sealed", test->payload);
+		if (result == -ENODEV || result == -ENOKEY)
+			SKIP(return, "TPM trusted keys required");
+		check_request(_metadata, ring, result, test->expected_errno);
+		return;
+	case POLICY_RELOAD:
+		rc = reload_policy(test,
+				   test->variant == PCR_NONE ? NULL : &policy,
+				   &result, &error);
+		if (rc)
+			goto fail;
+		check_request(_metadata, ring, result, test->expected_errno);
+		return;
+	case CRYPT_ROUNDTRIP:
+		rc = crypt_roundtrip(&policy, &error);
+		break;
+	case EVM_ROUNDTRIP:
+		rc = evm_roundtrip(&policy, &error);
+		break;
+	case MODULE_RELOAD:
+	case TPM_REBIND:
+		rc = lifecycle_roundtrip(test->payload, test->op == TPM_REBIND, &error);
+		break;
+	}
+	if (rc)
+		goto fail;
+	check_keyring(_metadata, ring, 0);
+	return;
+fail:
+	if (error.unavailable && !error.cleanup_error)
+		SKIP(return, "%s: %s", error.operation, strerror(-rc));
+	EXPECT_EQ(0, rc) TH_LOG("%s: %s", error.operation, strerror(-rc));
+	if (error.cleanup_error)
+		TH_LOG("%s: %s", error.cleanup, strerror(-error.cleanup_error));
+}
+
+static void run_test(struct __test_metadata *_metadata, const struct test *test,
+		     int *ring)
+{
+	struct __user_cap_data_struct caps[_LINUX_CAPABILITY_U32S_3] = {};
+	const char *owner = getenv("TRUSTED_KEYS_EMPTY_OWNER");
+	const char *vm = getenv("TRUSTED_KEYS_TEST_VM");
+	struct __user_cap_header_struct hdr = {
+		.version = _LINUX_CAPABILITY_VERSION_3,
+	};
+	int rc;
+
+	TH_LOG("%s%s%s", test->title, test->url ? ": " : "", test->url ?: "");
+	rc = access("/dev/tpmrm0", F_OK);
+	if (rc && (errno == ENOENT || errno == EACCES))
+		SKIP(return, "TPM 2.0 required");
+	ASSERT_EQ(0, rc) TH_LOG("access /dev/tpmrm0: %m");
+	if (!test->no_owner_required && (!owner || strcmp(owner, "1")))
+		SKIP(return, "set TRUSTED_KEYS_EMPTY_OWNER=1 for an empty owner auth");
+	if ((test->op == MODULE_RELOAD || test->op == TPM_REBIND) &&
+	    (!vm || strcmp(vm, "1")))
+		SKIP(return, "set TRUSTED_KEYS_TEST_VM=1 only in a disposable VM with a vTPM");
+	if (test->drop_caps) {
+		ASSERT_EQ(0, syscall(SYS_capset, &hdr, caps)) TH_LOG("capset: %m");
+	} else if (test->op != DIRECT_REQUEST) {
+		ASSERT_EQ(0, syscall(SYS_capget, &hdr, caps)) TH_LOG("capget: %m");
+		if (!(caps[CAP_TO_INDEX(CAP_SYS_ADMIN)].effective & CAP_TO_MASK(CAP_SYS_ADMIN)))
+			SKIP(return, "CAP_SYS_ADMIN required to seal under the owner hierarchy");
+	}
+	*ring = syscall(SYS_keyctl, KEYCTL_JOIN_SESSION_KEYRING, NULL);
+	if (*ring < 0 && errno == ENOSYS)
+		SKIP(return, "CONFIG_KEYS required");
+	ASSERT_LT(0, *ring) TH_LOG("join session keyring: %m");
+	check_key(_metadata, test, *ring);
+}
+
+static void clear_keyring(struct __test_metadata *_metadata, int ring)
+{
+	if (ring > 0) {
+		EXPECT_EQ(0, syscall(SYS_keyctl, KEYCTL_CLEAR, ring))
+			TH_LOG("clear session keyring: %m");
+	}
+}
+
+FIXTURE(parent) { int ring; };
+FIXTURE_SETUP(parent) {}
+FIXTURE_TEARDOWN(parent) { clear_keyring(_metadata, self->ring); }
+
+FIXTURE(policy) { int ring; };
+FIXTURE_SETUP(policy) {}
+FIXTURE_TEARDOWN(policy) { clear_keyring(_metadata, self->ring); }
+
+FIXTURE(dm_crypt) { int ring; };
+FIXTURE_SETUP(dm_crypt) {}
+FIXTURE_TEARDOWN(dm_crypt) { clear_keyring(_metadata, self->ring); }
+
+FIXTURE(evm) { int ring; };
+FIXTURE_SETUP(evm) {}
+FIXTURE_TEARDOWN(evm) { clear_keyring(_metadata, self->ring); }
+
+FIXTURE(lifecycle) { int ring; };
+FIXTURE_SETUP(lifecycle) {}
+FIXTURE_TEARDOWN(lifecycle) { clear_keyring(_metadata, self->ring); }
+
+#define KEY_TEST(fixture, id, ...) \
+	static const struct test test_##id = { __VA_ARGS__ }; \
+	TEST_F(fixture, id) \
+	{ \
+		run_test(_metadata, &test_##id, &self->ring); \
+	}
+
+KEY_TEST(parent, 0x01, "Reject a negative ASN.1 parent handle",
+	 LORE "sashiko-outbox-267683@kernel.org/",
+	 .op = DIRECT_REQUEST, .no_owner_required = true,
+	 .payload = "load 3012" SEALED_DATA "02048100000104000400",
+	 .expected_errno = EBADMSG)
+
+KEY_TEST(parent, 0x02, "Reject a redundant leading zero in the parent handle",
+	 LORE "sashiko-outbox-267683@kernel.org/",
+	 .op = DIRECT_REQUEST, .no_owner_required = true,
+	 .payload = "load 3010" SEALED_DATA "0202000104000400",
+	 .expected_errno = EBADMSG)
+
+KEY_TEST(parent, 0x03, "Require CAP_SYS_ADMIN for a hierarchy parent",
+	 LORE "sashiko-outbox-267684@kernel.org/",
+	 .op = DIRECT_REQUEST, .payload = OWNER,
+	 .expected_errno = EPERM, .drop_caps = true)
+
+KEY_TEST(parent, 0x04, "Reject nonzero keyauth for a hierarchy parent",
+	 LORE "sashiko-outbox-267684@kernel.org/",
+	 .op = DIRECT_REQUEST,
+	 .payload = OWNER " keyauth=0100000000000000000000000000000000000000",
+	 .expected_errno = EINVAL)
+
+KEY_TEST(policy, 0x05, "Reject PolicyPassword in a TPMKey file",
+	 LORE "77858cf00a24057d0162c69af4a79308fb739ea8.camel@HansenPartnership.com/",
+	 .op = POLICY_RELOAD, .payload = AUTH_VALUE,
+	 .policy = "a10e300c300aa0040202018ca1020400",
+	 .options = " blobauth=test", .expected_errno = EOPNOTSUPP)
+
+KEY_TEST(policy, 0x06, "Unseal with PolicyAuthValue and blobauth",
+	 LORE "77858cf00a24057d0162c69af4a79308fb739ea8.camel@HansenPartnership.com/",
+	 .op = POLICY_RELOAD, .payload = AUTH_VALUE,
+	 .policy = "a10e300c300aa0040202016ba1020400",
+	 .options = " blobauth=test")
+
+KEY_TEST(policy, 0x07, "Unseal with a signed PolicyAuthorize branch",
+	 LORE "f93c6958f38149d82a46a205e94842cd69209dac.camel@HansenPartnership.com/",
+	 .op = POLICY_RELOAD, .payload = SIGNED_KEY, .policy = signed_policy)
+
+KEY_TEST(dm_crypt, 0x08, "Unlock a dm-crypt volume with PCRs 7 and 11", COVER,
+	 .op = CRYPT_ROUNDTRIP, .key_size = 64, .variant = PCR_DIRECT)
+
+KEY_TEST(dm_crypt, 0x09, "Unlock a dm-crypt volume via SHA-384 PolicyOR recovery", COVER,
+	 .op = CRYPT_ROUNDTRIP, .key_size = 64, .variant = PCR_OR)
+
+KEY_TEST(evm, 0x0a, "Restore an encrypted EVM key under a trusted master", COVER,
+	 .op = EVM_ROUNDTRIP, .key_size = 32, .variant = PCR_DIRECT)
+
+KEY_TEST(policy, 0x0b, "Reject an authPolicy branch with the wrong PolicyOR digest", COVER,
+	 .op = POLICY_RELOAD, .key_size = 64, .variant = PCR_OR_MISMATCH,
+	 .expected_errno = EINVAL)
+
+KEY_TEST(lifecycle, 0x0c, "Recover a sealed key after reloading trusted.ko",
+	 .op = MODULE_RELOAD, .payload = OWNER)
+
+KEY_TEST(lifecycle, 0x0d, "Recover a sealed key after rebinding the TPM driver",
+	 .op = TPM_REBIND, .payload = OWNER)
+
+KEY_TEST(policy, 0x0e, "Unseal with empty policy and authPolicy sequences",
+	 LORE "sashiko-outbox-274039@kernel.org/",
+	 .op = POLICY_RELOAD, .payload = OWNER, .policy = "a1023000a3023000")
+
+KEY_TEST(policy, 0x0f, "Skip a signed Duplicate branch in a SHA-384 policy",
+	 LORE "sashiko-outbox-274075@kernel.org/",
+	 .op = POLICY_RELOAD, .payload = SIGNED_KEY_384,
+	 .policy = signed_alternatives)
+
+TEST_HARNESS_MAIN
-- 
2.47.3

