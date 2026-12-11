Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012957;
	b=hcpu7F/Ca85r+xQzytSxOcQxq2WcAfpmunizEScF6W/auIM3auWkQA/qkh7TlttZb/x0
	 kHz5i29UAyPGfIYF4ZgkwPqXhgDYphxq5wL7d7Y2pIEkhWatWrnSg5MGSQDCLguQbofRl
	 tPuceOW5iXaW96dnXIIvnp7VlMNMquOmqEfpGUjtzq+cbPrt/tSXM7WLzyWHP5FC806sQ
	 xMYk/yrjnz2Kopi5GkvLLyTJlXnUkraNjA9ysc8NG55OsTxQrRGCe1GS96e1wZ/BZfMRW
	 Jc9FWrS647tOmoPe9tSHODsVVVZYetPs34WK8A9qYDSItybOPMGKRShGjstXdLWjxBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uFp9+KjlyBZvZ+E4s5fvMt4SlgnDPgsDc2LvRwsCUDE=;
	b=ap8XmHLXj22wJPJU97nHHf1aWrwdjZjiQvRZIgxnVlPEFhdjvXM975ol+27opV/j4wLy
	 cFKqoZXOAAXJqWYEkeZcbbnOBYLTqoJEtzAh9WLes335X8hEAg/EJhv8STmbGaZsoGnVV
	 UTyayKpB9YHJB7JxC9OhG9WP3auFpdJSzxyeB+M89Iw4LVZR2rKPAE0p/w9R7TW2n2izq
	 ja4EGBq2R7oi4iLy5BNjY91ZgEt7uXQkdNNtOuuK+P+76sVFGEWLnU8RPSag3cypfkPzW
	 HviQ73A+1QKbzdGDGd9EIdGOARYhwKJQiPXODJCjcIm+3qcQ3iQ49V3U2LRGuqz5j8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsZgYdKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 49F25606A31A;
	Fri, 11 Dec 2026 18:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsZgYdKl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5D6431F01563;
	Fri, 11 Dec 2026 18:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797012956;
	bh=uFp9+KjlyBZvZ+E4s5fvMt4SlgnDPgsDc2LvRwsCUDE=;
	h=From:To:Cc:Subject:Date;
	b=jsZgYdKlAQL4AgoRmDKfSKR/ZAFuAkkXyQtkWKEM4EK8ULacA/P2TbBz16qqmAmdq
	 tV4zqkvIIx2WZtSRQ73qYt3Qr51u0vAToMnKfWmwNT2SXfYU4y9ZtDDJegMz5jcLG7
	 6SUFWs/pGPLrbGv8njCT+X8Q3xuTqKkJlB2VpvZlDU6UYT8ycFIXk+aEhm8NNRgd4V
	 oTKeDdv2GQdt13e8ioh0meExOU/1I7gjq5n/zKtCwvQpqhR66cU7jd05Rxrm7OtIoI
	 CO1DkCiKXxhnWbQlTlXrSymt6XF8j2zdM+vSR6iFe27vXdNyQsUpYrNi51Tz4ocNZr
	 bAL2bN+X35UeQ==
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
Subject: [PATCH] KEYS: keyctl: Decouple public key operations
Date: Fri, 11 Dec 2026 20:12:16 +0200
Message-ID: <20261211181216.963169-1-jarkko@kernel.org>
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

Turris Omnia routers can have an ECDSA-P256 key burned into MCU's flash.
The private key has been by the physical construction made  unreadable by
the CPU. The board provides operations for signing and public key retrieval
through I2C bus, which are in turn enabled by Turris Omnia MCU driver to be
keyctl accessible.

Asymmetric keys and Turris Omnia MCU driver have kconfig-tie only for the
sake of providing keyctl pkey operations but have otherwise very little to
do with each other. Therefore, it makes sense cut this tie with a kconfig
flag, to which both subsystems can then depend on.

Introduce a hidden kconfig flag CONFIG_KEYCTL_PKEY controlling the
inclusion of public key operations:

	-obj-$(CONFIG_ASYMMETRIC_KEY_TYPE) += keyctl_pkey.o
	+obj-$(CONFIG_KEYCTL_PKEY) += keyctl_pkey.o

Introduce also a kconfig flag CONFIG_ASYMMETRIC_KEY_PKEY, which gates
keyctl pkey operations from asymmetric keys, and is off-by-default.

On the other side, CONFIG_TURRIS_SIGNING_KEY selects CONFIG_KEYCTL_KEY
i.e., it'll be on-by-default.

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
I reset acks and nacks for the sake of factchecking what I wrote
about Turris Omnia routers.
 crypto/asymmetric_keys/Kconfig           | 11 +++++++++++
 crypto/asymmetric_keys/asymmetric_keys.h |  2 ++
 crypto/asymmetric_keys/asymmetric_type.c |  4 ++++
 drivers/firmware/Kconfig                 |  1 -
 drivers/platform/cznic/Kconfig           |  3 +--
 security/keys/Kconfig                    |  3 +++
 security/keys/Makefile                   |  2 +-
 security/keys/internal.h                 |  2 +-
 security/keys/keyctl.c                   |  2 +-
 9 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/crypto/asymmetric_keys/Kconfig b/crypto/asymmetric_keys/Kconfig
index ca2c11f82e32..0afb5e01390a 100644
--- a/crypto/asymmetric_keys/Kconfig
+++ b/crypto/asymmetric_keys/Kconfig
@@ -10,6 +10,17 @@ menuconfig ASYMMETRIC_KEY_TYPE

 if ASYMMETRIC_KEY_TYPE

+config ASYMMETRIC_KEY_PKEY
+	bool "Asymmetric key keyctl public-key operations"
+	select KEYCTL_PKEY
+	help
+	  This option exposes keyctl public-key operations (query, encrypt,
+	  decrypt, sign, and verify) on asymmetric keys to userspace.
+	  In-kernel signature verification (such as module and kexec
+	  verification) does not require this option.
+
+	  If you are unsure as to whether this is required, answer N.
+
 config ASYMMETRIC_PUBLIC_KEY_SUBTYPE
 	tristate "Asymmetric public-key crypto algorithm subtype"
 	select MPILIB
diff --git a/crypto/asymmetric_keys/asymmetric_keys.h b/crypto/asymmetric_keys/asymmetric_keys.h
index dc854cb737fb..7b669f41f297 100644
--- a/crypto/asymmetric_keys/asymmetric_keys.h
+++ b/crypto/asymmetric_keys/asymmetric_keys.h
@@ -13,5 +13,7 @@ extern int __asymmetric_key_hex_to_key_id(const char *id,
 					  struct asymmetric_key_id *match_id,
 					  size_t hexlen);

+#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
 extern int asymmetric_key_eds_op(struct kernel_pkey_params *params,
 				 const void *in, void *out);
+#endif
diff --git a/crypto/asymmetric_keys/asymmetric_type.c b/crypto/asymmetric_keys/asymmetric_type.c
index 16a7ae16593c..8b8a75b70527 100644
--- a/crypto/asymmetric_keys/asymmetric_type.c
+++ b/crypto/asymmetric_keys/asymmetric_type.c
@@ -565,6 +565,7 @@ static struct key_restriction *asymmetric_lookup_restriction(
 	return ret;
 }

+#ifdef CONFIG_ASYMMETRIC_KEY_PKEY
 int asymmetric_key_eds_op(struct kernel_pkey_params *params,
 			  const void *in, void *out)
 {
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

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
prerequisite-patch-id: 214edeb98b3d5beffec5ac0686cd2de282fcc0df
prerequisite-patch-id: 267b58316a3a3d09f6913ad1f6b566f8172cb37a
prerequisite-patch-id: 97debb4d4edfa31f461c4be499d1804e69539eb3
prerequisite-patch-id: 40f9157f8c0d47ba04af4691f854e049937e40f7
prerequisite-patch-id: 558af91eec8647402599ecb8ab8b360f1a6e1bad
prerequisite-patch-id: e157c0984701564ff303023ff90a876ae70cd531
prerequisite-patch-id: e2a4be5d4a75b4d6ce197a311770429b733e6cd0
prerequisite-patch-id: bf0804e7867d18b9f711daa0818232e83e59f16a
prerequisite-patch-id: b53414dbebc8c5abfbd02b4f14024474d2fe0e1c
prerequisite-patch-id: 15b1bb8191e4798e459293fb6856f3b8ec739948
prerequisite-patch-id: f657d50fac346253572fcd19cdf1bb787cb32198
prerequisite-patch-id: d73af3e4137c06091f28c3066d150f0680668d83
prerequisite-patch-id: 1aad87676c139f4dc4714658586f489bed731b82
prerequisite-patch-id: f2f8639954fc900f818f479b7329bc733a952e07
prerequisite-patch-id: e85b71d968559d55ae1070f745262e8c8bfe0e38
prerequisite-patch-id: 87d163d817f4099587dd4303ea25c126b4361446
prerequisite-patch-id: 8dbc6e5ba255ced99f9510767380ee9085a48e7c
prerequisite-patch-id: b1bdc9f15313791b77a3aaf58488ef43a54fad66
prerequisite-patch-id: e9605dfd0f649e4b7449450a5704b30367827efe
prerequisite-patch-id: 1ff109e3d16acea787e1edd81265544de25e466a
prerequisite-patch-id: 13257289266d34e7c1ea6b71b29284169a0ca7d9
prerequisite-patch-id: 79016fbcce74bf703db5ce78ac7c257deeb481d2
prerequisite-patch-id: f1dd3eb1b7017721f5af06f8be5c65a52ec0e8a8
prerequisite-patch-id: 78e1da9ef17aedac90d59fba21f0c73cdfe4e6fc
prerequisite-patch-id: 0fecaa43a41881e50bb925f3aa8a9be9c1fe3872
prerequisite-patch-id: ebacaba266dc2da3e20aa7aa0a6a3e2b155bbadb
prerequisite-patch-id: e1a42f95882600cd080d609396d398056c85006b
prerequisite-patch-id: 6c4ed3b94dccd253f54ff89bde890043d8834604
prerequisite-patch-id: 5e5e506d17bb6447e83fcc2e50f279de7fe6e799
prerequisite-patch-id: 9f3b0e18dec3cac99a4f9a376e2c3eee997a725f
prerequisite-patch-id: f5bf47180149dd0fa328e1fc3f03a6c59fd64b3a
prerequisite-patch-id: 94b802cf37e96ac1cdb8464346b99532218e75d4
--
2.47.3

