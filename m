Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118188;
	b=yJ71CPRiDEUzF/EY7QlXPX3fUtL8kvZoR40pE8+lTFJTH4Wq+nK2dqB7TVtGzdqZ9ndN
	 +VL3oPiCdiXh/PkN3W8sUkqkYbfnF7wKnA0Da7AzOi8iCIu7hFXA1bG2kTKrhEzpnx7K3
	 GDlpqWyxoMBIDexvv93IGR256wSYikTmnDkMnxt7/glDHhJkoOoxlmw8qP4oNSGevqRLT
	 e3+T0tnG2YKy7S8OE+0oyYxDn58zF5jiBQsOXFzx1HPiUvwZnOVt5hnE/Rhp9xRnRsf/g
	 U4mtQXDR1ete+0kR1OXBqlAz5zKJVhw2inEmU3koReBE4SZOLUf8stdVebYCYE+tWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O9AYvb+T0w0RnyFz/M93S74V8wnaGipQYbuz0LKXq5o=;
	b=eX9SaGMQSCM0kZCfnIuheWMo55aITe/Qb29Hz4I/IVuhLKz3VCVb8GegW5wWo0dMW7wu
	 cNQQlPWVHNEREnNwVpbR+KBRdymnfDjGfT0GCl9tiBGzzkp9Vbk5fk8aDcYYSzhLFyQBA
	 ryuZzKOaVSx39cD9BtbTFJRKahCtonw1imo8ExN44ZiPOMasMayM8i+RfA8CisZtF9ntu
	 +eVEaRZ3s61e8cSmXwZYwwdDtBxk7YuF8OuxaFACsDGebZNtP8kTCDyepSOHJgK18bXiP
	 mAlMP72Gy5pq3PadzzaQpVJ9zbyHK/JhHCwdR9vNo3bkZAeJwuP1UeHVRoBVjkWaQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WypUsdZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 43FF9606A31A;
	Sat, 12 Dec 2026 23:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WypUsdZR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7E7D01F00936;
	Sat, 12 Dec 2026 23:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118188;
	bh=O9AYvb+T0w0RnyFz/M93S74V8wnaGipQYbuz0LKXq5o=;
	h=From:To:Cc:Subject:Date;
	b=WypUsdZRqeYVCmJ1/2qOn9DzlNCWzae3ITDi43rop9+siTGKtIpVZxCIUFdyvWJ2m
	 KBpnjka/Nab+gvrXP1Mz4ZWbKNqJ0v4CAHuzInmTl0rX688Pbtd8TEEYfdg1d+swkZ
	 PIFVVObPKErdtsm8ksgCBOR6fL+RQZzkedDsxteB4VB99baOAozu4wt7PK4upjo27c
	 pr+M41vW/9nA9nvFdPLAcJEhIUk/ljgGw1UZlZpMtBlF6wPRxOovsbfVQahKJxP1I5
	 Oo6wV6Ccb7LzuufD6D9TH9c1fSD/Flh19tRcZsnHhPZIyC8sl+Yf7AFvzButwZPFoC
	 jpbNWvtAEFbyg==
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
Subject: [PATCH v3] KEYS: keyctl: Introduce optional CONFIG_ASYMMETRIC_KEY_PKEY
Date: Sun, 13 Dec 2026 01:26:52 +0200
Message-ID: <20261212232652.4115402-1-jarkko@kernel.org>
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

Many kernels need in-kernel signature verification but do not need to
expose KEYCTL_PKEY_* operations on asymmetric keys to unprivileged
processes. Enabling CONFIG_ASYMMETRIC_KEY_TYPE currently does both.

Make these operations opt-in through CONFIG_ASYMMETRIC_KEY_PKEY, which
depends on CONFIG_ASYMMETRIC_KEY_TYPE and selects CONFIG_KEYCTL_PKEY.
Require the new option for the PKCS#8 private key parser. When it is
disabled, omit the keyctl() callbacks and stop selecting CRYPTO_AKCIPHER
from the public key subtype. In-kernel verification uses CRYPTO_SIG.

The Turris Omnia and MOX drivers use their own signing key type. Let
TURRIS_SIGNING_KEY select KEYCTL_PKEY so neither driver needs
ASYMMETRIC_KEY_TYPE.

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
v2: https://lore.kernel.org/keyrings/20261212212049.3904104-1-jarkko@kernel.org/
v1: https://lore.kernel.org/keyrings/20261211181216.963169-1-jarkko@kernel.org/
---
 crypto/asymmetric_keys/Kconfig           | 20 ++++++++++++++-
 crypto/asymmetric_keys/asymmetric_keys.h |  3 ---
 crypto/asymmetric_keys/asymmetric_type.c | 25 +++++++++++++++++--
 crypto/asymmetric_keys/public_key.c      |  4 +++
 crypto/asymmetric_keys/signature.c       | 31 ------------------------
 drivers/firmware/Kconfig                 |  1 -
 drivers/platform/cznic/Kconfig           |  3 +--
 include/crypto/public_key.h              |  3 ---
 security/keys/Kconfig                    |  3 +++
 security/keys/Makefile                   |  2 +-
 security/keys/internal.h                 |  2 +-
 security/keys/keyctl.c                   |  2 +-
 12 files changed, 53 insertions(+), 46 deletions(-)

diff --git a/crypto/asymmetric_keys/Kconfig b/crypto/asymmetric_keys/Kconfig
index ca2c11f82e32..9a5f0dab74ff 100644
--- a/crypto/asymmetric_keys/Kconfig
+++ b/crypto/asymmetric_keys/Kconfig
@@ -10,11 +10,28 @@ menuconfig ASYMMETRIC_KEY_TYPE

 if ASYMMETRIC_KEY_TYPE

+config ASYMMETRIC_KEY_PKEY
+	bool "Asymmetric key operations via keyctl()"
+	select KEYCTL_PKEY
+	help
+	  Allow unprivileged processes to query asymmetric keys and use them
+	  to encrypt, decrypt, sign and verify data through keyctl().
+
+	  Private-key operations are supported only with RSA and are not
+	  hardened against timing attacks. This interface is not suitable
+	  for security-critical use.
+
+	  Say Y if you use the iwd wireless daemon. In-kernel signature
+	  verification, such as module and kexec signature verification,
+	  does not require this option.
+
+	  If unsure, say N.
+
 config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
 	tristate "Asymmetric public-key crypto algorithm subtype"
 	select MPILIB
 	select CRYPTO_HASH_INFO
-	select CRYPTO_AKCIPHER
+	select CRYPTO_AKCIPHER if ASYMMETRIC_KEY_PKEY
 	select CRYPTO_SIG
 	select CRYPTO_HASH
 	help
@@ -37,6 +54,7 @@ config X509_CERTIFICATE_PARSER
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
index 16a7ae16593c..0ff8073dc908 100644
--- a/crypto/asymmetric_keys/asymmetric_type.c
+++ b/crypto/asymmetric_keys/asymmetric_type.c
@@ -565,8 +565,26 @@ static struct key_restriction *asymmetric_lookup_restriction(
 	return ret;
 }

-int asymmetric_key_eds_op(struct kernel_pkey_params *params,
-			  const void *in, void *out)
+#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
+static int query_asymmetric_key(const struct kernel_pkey_params *params,
+				struct kernel_pkey_query *info)
+{
+	const struct asymmetric_key_subtype *subtype;
+	struct key *key = params->key;
+
+	if (key->type != &key_type_asymmetric)
+		return -EINVAL;
+	subtype = asymmetric_key_subtype(key);
+	if (!subtype || !key->payload.data[0])
+		return -EINVAL;
+	if (!subtype->query)
+		return -EOPNOTSUPP;
+
+	return subtype->query(params, info);
+}
+
+static int asymmetric_key_eds_op(struct kernel_pkey_params *params,
+				 const void *in, void *out)
 {
 	const struct asymmetric_key_subtype *subtype;
 	struct key *key = params->key;
@@ -603,6 +621,7 @@ static int asymmetric_key_verify_signature(struct kernel_pkey_params *params,

 	return verify_signature(params->key, &sig);
 }
+#endif

 struct key_type key_type_asymmetric = {
 	.name			= "asymmetric",
@@ -614,9 +633,11 @@ struct key_type key_type_asymmetric = {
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

diff --git a/crypto/asymmetric_keys/public_key.c b/crypto/asymmetric_keys/public_key.c
index d71747d93b2c..06e33c075c54 100644
--- a/crypto/asymmetric_keys/public_key.c
+++ b/crypto/asymmetric_keys/public_key.c
@@ -167,6 +167,7 @@ static u8 *pkey_pack_u32(u8 *dst, u32 val)
 	return dst + sizeof(val);
 }

+#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
 /*
  * Query information about a key.
  */
@@ -371,6 +372,7 @@ static int software_key_eds_op(struct kernel_pkey_params *params,
 	pr_devel("<==%s() = %d\n", __func__, ret);
 	return ret;
 }
+#endif

 /*
  * Verify a signature using a public key.
@@ -464,8 +466,10 @@ struct asymmetric_key_subtype public_key_subtype = {
 	.name_len		= sizeof("public_key") - 1,
 	.describe		= public_key_describe,
 	.destroy		= public_key_destroy,
+#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
 	.query			= software_key_query,
 	.eds_op			= software_key_eds_op,
+#endif
 	.verify_signature	= public_key_verify_signature_2,
 };
 EXPORT_SYMBOL_GPL(public_key_subtype);
diff --git a/crypto/asymmetric_keys/signature.c b/crypto/asymmetric_keys/signature.c
index a5ac7a53b670..784cada449e4 100644
--- a/crypto/asymmetric_keys/signature.c
+++ b/crypto/asymmetric_keys/signature.c
@@ -12,7 +12,6 @@
 #include <linux/export.h>
 #include <linux/err.h>
 #include <linux/slab.h>
-#include <linux/keyctl.h>
 #include <crypto/public_key.h>
 #include <keys/user-type.h>
 #include "asymmetric_keys.h"
@@ -35,36 +34,6 @@ void public_key_signature_free(struct public_key_signature *sig)
 }
 EXPORT_SYMBOL_GPL(public_key_signature_free);

-/**
- * query_asymmetric_key - Get information about an asymmetric key.
- * @params: Various parameters.
- * @info: Where to put the information.
- */
-int query_asymmetric_key(const struct kernel_pkey_params *params,
-			 struct kernel_pkey_query *info)
-{
-	const struct asymmetric_key_subtype *subtype;
-	struct key *key = params->key;
-	int ret;
-
-	pr_devel("==>%s()\n", __func__);
-
-	if (key->type != &key_type_asymmetric)
-		return -EINVAL;
-	subtype = asymmetric_key_subtype(key);
-	if (!subtype ||
-	    !key->payload.data[0])
-		return -EINVAL;
-	if (!subtype->query)
-		return -ENOTSUPP;
-
-	ret = subtype->query(params, info);
-
-	pr_devel("<==%s() = %d\n", __func__, ret);
-	return ret;
-}
-EXPORT_SYMBOL_GPL(query_asymmetric_key);
-
 /**
  * verify_signature - Initiate the use of an asymmetric key to verify a signature
  * @key: The asymmetric key to verify against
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
diff --git a/include/crypto/public_key.h b/include/crypto/public_key.h
index 4c5199b20338..96473f3f6605 100644
--- a/include/crypto/public_key.h
+++ b/include/crypto/public_key.h
@@ -103,9 +103,6 @@ static inline int restrict_link_by_digsig(struct key *dest_keyring,
 }
 #endif

-extern int query_asymmetric_key(const struct kernel_pkey_params *,
-				struct kernel_pkey_query *);
-
 extern int verify_signature(const struct key *,
 			    const struct public_key_signature *);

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

