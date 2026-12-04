Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356820;
	b=naLz0w/I+cQgADFY26xY0oqklnRExpaBGNKSqfRNIaGGWmH3aKu5Ev2jAgu6zsm1zw2p
	 j9Nl/jZlylcYHOCRyd0vEtP8PhHznPnUZwIyfQ95A2NOVrAoloNqPqHEpK5iOkkjyR89d
	 HapeWfaK6l1UciK7x4cSQfX+od6+uzNbKOdzLIoBNTpkccYAfGTOQWTpWaJHabmDZ4LsC
	 nTPjeTThpGBZ3xyXI1c0PCWpyTd75kOwpmllLcg/JEVXkX3Z9B71BZjmuVOvMDwfpogB5
	 r8+daYq8FZSu2BLl65V0qvfTU8JbtFmffFf5eyobExBBJO4h+h/ZIw1YTXTFAA5zBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=So8eqPXebmFSm5R0qdCHvZhLwgT0j6iYrfc6jcTHyX0=;
	b=aYL0ksnTV/pohEPAs2ECiHeZ2KQA/OxAD8CBeWjo6ttIbrg9AGdWxvXXEPc+GUh41ER9
	 hLSFDrJJ9uvtv7TXT4ZRFgdzOxpOVEmn3bmyhziTLd0Qej2W6yP+HSIQyEoSZapaffERv
	 qFhXPAF5WfEnGmDO+tyLcL7lL4h44T2/IR2HA3XlakYcN0eRI6ngqD6u0vqU90hKSzRrc
	 pKCfVBfV0eB6YPIh475dEaJfSzyujmcOP0zybpynBaR/Vn2f4EOit0IHdzRlrb/ICeOy8
	 XqWn09m0lUecv2/GCLgaEMoFAg2hCBIb544OVc+UStoZpM0GQ57BpqqUUfmmOiqOFzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAC3+E2G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC7E606A322
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 04:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAC3+E2G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238401F000C2;
	Fri,  4 Dec 2026 04:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356820;
	bh=So8eqPXebmFSm5R0qdCHvZhLwgT0j6iYrfc6jcTHyX0=;
	h=From:To:Cc:Subject:Date;
	b=MAC3+E2G6HzgoDmMoxSDc4Wl359Rfhz2cg6LTkKxqE3P/WdNL+ffCuNtglIdiuc9K
	 66qadwEYiT2Fqz5CMv+4cZRTmalwqDgeRff34N5BuZXwByNhLqhPpUdkaYtKphZdGn
	 aAdiAlxdyt1zyukPbRbmUQIZ/Ns4mL6p7TLiSawaGbAlY6HbrnMkgkLrstHgkEKfQ9
	 o+EWEoWJhoxFbjb4UUL+ES/SFIvVHrcxyRKWiy4rIC5OjqGux31wS9YLr/vOSXh9Kg
	 MKLojQ4rYyDDQtogvbHg7Bb3Z3FZZ0rmCGpP+FQ3ycjrAtcxBPxTt74SB7t5GIG2Oz
	 +fisPA/EWZEWg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] crypto: padlock-sha - Remove driver
Date: Fri,  4 Dec 2026 03:59:55 +0000
Message-ID: <20261204035955.2105169-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Remove the padlock-sha driver.  It supports only very old and rare CPUs
(only VIA C7 and VIA Nano; the newer Zhaoxin CPUs are handled by
lib/crypto/ instead), the C7 variants hardly even use the hardware
(updates go through the fallback), and there are no reports of anyone
using or testing it on the still-supported CPUs in years.

Based on code analysis, it's also been broken since commit 63dc06cd12f9
("crypto: padlock-sha - Use API partial block handling") in v6.16:

- padlock_sha_import() corrupts the SHA-1 state->state[4] on 32-bit
  kernels (which is the only mode VIA C7 supports).  That causes
  incorrect hash values to be calculated.  This also makes the hmac
  template produce incorrect hmac values, as the hmac template relies on
  the import method functioning correctly.

- Hashing >= 2 GiB also produces incorrect hash values in several cases
  due to integer overflows and/or state->count corruption.

That commit also made the Nano update functions run REP XSHA1/XSHA256
directly on the state in shash_desc.  That's concerning, since the
driver has a comment that says the VIA PadLock microcode needs a
128-byte buffer.  It's possible that state->count is now corrupted on
every update.  Or maybe not; we can't know, since the code seems to be
untested and no proper hardware docs are available.

Also, all four REP XSHA1/XSHA256 inline assembly blocks have incorrect
asm constraints.  So this driver compiling correctly also depends on
compiler internal implementation details that may change.

Let's just remove this driver.  It does not provide any value anymore.
Even for the few people still running Linux on an old VIA system, this
driver is far more likely to cause problems than have any benefit.  The
very same algorithms (SHA-1 and SHA-256) already have well-tested
generic and SSSE3 implementations which will be used instead (and for
most in-kernel users, those are what was already being used anyway).

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 Documentation/crypto/api-samples.rst |   2 +-
 drivers/crypto/Kconfig               |  14 -
 drivers/crypto/Makefile              |   1 -
 drivers/crypto/padlock-sha.c         | 395 ---------------------------
 4 files changed, 1 insertion(+), 411 deletions(-)
 delete mode 100644 drivers/crypto/padlock-sha.c

diff --git a/Documentation/crypto/api-samples.rst b/Documentation/crypto/api-samples.rst
index 8816565dd046f..e17f3a41448ec 100644
--- a/Documentation/crypto/api-samples.rst
+++ b/Documentation/crypto/api-samples.rst
@@ -136,7 +136,7 @@ Code Example For Use of Operational State Memory With SHASH
                  unsigned char *digest)
     {
         struct crypto_shash *alg;
-        char *hash_alg_name = "sha1-padlock-nano";
+        char *hash_alg_name = "sha256";
         int ret;
 
         alg = crypto_alloc_shash(hash_alg_name, 0, 0);
diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
index 9cbd835f3d3bc..854b9a5bd3d64 100644
--- a/drivers/crypto/Kconfig
+++ b/drivers/crypto/Kconfig
@@ -38,20 +38,6 @@ config CRYPTO_DEV_PADLOCK_AES
 	  If unsure say M. The compiled module will be
 	  called padlock-aes.
 
-config CRYPTO_DEV_PADLOCK_SHA
-	tristate "PadLock driver for SHA1 and SHA256 algorithms"
-	depends on CRYPTO_DEV_PADLOCK
-	select CRYPTO_HASH
-	select CRYPTO_SHA1
-	select CRYPTO_SHA256
-	help
-	  Use VIA PadLock for SHA1/SHA256 algorithms.
-
-	  Available in VIA C7 and newer processors.
-
-	  If unsure say M. The compiled module will be
-	  called padlock-sha.
-
 config CRYPTO_DEV_GEODE
 	tristate "Support for the Geode LX AES engine"
 	depends on X86_32 && PCI
diff --git a/drivers/crypto/Makefile b/drivers/crypto/Makefile
index 8d417647993c7..3b7d3ecd1120a 100644
--- a/drivers/crypto/Makefile
+++ b/drivers/crypto/Makefile
@@ -23,7 +23,6 @@ omap-aes-driver-objs := omap-aes.o omap-aes-gcm.o
 obj-$(CONFIG_CRYPTO_DEV_OMAP_DES) += omap-des.o
 obj-$(CONFIG_CRYPTO_DEV_OMAP_SHAM) += omap-sham.o
 obj-$(CONFIG_CRYPTO_DEV_PADLOCK_AES) += padlock-aes.o
-obj-$(CONFIG_CRYPTO_DEV_PADLOCK_SHA) += padlock-sha.o
 obj-$(CONFIG_CRYPTO_DEV_PPC4XX) += amcc/
 obj-$(CONFIG_CRYPTO_DEV_QCE) += qce/
 obj-$(CONFIG_CRYPTO_DEV_ROCKCHIP) += rockchip/
diff --git a/drivers/crypto/padlock-sha.c b/drivers/crypto/padlock-sha.c
deleted file mode 100644
index 9214bbfc868f5..0000000000000
--- a/drivers/crypto/padlock-sha.c
+++ /dev/null
@@ -1,395 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * Cryptographic API.
- *
- * Support for VIA PadLock hardware crypto engine.
- *
- * Copyright (c) 2006  Michal Ludvig <michal@logix.cz>
- */
-
-#include <asm/cpu_device_id.h>
-#include <crypto/internal/hash.h>
-#include <crypto/padlock.h>
-#include <crypto/sha1.h>
-#include <crypto/sha2.h>
-#include <linux/cpufeature.h>
-#include <linux/err.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-
-#define PADLOCK_SHA_DESCSIZE (128 + ((PADLOCK_ALIGNMENT - 1) & \
-				     ~(CRYPTO_MINALIGN - 1)))
-
-struct padlock_sha_ctx {
-	struct crypto_ahash *fallback;
-};
-
-static inline void *padlock_shash_desc_ctx(struct shash_desc *desc)
-{
-	return PTR_ALIGN(shash_desc_ctx(desc), PADLOCK_ALIGNMENT);
-}
-
-static int padlock_sha1_init(struct shash_desc *desc)
-{
-	struct sha1_state *sctx = padlock_shash_desc_ctx(desc);
-
-	*sctx = (struct sha1_state){
-		.state = { SHA1_H0, SHA1_H1, SHA1_H2, SHA1_H3, SHA1_H4 },
-	};
-
-	return 0;
-}
-
-static int padlock_sha256_init(struct shash_desc *desc)
-{
-	struct crypto_sha256_state *sctx = padlock_shash_desc_ctx(desc);
-
-	sha256_block_init(sctx);
-	return 0;
-}
-
-static int padlock_sha_update(struct shash_desc *desc,
-			      const u8 *data, unsigned int length)
-{
-	u8 *state = padlock_shash_desc_ctx(desc);
-	struct crypto_shash *tfm = desc->tfm;
-	int err, remain;
-
-	remain = length - round_down(length, crypto_shash_blocksize(tfm));
-	{
-		struct padlock_sha_ctx *ctx = crypto_shash_ctx(tfm);
-		HASH_REQUEST_ON_STACK(req, ctx->fallback);
-
-		ahash_request_set_callback(req, 0, NULL, NULL);
-		ahash_request_set_virt(req, data, NULL, length - remain);
-		err = crypto_ahash_import_core(req, state) ?:
-		      crypto_ahash_update(req) ?:
-		      crypto_ahash_export_core(req, state);
-		HASH_REQUEST_ZERO(req);
-	}
-
-	return err ?: remain;
-}
-
-static int padlock_sha_export(struct shash_desc *desc, void *out)
-{
-	memcpy(out, padlock_shash_desc_ctx(desc),
-	       crypto_shash_coresize(desc->tfm));
-	return 0;
-}
-
-static int padlock_sha_import(struct shash_desc *desc, const void *in)
-{
-	unsigned int bs = crypto_shash_blocksize(desc->tfm);
-	unsigned int ss = crypto_shash_coresize(desc->tfm);
-	u64 *state = padlock_shash_desc_ctx(desc);
-
-	memcpy(state, in, ss);
-
-	/* Stop evil imports from generating a fault. */
-	state[ss / 8 - 1] &= ~(bs - 1);
-
-	return 0;
-}
-
-static inline void padlock_output_block(uint32_t *src,
-		 	uint32_t *dst, size_t count)
-{
-	while (count--)
-		*dst++ = swab32(*src++);
-}
-
-static int padlock_sha_finup(struct shash_desc *desc, const u8 *in,
-			     unsigned int count, u8 *out)
-{
-	struct padlock_sha_ctx *ctx = crypto_shash_ctx(desc->tfm);
-	HASH_REQUEST_ON_STACK(req, ctx->fallback);
-
-	ahash_request_set_callback(req, 0, NULL, NULL);
-	ahash_request_set_virt(req, in, out, count);
-	return crypto_ahash_import_core(req, padlock_shash_desc_ctx(desc)) ?:
-	       crypto_ahash_finup(req);
-}
-
-static int padlock_sha1_finup(struct shash_desc *desc, const u8 *in,
-			      unsigned int count, u8 *out)
-{
-	/* We can't store directly to *out as it may be unaligned. */
-	/* BTW Don't reduce the buffer size below 128 Bytes!
-	 *     PadLock microcode needs it that big. */
-	struct sha1_state *state = padlock_shash_desc_ctx(desc);
-	u64 start = state->count;
-
-	if (start + count > ULONG_MAX)
-		return padlock_sha_finup(desc, in, count, out);
-
-	asm volatile (".byte 0xf3,0x0f,0xa6,0xc8" /* rep xsha1 */
-		      : \
-		      : "c"((unsigned long)start + count), \
-			"a"((unsigned long)start), \
-			"S"(in), "D"(state));
-
-	padlock_output_block(state->state, (uint32_t *)out, 5);
-	return 0;
-}
-
-static int padlock_sha256_finup(struct shash_desc *desc, const u8 *in,
-				unsigned int count, u8 *out)
-{
-	/* We can't store directly to *out as it may be unaligned. */
-	/* BTW Don't reduce the buffer size below 128 Bytes!
-	 *     PadLock microcode needs it that big. */
-	struct sha256_state *state = padlock_shash_desc_ctx(desc);
-	u64 start = state->count;
-
-	if (start + count > ULONG_MAX)
-		return padlock_sha_finup(desc, in, count, out);
-
-	asm volatile (".byte 0xf3,0x0f,0xa6,0xd0" /* rep xsha256 */
-		      : \
-		      : "c"((unsigned long)start + count), \
-			"a"((unsigned long)start), \
-			"S"(in), "D"(state));
-
-	padlock_output_block(state->state, (uint32_t *)out, 8);
-	return 0;
-}
-
-static int padlock_init_tfm(struct crypto_shash *hash)
-{
-	const char *fallback_driver_name = crypto_shash_alg_name(hash);
-	struct padlock_sha_ctx *ctx = crypto_shash_ctx(hash);
-	struct crypto_ahash *fallback_tfm;
-
-	/* Allocate a fallback and abort if it failed. */
-	fallback_tfm = crypto_alloc_ahash(fallback_driver_name, 0,
-					  CRYPTO_ALG_NEED_FALLBACK |
-					  CRYPTO_ALG_ASYNC);
-	if (IS_ERR(fallback_tfm)) {
-		printk(KERN_WARNING PFX "Fallback driver '%s' could not be loaded!\n",
-		       fallback_driver_name);
-		return PTR_ERR(fallback_tfm);
-	}
-
-	if (crypto_shash_statesize(hash) !=
-	    crypto_ahash_statesize(fallback_tfm)) {
-		crypto_free_ahash(fallback_tfm);
-		return -EINVAL;
-	}
-
-	ctx->fallback = fallback_tfm;
-
-	return 0;
-}
-
-static void padlock_exit_tfm(struct crypto_shash *hash)
-{
-	struct padlock_sha_ctx *ctx = crypto_shash_ctx(hash);
-
-	crypto_free_ahash(ctx->fallback);
-}
-
-static struct shash_alg sha1_alg = {
-	.digestsize	=	SHA1_DIGEST_SIZE,
-	.init   	= 	padlock_sha1_init,
-	.update 	=	padlock_sha_update,
-	.finup  	=	padlock_sha1_finup,
-	.export		=	padlock_sha_export,
-	.import		=	padlock_sha_import,
-	.init_tfm	=	padlock_init_tfm,
-	.exit_tfm	=	padlock_exit_tfm,
-	.descsize	=	PADLOCK_SHA_DESCSIZE,
-	.statesize	=	SHA1_STATE_SIZE,
-	.base		=	{
-		.cra_name		=	"sha1",
-		.cra_driver_name	=	"sha1-padlock",
-		.cra_priority		=	PADLOCK_CRA_PRIORITY,
-		.cra_flags		=	CRYPTO_ALG_NEED_FALLBACK |
-						CRYPTO_AHASH_ALG_BLOCK_ONLY |
-						CRYPTO_AHASH_ALG_FINUP_MAX,
-		.cra_blocksize		=	SHA1_BLOCK_SIZE,
-		.cra_ctxsize		=	sizeof(struct padlock_sha_ctx),
-		.cra_module		=	THIS_MODULE,
-	}
-};
-
-static struct shash_alg sha256_alg = {
-	.digestsize	=	SHA256_DIGEST_SIZE,
-	.init   	= 	padlock_sha256_init,
-	.update 	=	padlock_sha_update,
-	.finup  	=	padlock_sha256_finup,
-	.init_tfm	=	padlock_init_tfm,
-	.export		=	padlock_sha_export,
-	.import		=	padlock_sha_import,
-	.exit_tfm	=	padlock_exit_tfm,
-	.descsize	=	PADLOCK_SHA_DESCSIZE,
-	.statesize	=	sizeof(struct crypto_sha256_state),
-	.base		=	{
-		.cra_name		=	"sha256",
-		.cra_driver_name	=	"sha256-padlock",
-		.cra_priority		=	PADLOCK_CRA_PRIORITY,
-		.cra_flags		=	CRYPTO_ALG_NEED_FALLBACK |
-						CRYPTO_AHASH_ALG_BLOCK_ONLY |
-						CRYPTO_AHASH_ALG_FINUP_MAX,
-		.cra_blocksize		=	SHA256_BLOCK_SIZE,
-		.cra_ctxsize		=	sizeof(struct padlock_sha_ctx),
-		.cra_module		=	THIS_MODULE,
-	}
-};
-
-/* Add two shash_alg instance for hardware-implemented *
-* multiple-parts hash supported by VIA Nano Processor.*/
-
-static int padlock_sha1_update_nano(struct shash_desc *desc,
-				    const u8 *src, unsigned int len)
-{
-	/*The PHE require the out buffer must 128 bytes and 16-bytes aligned*/
-	struct sha1_state *state = padlock_shash_desc_ctx(desc);
-	int blocks = len / SHA1_BLOCK_SIZE;
-
-	len -= blocks * SHA1_BLOCK_SIZE;
-	state->count += blocks * SHA1_BLOCK_SIZE;
-
-	/* Process the left bytes from the input data */
-	asm volatile (".byte 0xf3,0x0f,0xa6,0xc8"
-		      : "+S"(src), "+D"(state)
-		      : "a"((long)-1),
-			"c"((unsigned long)blocks));
-	return len;
-}
-
-static int padlock_sha256_update_nano(struct shash_desc *desc, const u8 *src,
-			  unsigned int len)
-{
-	/*The PHE require the out buffer must 128 bytes and 16-bytes aligned*/
-	struct crypto_sha256_state *state = padlock_shash_desc_ctx(desc);
-	int blocks = len / SHA256_BLOCK_SIZE;
-
-	len -= blocks * SHA256_BLOCK_SIZE;
-	state->count += blocks * SHA256_BLOCK_SIZE;
-
-	/* Process the left bytes from input data*/
-	asm volatile (".byte 0xf3,0x0f,0xa6,0xd0"
-		      : "+S"(src), "+D"(state)
-		      : "a"((long)-1),
-		      "c"((unsigned long)blocks));
-	return len;
-}
-
-static struct shash_alg sha1_alg_nano = {
-	.digestsize	=	SHA1_DIGEST_SIZE,
-	.init		=	padlock_sha1_init,
-	.update		=	padlock_sha1_update_nano,
-	.finup  	=	padlock_sha1_finup,
-	.export		=	padlock_sha_export,
-	.import		=	padlock_sha_import,
-	.descsize	=	PADLOCK_SHA_DESCSIZE,
-	.statesize	=	SHA1_STATE_SIZE,
-	.base		=	{
-		.cra_name		=	"sha1",
-		.cra_driver_name	=	"sha1-padlock-nano",
-		.cra_priority		=	PADLOCK_CRA_PRIORITY,
-		.cra_flags		=	CRYPTO_AHASH_ALG_BLOCK_ONLY |
-						CRYPTO_AHASH_ALG_FINUP_MAX,
-		.cra_blocksize		=	SHA1_BLOCK_SIZE,
-		.cra_module		=	THIS_MODULE,
-	}
-};
-
-static struct shash_alg sha256_alg_nano = {
-	.digestsize	=	SHA256_DIGEST_SIZE,
-	.init		=	padlock_sha256_init,
-	.update		=	padlock_sha256_update_nano,
-	.finup		=	padlock_sha256_finup,
-	.export		=	padlock_sha_export,
-	.import		=	padlock_sha_import,
-	.descsize	=	PADLOCK_SHA_DESCSIZE,
-	.statesize	=	sizeof(struct crypto_sha256_state),
-	.base		=	{
-		.cra_name		=	"sha256",
-		.cra_driver_name	=	"sha256-padlock-nano",
-		.cra_priority		=	PADLOCK_CRA_PRIORITY,
-		.cra_flags		=	CRYPTO_AHASH_ALG_BLOCK_ONLY |
-						CRYPTO_AHASH_ALG_FINUP_MAX,
-		.cra_blocksize		=	SHA256_BLOCK_SIZE,
-		.cra_module		=	THIS_MODULE,
-	}
-};
-
-static const struct x86_cpu_id padlock_sha_ids[] = {
-	X86_MATCH_FEATURE(X86_FEATURE_PHE, NULL),
-	{}
-};
-MODULE_DEVICE_TABLE(x86cpu, padlock_sha_ids);
-
-static int __init padlock_init(void)
-{
-	int rc = -ENODEV;
-	struct cpuinfo_x86 *c = &cpu_data(0);
-	struct shash_alg *sha1;
-	struct shash_alg *sha256;
-
-	if (!x86_match_cpu(padlock_sha_ids) || !boot_cpu_has(X86_FEATURE_PHE_EN))
-		return -ENODEV;
-
-	/*
-	 * Skip family 0x07 and newer used by Zhaoxin processors,
-	 * as the driver's self-tests fail on these CPUs.
-	 */
-	if (c->x86 >= 0x07)
-		return -ENODEV;
-
-	/* Register the newly added algorithm module if on *
-	* VIA Nano processor, or else just do as before */
-	if (c->x86_model < 0x0f) {
-		sha1 = &sha1_alg;
-		sha256 = &sha256_alg;
-	} else {
-		sha1 = &sha1_alg_nano;
-		sha256 = &sha256_alg_nano;
-	}
-
-	rc = crypto_register_shash(sha1);
-	if (rc)
-		goto out;
-
-	rc = crypto_register_shash(sha256);
-	if (rc)
-		goto out_unreg1;
-
-	printk(KERN_NOTICE PFX "Using VIA PadLock ACE for SHA1/SHA256 algorithms.\n");
-
-	return 0;
-
-out_unreg1:
-	crypto_unregister_shash(sha1);
-
-out:
-	printk(KERN_ERR PFX "VIA PadLock SHA1/SHA256 initialization failed.\n");
-	return rc;
-}
-
-static void __exit padlock_fini(void)
-{
-	struct cpuinfo_x86 *c = &cpu_data(0);
-
-	if (c->x86_model >= 0x0f) {
-		crypto_unregister_shash(&sha1_alg_nano);
-		crypto_unregister_shash(&sha256_alg_nano);
-	} else {
-		crypto_unregister_shash(&sha1_alg);
-		crypto_unregister_shash(&sha256_alg);
-	}
-}
-
-module_init(padlock_init);
-module_exit(padlock_fini);
-
-MODULE_DESCRIPTION("VIA PadLock SHA1/SHA256 algorithms support.");
-MODULE_LICENSE("GPL");
-MODULE_AUTHOR("Michal Ludvig");
-
-MODULE_ALIAS_CRYPTO("sha1-all");
-MODULE_ALIAS_CRYPTO("sha256-all");
-MODULE_ALIAS_CRYPTO("sha1-padlock");
-MODULE_ALIAS_CRYPTO("sha256-padlock");

base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
-- 
2.56.1.915.g69d5ec7298-goog

