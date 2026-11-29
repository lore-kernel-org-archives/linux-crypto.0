Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982667;
	b=kE39AfzU1U5KtDk8EiIGbminBoOj+qjiQk1tr1TeonAuxTPFuOEX/vNzJodFOfI9K5XF
	 cdOMcR2w6HhGeS2/vOFBtZfsJbowZfzMfalk7nQIbR+JWJrlywk82KnRWKwhDk5hgtKyN
	 8q9qfGT29Wh/y4ffbsr9JyZ2JqhC5hm4QsUOr/87WZuSNKvbV+dU0vzd3M/5Q6D0QEFXP
	 ndVSG0steq5tGJmJH8R+5b0WgvNz0Sc1K2pbcOPzMbaF+tv4670gm/GZnXT9/kbqfADIs
	 el5HJpUrDx/loqfbeRuKwWJbV823H3q0vZo43SO2WM7048lnnZ8wsgKmjnRmpGdDR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ghybjBn3omYbn9b8gHkWRNdxrjZtbTNj/27eB+eQfVs=;
	b=N6EKebUk6zu2ELV769ufhPP27Lnb00q1LmvIX1aIiHDwY+RROpItlSm/UXiKLT2h08Iy
	 aQLbW5K+7NkbWHs65aoPZPSeRlkXP++YddGg7L+v6tlsM7jrw0JdPDiHgZZEPa2UunEke
	 KYRi60DDQ1heyH7iCciobSGWv9ft3Zb+cQ/3hXkP5tC5+wNHWTBU5c7U3kITW/7R+s0qR
	 j+4toZbsXAE/Jr95MvOIGJcVjpX0lEAchGyHDM0NeiPtvMVJCBqVpEJkJIkkKKT95bUPm
	 MqLIOZ7KRXYCzknf+/0reCokWtTy/uQZAEMRxScA3ejdDdjCZpCclyS9Q3CPXHjTuKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZ4vButJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8336A606A327
	for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 20:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZ4vButJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014661F00899;
	Sun, 29 Nov 2026 20:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795982667;
	bh=ghybjBn3omYbn9b8gHkWRNdxrjZtbTNj/27eB+eQfVs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dZ4vButJ6PCRwzP39AjiF8uUY7VteUDIvY9Za5vdVJXsUnj9ssLzznVJuS0AhZFHg
	 0tpf6En1sCVkVCTZLx1hJVDDiIY3cyM8k+oiQFzRK0RPndDtDQw+pcRaCmQG4DIQTV
	 OnhMK/vuMMqg4M5Jhbg/JTwWi3CakrMIEriso6RPgZtj2W512vDoLQjXeR23ngnDn0
	 gFOAxNtcyzlvuyWRrV8gw3If7Y2jLh4d9vsmimMaFkTAGGX1aCaEZgIpJ3IiT59QlI
	 ALrybIJwFPjCY8MOanHilYIJoYs8SiZ68zSElKWaBJOGydrs8bX13uDDF0leGs00SW
	 7m6i8Z2cYKKiA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	x86@kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 11/11] crypto: x86/aesni-intel - Remove empty module
Date: Sun, 29 Nov 2026 12:02:45 -0800
Message-ID: <20261129200245.146503-12-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129200245.146503-1-ebiggers@kernel.org>
References: <20261129200245.146503-1-ebiggers@kernel.org>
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

Since all x86 optimized AES code has been migrated into lib/crypto/,
remove the now-empty aesni-intel module.  All its functionality is now
provided by the aes module (CONFIG_CRYPTO_AES) when the mode-specific
kconfigs are enabled (CONFIG_CRYPTO_XTS, etc.).

Make CRYPTO_AES_NI_INTEL a transitional symbol that enables CRYPTO_AES
and CRYPTO_XTS.  This minimizes the chance that systems using LUKS /
dm-crypt with AES-CBC or AES-XTS fail to boot due to enabling
CRYPTO_AES_NI_INTEL only.  (This is a targeted mitigation for an
important case, and thus other options like CRYPTO_GCM intentionally
aren't included in these transitional selections.  CRYPTO_CBC does not
need to be explicitly handled, as DM_CRYPT already selects it.)

Unfortunately, the CRYPTO_AES_NI_INTEL transitional symbol can't just go
in arch/x86/crypto/Kconfig, since transitional symbols can't be enclosed
in 'if'.  Therefore, it has to go in crypto/Kconfig.  Transitional
symbols also can't use 'select'; however, 'select' is nonetheless needed
here, to set CRYPTO_AES and CRYPTO_XTS in existing kconfigs that had
them explicitly set to 'n'.  So the selects go directly on CRYPTO.  It's
a bit ugly, but it can be removed after a few releases.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 Documentation/filesystems/fscrypt.rst |  2 --
 arch/x86/crypto/Kconfig               | 25 ---------------
 arch/x86/crypto/Makefile              |  3 --
 arch/x86/crypto/aesni-intel_glue.c    | 46 ---------------------------
 crypto/Kconfig                        |  9 ++++++
 5 files changed, 9 insertions(+), 76 deletions(-)
 delete mode 100644 arch/x86/crypto/aesni-intel_glue.c

diff --git a/Documentation/filesystems/fscrypt.rst b/Documentation/filesystems/fscrypt.rst
index 6e2e511a70bb5..8a21973207b8b 100644
--- a/Documentation/filesystems/fscrypt.rst
+++ b/Documentation/filesystems/fscrypt.rst
@@ -447,14 +447,12 @@ API, but the filenames mode still does.
 - AES-256-XTS and AES-256-CBC-CTS
     - Recommended:
         - arm64: CONFIG_CRYPTO_AES_ARM64_CE_BLK
-        - x86: CONFIG_CRYPTO_AES_NI_INTEL
 
 - AES-256-HCTR2
     - Mandatory:
         - CONFIG_CRYPTO_HCTR2
     - Recommended:
         - arm64: CONFIG_CRYPTO_AES_ARM64_CE_BLK
-        - x86: CONFIG_CRYPTO_AES_NI_INTEL
 
 - Adiantum
     - Mandatory:
diff --git a/arch/x86/crypto/Kconfig b/arch/x86/crypto/Kconfig
index 20f5e2a17e45a..ab0c6e6638102 100644
--- a/arch/x86/crypto/Kconfig
+++ b/arch/x86/crypto/Kconfig
@@ -2,31 +2,6 @@
 
 menu "Accelerated Cryptographic Algorithms for CPU (x86)"
 
-config CRYPTO_AES_NI_INTEL
-	tristate "Ciphers: AES, modes: GCM (AES-NI/VAES)"
-	depends on 64BIT
-	select CRYPTO_AEAD
-	select CRYPTO_LIB_AES
-	select CRYPTO_LIB_GF128MUL
-	select CRYPTO_SKCIPHER
-	select CRYPTO_AES
-	select CRYPTO_CBC
-	select CRYPTO_XTS
-	help
-	  AEAD cipher: AES with GCM
-
-	  Architecture: x86_64 using:
-	  - AES-NI (AES new instructions)
-	  - VAES (Vector AES)
-
-	  The module controlled by this option (aesni-intel.ko) no longer
-	  directly provides the accelerated ECB, CBC, CBC-CTS, CTR, XCTR, and
-	  XTS code.  Those are now provided by CRYPTO_AES (aes.ko) when the
-	  corresponding mode option (CRYPTO_XTS, CRYPTO_CBC, etc.) is enabled.
-
-	  To ensure dm-crypt continues to work in kconfigs with only this option
-	  set, this option selects CRYPTO_AES, CRYPTO_CBC, and CRYPTO_XTS.
-
 config CRYPTO_BLOWFISH_X86_64
 	tristate "Ciphers: Blowfish, modes: ECB, CBC"
 	depends on 64BIT
diff --git a/arch/x86/crypto/Makefile b/arch/x86/crypto/Makefile
index 7a443aa3ce4d7..e345342e445d6 100644
--- a/arch/x86/crypto/Makefile
+++ b/arch/x86/crypto/Makefile
@@ -39,9 +39,6 @@ cast6-avx-x86_64-y := cast6-avx-x86_64-asm_64.o cast6_avx_glue.o
 obj-$(CONFIG_CRYPTO_AEGIS128_AESNI_SSE2) += aegis128-aesni.o
 aegis128-aesni-y := aegis128-aesni-asm.o aegis128-aesni-glue.o
 
-obj-$(CONFIG_CRYPTO_AES_NI_INTEL) += aesni-intel.o
-aesni-intel-y := aesni-intel_glue.o
-
 obj-$(CONFIG_CRYPTO_SM4_AESNI_AVX_X86_64) += sm4-aesni-avx-x86_64.o
 sm4-aesni-avx-x86_64-y := sm4-aesni-avx-asm_64.o sm4_aesni_avx_glue.o
 
diff --git a/arch/x86/crypto/aesni-intel_glue.c b/arch/x86/crypto/aesni-intel_glue.c
deleted file mode 100644
index 93718bb95092a..0000000000000
--- a/arch/x86/crypto/aesni-intel_glue.c
+++ /dev/null
@@ -1,46 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * Support for AES-NI and VAES instructions.  This file contains glue code.
- * The real AES implementations are in .S files.
- *
- * Copyright (C) 2008, Intel Corp.
- *    Author: Huang Ying <ying.huang@intel.com>
- *
- * Added RFC4106 AES-GCM support for 128-bit keys under the AEAD
- * interface for 64-bit kernels.
- *    Authors: Adrian Hoban <adrian.hoban@intel.com>
- *             Gabriele Paoloni <gabriele.paoloni@intel.com>
- *             Tadeusz Struk (tadeusz.struk@intel.com)
- *             Aidan O'Mahony (aidan.o.mahony@intel.com)
- *    Copyright (c) 2010, Intel Corporation.
- *
- * Copyright 2024 Google LLC
- */
-
-#include <linux/module.h>
-#include <linux/err.h>
-#include <asm/cpu_device_id.h>
-
-static const struct x86_cpu_id aesni_cpu_id[] = {
-	X86_MATCH_FEATURE(X86_FEATURE_AES, NULL),
-	{}
-};
-MODULE_DEVICE_TABLE(x86cpu, aesni_cpu_id);
-
-static int __init aesni_init(void)
-{
-	if (!x86_match_cpu(aesni_cpu_id))
-		return -ENODEV;
-
-	return 0;
-}
-
-static void __exit aesni_exit(void)
-{
-}
-
-module_init(aesni_init);
-module_exit(aesni_exit);
-
-MODULE_DESCRIPTION("AES-GCM, optimized with AES-NI or VAES instructions");
-MODULE_LICENSE("GPL");
diff --git a/crypto/Kconfig b/crypto/Kconfig
index 981d5dc422d4c..b3ff1b88a5ad1 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -14,6 +14,8 @@ source "crypto/async_tx/Kconfig"
 menuconfig CRYPTO
 	tristate "Cryptographic API"
 	select CRYPTO_LIB_UTILS
+	select CRYPTO_AES if CRYPTO_AES_NI_INTEL && X86_64
+	select CRYPTO_XTS if CRYPTO_AES_NI_INTEL && X86_64
 	help
 	  This option provides the core Cryptographic API.
 
@@ -1377,3 +1379,10 @@ source "certs/Kconfig"
 source "crypto/krb5/Kconfig"
 
 endif	# if CRYPTO
+
+config CRYPTO_AES_NI_INTEL
+	tristate
+	transitional
+	help
+	  This transitional symbol ensures that kconfigs that had aesni-intel
+	  enabled still get AES-XTS support (via CRYPTO_AES and CRYPTO_XTS).
-- 
2.56.1

