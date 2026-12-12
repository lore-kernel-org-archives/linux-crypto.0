Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110640;
	b=zdlOJfd+1qZavfCcqWmUladbYMmgxepVCCEC+Hie61jih9lV2wVOOpzF6lazIOW70egm
	 Zv8CaszwoP1ubd3gpnrj1Z4gmDP8vji0mo/axZJAVo/W5kIRgiiCXKk3uox7roAcQYm8q
	 rpYQ4yQnfPR2Gn+C8VIKkSISPdtkwTqoYg/MGQDgm8LBz2bqMh3Y9b5g2Q60/gTogojpA
	 s2sFKIhpTjuk96l1+715HsYaOxqLnZU5hu70KCxCkvQz8cZ23+96AiKukQgtLf6xAczI+
	 /18FcRKeKgvI8RL6G8m/DRaw39T3NqJuH5qBE0wyuB6IyzZeFEfaIkVoXTFlFeYZUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JO5Ri0duyW2x3JdLpoAccFd53Wcsx7icEYGgYIFoNzA=;
	b=pzxzQi25gcWnSeAqdKKaLGVDWmYJP6WIRdIammRxyeSVe6ctmdycCOnhkshzuezEfstD
	 7fuW9C4KXz6sedy9BWxqOUCfopbduPkjZvQGgdMjZsHgo5gUCigVGbxw/dviKZsv/JX4/
	 6ezBGtb0sB+S7lOKq1uG6iBEGzlr0jXjPWjOo3pT8Y/KGLzYo+AhP7CeQ8M8WrzeMMYxO
	 517YevgGE+u+nAzzbyJENDRmtLWCX4fKzjMzP2+9QnboYwcX/67PkUCAZhAUICLZuRM0T
	 rfKsf/MtAsxvQuGbQ/ZI3sQKoKjPs9CzzS6St8L38DQxJsDmayMmxjp3mvzSvRQwDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YX1+9fo/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6C9BC606A31A;
	Sat, 12 Dec 2026 21:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX1+9fo/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 898BF1F00936;
	Sat, 12 Dec 2026 21:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797110640;
	bh=JO5Ri0duyW2x3JdLpoAccFd53Wcsx7icEYGgYIFoNzA=;
	h=From:To:Cc:Subject:Date;
	b=YX1+9fo/933e2oqbEIkooqmel7wmElZ3un4ZGQFENZOogIokFyr4qBUDS7vu0Xdmu
	 assM86kBtNUD4pHSPSb3ur87gHno3O4FPs2/ZGpH99+doMJsJHVJpg8tnaoib70J8Y
	 ViuNMdeCZRggXQeUhk3IIUs/SBv290uwUU/VDhP0Kg1a8rFsZ49bZ60v14zlsBiWsU
	 olUt0/W9FcrdjUrcxL13UGClgHrvAiGNO7u3uCAI/vp4HP8QPpduK0zOUHTlNVl91E
	 jWBTx9GY79FzqlJRjrGhP63fCq3UGLlc1Y1HI2N3J/82b0X64MpMd7SyerlwbjbHHx
	 quYor67D/152g==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Ignat Korchagin <ignat@linux.win>,
	James Morris <jmorris@namei.org>,
	Lukas Wunner <lukas@wunner.de>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH v2] KEYS: keyctl: Introduce optional CONFIG_ASYMMETRIC_KEY_PKEY
Date: Sat, 12 Dec 2026 23:20:48 +0200
Message-ID: <20261212212049.3904104-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the sake of reduced attack surface, make CONFIG_ASYMMETRIC_KEY depend
on opt-in CONFIG_ASYMMETRIC_KEY_PKEY, which exposes the public key
operations for the asymmetric keys.

Updates on affected subsystems:

1. Turris Omnia and MOX drivers depend now on CONFIG_KEY_PKEY, which
   exposes only the public key operations.
2. PKCS#8 private key parser depends on CONFIG_ASYMMETRIC_KEY_PKEY, which
   selects CONFIG_KEY_PKEY.

Cc: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-security-module@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ignat Korchagin <ignat@linux.win>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Lukas Wunner <lukas@wunner.de>
Cc: "Marek Behún" <kabel@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
v1: https://lore.kernel.org/keyrings/20261211181216.963169-1-jarkko@kernel.org/
---
 crypto/asymmetric_keys/Kconfig           | 14 ++++++++++++++
 crypto/asymmetric_keys/asymmetric_keys.h |  3 ---
 crypto/asymmetric_keys/asymmetric_type.c |  8 ++++++--
 drivers/firmware/Kconfig                 |  1 -
 drivers/platform/cznic/Kconfig           |  3 +--
 security/keys/Kconfig                    |  3 +++
 security/keys/Makefile                   |  2 +-
 security/keys/internal.h                 |  2 +-
 security/keys/keyctl.c                   |  2 +-
 9 files changed, 27 insertions(+), 11 deletions(-)

diff --git a/crypto/asymmetric_keys/Kconfig b/crypto/asymmetric_keys/Kconfig
index ca2c11f82e32..e09c8721156c 100644
--- a/crypto/asymmetric_keys/Kconfig
+++ b/crypto/asymmetric_keys/Kconfig
@@ -10,6 +10,19 @@ menuconfig ASYMMETRIC_KEY_TYPE

 if ASYMMETRIC_KEY_TYPE

+config ASYMMETRIC_KEY_PKEY
+	bool "keyctl() public-key operations on asymmetric keys"
+	select KEYCTL_PKEY
+	help
+	  Allow userspace to query, encrypt, decrypt, sign and verify with
+	  asymmetric keys through keyctl(). Say Y if you use iwd as the
+	  wireless daemon.
+
+	  In-kernel signature verification, such as module and kexec
+	  verification, does not require this option.
+
+	  If unsure, say N.
+
 config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
 	tristate "Asymmetric public-key crypto algorithm subtype"
 	select MPILIB
@@ -37,6 +50,7 @@ config X509_CERTIFICATE_PARSER
 config PKCS8_PRIVATE_KEY_PARSER
 	tristate "PKCS#8 private key parser"
 	depends on ASYMMETRIC_PUBLIC_KEY_SUBTYPE
+	depends on ASYMMETRIC_KEY_PKEY
 	select ASN1
 	select OID_REGISTRY
 	help
diff --git a/crypto/asymmetric_keys/asymmetric_keys.h b/crypto/asymmetric_keys/asymmetric_keys.h
index dc854cb737fb..4510260250ce 100644
--- a/crypto/asymmetric_keys/asymmetric_keys.h
+++ b/crypto/asymmetric_keys/asymmetric_keys.h
@@ -12,6 +12,3 @@ extern struct asymmetric_key_id *asymmetric_key_hex_to_key_id(const char *id);
 extern int __asymmetric_key_hex_to_key_id(const char *id,
 					  struct asymmetric_key_id *match_id,
 					  size_t hexlen);
-
-extern int asymmetric_key_eds_op(struct kernel_pkey_params *params,
-				 const void *in, void *out);
diff --git a/crypto/asymmetric_keys/asymmetric_type.c b/crypto/asymmetric_keys/asymmetric_type.c
index 16a7ae16593c..955e76d8787d 100644
--- a/crypto/asymmetric_keys/asymmetric_type.c
+++ b/crypto/asymmetric_keys/asymmetric_type.c
@@ -565,8 +565,9 @@ static struct key_restriction *asymmetric_lookup_restriction(
 	return ret;
 }

-int asymmetric_key_eds_op(struct kernel_pkey_params *params,
-			  const void *in, void *out)
+#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
+static int asymmetric_key_eds_op(struct kernel_pkey_params *params,
+				 const void *in, void *out)
 {
 	const struct asymmetric_key_subtype *subtype;
 	struct key *key = params->key;
@@ -603,6 +604,7 @@ static int asymmetric_key_verify_signature(struct kernel_pkey_params *params,

 	return verify_signature(params->key, &sig);
 }
+#endif

 struct key_type key_type_asymmetric = {
 	.name			= "asymmetric",
@@ -614,9 +616,11 @@ struct key_type key_type_asymmetric = {
 	.destroy		= asymmetric_key_destroy,
 	.describe		= asymmetric_key_describe,
 	.lookup_restriction	= asymmetric_lookup_restriction,
+#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
 	.asym_query		= query_asymmetric_key,
 	.asym_eds_op		= asymmetric_key_eds_op,
 	.asym_verify_signature	= asymmetric_key_verify_signature,
+#endif
 };
 EXPORT_SYMBOL_GPL(key_type_asymmetric);

diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
index a3399b6c5b37..290e9c7df5c9 100644
--- a/drivers/firmware/Kconfig
+++ b/drivers/firmware/Kconfig
@@ -225,7 +225,6 @@ config TURRIS_MOX_RWTM_KEYCTL
 	bool "Turris Mox rWTM ECDSA message signing"
 	default y
 	depends on KEYS
-	depends on ASYMMETRIC_KEY_TYPE
 	select CZNIC_PLATFORMS
 	select TURRIS_SIGNING_KEY
 	help
diff --git a/drivers/platform/cznic/Kconfig b/drivers/platform/cznic/Kconfig
index 61cff5f7e02e..850319fb8c67 100644
--- a/drivers/platform/cznic/Kconfig
+++ b/drivers/platform/cznic/Kconfig
@@ -80,7 +80,6 @@ config TURRIS_OMNIA_MCU_KEYCTL
 	bool "Turris Omnia MCU ECDSA message signing"
 	default y
 	depends on KEYS
-	depends on ASYMMETRIC_KEY_TYPE
 	depends on TURRIS_OMNIA_MCU_GPIO
 	select TURRIS_SIGNING_KEY
 	help
@@ -93,6 +92,6 @@ endif # TURRIS_OMNIA_MCU
 config TURRIS_SIGNING_KEY
 	tristate
 	depends on KEYS
-	depends on ASYMMETRIC_KEY_TYPE
+	select KEYCTL_PKEY

 endif # CZNIC_PLATFORMS
diff --git a/security/keys/Kconfig b/security/keys/Kconfig
index 3f64d60d0f8a..c0cd894d306c 100644
--- a/security/keys/Kconfig
+++ b/security/keys/Kconfig
@@ -22,6 +22,9 @@ menuconfig KEYS

 if KEYS

+config KEYCTL_PKEY
+	bool
+
 config KEYS_REQUEST_CACHE
 	bool "Enable temporary caching of the last request_key() result"
 	help
diff --git a/security/keys/Makefile b/security/keys/Makefile
index 5f40807f05b3..aafd28f7ee2f 100644
--- a/security/keys/Makefile
+++ b/security/keys/Makefile
@@ -22,7 +22,7 @@ obj-$(CONFIG_PROC_FS) += proc.o
 obj-$(CONFIG_SYSCTL) += sysctl.o
 obj-$(CONFIG_PERSISTENT_KEYRINGS) += persistent.o
 obj-$(CONFIG_KEY_DH_OPERATIONS) += dh.o
-obj-$(CONFIG_ASYMMETRIC_KEY_TYPE) += keyctl_pkey.o
+obj-$(CONFIG_KEYCTL_PKEY) += keyctl_pkey.o

 #
 # Key types
diff --git a/security/keys/internal.h b/security/keys/internal.h
index 4cf6b8070227..1821ba1165c1 100644
--- a/security/keys/internal.h
+++ b/security/keys/internal.h
@@ -316,7 +316,7 @@ static inline long compat_keyctl_dh_compute(
 #endif
 #endif

-#ifdef CONFIG_ASYMMETRIC_KEY_TYPE
+#ifdef CONFIG_KEYCTL_PKEY
 extern long keyctl_pkey_query(key_serial_t,
 			      const char __user *,
 			      struct keyctl_pkey_query __user *);
diff --git a/security/keys/keyctl.c b/security/keys/keyctl.c
index 22cdec278768..8a905e6d54a7 100644
--- a/security/keys/keyctl.c
+++ b/security/keys/keyctl.c
@@ -28,7 +28,7 @@ static const unsigned char keyrings_capabilities[2] = {
 	[0] = (KEYCTL_CAPS0_CAPABILITIES |
 	       (IS_ENABLED(CONFIG_PERSISTENT_KEYRINGS)	? KEYCTL_CAPS0_PERSISTENT_KEYRINGS : 0) |
 	       (IS_ENABLED(CONFIG_KEY_DH_OPERATIONS)	? KEYCTL_CAPS0_DIFFIE_HELLMAN : 0) |
-	       (IS_ENABLED(CONFIG_ASYMMETRIC_KEY_TYPE)	? KEYCTL_CAPS0_PUBLIC_KEY : 0) |
+	       (IS_ENABLED(CONFIG_KEYCTL_PKEY)		? KEYCTL_CAPS0_PUBLIC_KEY : 0) |
 	       (IS_ENABLED(CONFIG_BIG_KEYS)		? KEYCTL_CAPS0_BIG_KEY : 0) |
 	       KEYCTL_CAPS0_INVALIDATE |
 	       KEYCTL_CAPS0_RESTRICT_KEYRING |
--
2.47.3

