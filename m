Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362012;
	b=hXhtIQ5QvhMAfTwdGgsjlTPYNJ5rL5jqn0n6/jZbUvg3Yn02EnvYtq8gctTLczBeMvuk
	 ov9c2U3yQtZNTqKIWquFH5NVObRDJuWJ0dtiuyhwMyZAVsvCG0wFRn7l+WL8/aFTCiefY
	 HNwCBPUFDtDR3+5Y84/BUoKfd7hjZ9goCgD1QHzuyy4Tc+Bg77toRjOAQFcD2gSkAn57u
	 sz9hJyRk90xWU0k6Ta2j0usPBkzHsuHHgx4ALIoymq3PXPSqoe0CFTq3F93GKmUxToM6z
	 Fm8ldjY07kupQH/g2OCFbdqmRZc8TB7HptvpnpnaniqGzB2qbMrNu9ZZHKo52OswtTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sRAF6W24t211tPh3hkKeHc22gJjv0VbVM4cGTBm8P70=;
	b=qrW/iMo7yTRNQVWoOnXQLuvxcaHXaVNWnXa0co+8jdjsBQrbbsYB5av9+lME1RhajxcE
	 3Cmn9h7L+9g5/xkTqlrJRf23AvX58MpKNbYNdrYHLtmRp1CnKS3zYPkr+rBIgfeJtuos9
	 qoZM5j7x4nYmBqyOsPLsEpiPUuuFay3jwDphBKEudiaqinhRngjtJKt31dpIU47FXjY99
	 IpnJLgU45hpsRQTMV0uhA6owAe0mEoSPXBHWYtrUJsEd2rxIqDYRflYv2OZmDJU7+CURZ
	 22RQSHXwK7/QD2xagDFM8RWo7iBDb2Jam8YlfR/OVOLqUrUNkB5V77YdblsFbXB2Frg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a8syJW/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D205C606A322
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 05:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8syJW/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28DB21F000C2;
	Fri,  4 Dec 2026 05:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796362012;
	bh=sRAF6W24t211tPh3hkKeHc22gJjv0VbVM4cGTBm8P70=;
	h=From:To:Cc:Subject:Date;
	b=a8syJW/F1O5Ct8dQOcdZCnMa7JJFVNdJieaJyqWeZBgGHMOXl11O+Hznr8p+O08z2
	 JeoL9lBYiaP5Rg/yo5PufYyUQkiS9v1izPdfc0y9992d/awMga9gEJ0uVEVSsacaez
	 J0V+MnZqXovKRzug8dchD3eoTGUeqH3rbE+gJe50kWRplXIn17LPok4cdJvbIKmORy
	 jNKtDLwOVuswKv8MJTiWZ4+1qG46V3qNfptiD7L2pA1+84HKG6NQOejDgYnEiiUqDV
	 Hf9WskwOOl+rBOEUnw4WDAzs8sqGbjmBI+fn58ZNK5kYDi63DxO0X/8kjuBRk/0431
	 BZupbORAb2pEQ==
From: Eric Biggers <ebiggers@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: linux-geode@lists.infradead.org,
	Florian Bezdeka <florian@bezdeka.de>,
	Gert Robben <t2@gert.gr>,
	Arnd Bergmann <arnd@arndb.de>,
	x86@kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] crypto: geode-aes - Remove driver
Date: Fri,  4 Dec 2026 05:24:33 +0000
Message-ID: <20261204052433.2864924-1-ebiggers@kernel.org>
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

Remove the geode-aes driver.  It supports only the AES engine of the
discontinued 32-bit AMD Geode LX processor (introduced in 2005), which
accelerates only AES-128 in ECB and CBC modes.  AMD Geode support was
marked orphaned in commit 4af2468b82bd ("x86: Mark AMD Geode support as
orphaned").

The driver has a history of long-undetected breakage:

- cbc(aes) was completely broken for ~3 years (v4.10 to v5.5) after
  commit 79c65d179a40 ("crypto: cbc - Convert to skcipher").

- For ~13 years (v2.6.20 to v5.5), the driver stored per-request state
  in the shared transform context outside any lock.  This caused data
  corruption with preemptible kernels or with callers that sleep between
  walk steps.

The last known testing on real hardware was in 2019, when a few users
tested the fixes for these issues.  There has been no sign of any users
since then, and the driver has received only mechanical and treewide
changes.

Based on code analysis, the driver also still has several bugs:

- do_crypt() bypasses the DMA API and programs virt_to_phys() addresses
  directly into the hardware.  This is incorrect for highmem pages.
  It's also incorrect for the "aes" cipher algorithm, which accepts
  arbitrary kernel virtual addresses that may not be in the direct map.

- geode_aes_crypt() busy-polls MMIO with interrupts disabled for up to a
  page of data per call, then invokes BUG_ON() on timeout.

- geode_aes_remove() unmaps _iobase without waiting for active
  transforms.

- The setkey functions clobber tctx->keylen before validating the key
  length.

- The "aes" algorithm lacks CRYPTO_ALG_KERN_DRIVER_ONLY.

In summary: given the lack of evidence of any current users, the
orphaned and discontinued status of the platform itself, the remaining
bugs, and the presence of well-tested generic implementations of the
same algorithms, this driver isn't worth keeping.  Remove it.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 MAINTAINERS                |   1 -
 drivers/crypto/Kconfig     |  12 -
 drivers/crypto/Makefile    |   1 -
 drivers/crypto/geode-aes.c | 436 -------------------------------------
 drivers/crypto/geode-aes.h |  58 -----
 5 files changed, 508 deletions(-)
 delete mode 100644 drivers/crypto/geode-aes.c
 delete mode 100644 drivers/crypto/geode-aes.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 69c93db734861..4cfb545c02606 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1178,7 +1178,6 @@ S:	Orphaned
 F:	arch/x86/platform/geode/
 F:	arch/x86/include/asm/geode.h
 F:	drivers/char/hw_random/geode-rng.c
-F:	drivers/crypto/geode*
 F:	drivers/video/fbdev/geode/
 
 AMD HALO BOX RGB LED DRIVER
diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
index 854b9a5bd3d64..4c6dbf1cc7bd6 100644
--- a/drivers/crypto/Kconfig
+++ b/drivers/crypto/Kconfig
@@ -38,18 +38,6 @@ config CRYPTO_DEV_PADLOCK_AES
 	  If unsure say M. The compiled module will be
 	  called padlock-aes.
 
-config CRYPTO_DEV_GEODE
-	tristate "Support for the Geode LX AES engine"
-	depends on X86_32 && PCI
-	select CRYPTO_ALGAPI
-	select CRYPTO_SKCIPHER
-	help
-	  Say 'Y' here to use the AMD Geode LX processor on-board AES
-	  engine for the CryptoAPI AES algorithm.
-
-	  To compile this driver as a module, choose M here: the module
-	  will be called geode-aes.
-
 config ZCRYPT
 	tristate "Support for s390 cryptographic adapters"
 	depends on S390
diff --git a/drivers/crypto/Makefile b/drivers/crypto/Makefile
index 3b7d3ecd1120a..abb88a2647187 100644
--- a/drivers/crypto/Makefile
+++ b/drivers/crypto/Makefile
@@ -12,7 +12,6 @@ obj-$(CONFIG_CRYPTO_DEV_CCP) += ccp/
 obj-$(CONFIG_CRYPTO_DEV_CCREE) += ccree/
 obj-$(CONFIG_CRYPTO_DEV_CHELSIO) += chelsio/
 obj-$(CONFIG_CRYPTO_DEV_FSL_CAAM_COMMON) += caam/
-obj-$(CONFIG_CRYPTO_DEV_GEODE) += geode-aes.o
 obj-$(CONFIG_CRYPTO_DEV_IMGTEC_HASH) += img-hash.o
 obj-$(CONFIG_CRYPTO_DEV_MARVELL) += marvell/
 obj-$(CONFIG_CRYPTO_DEV_MXS_DCP) += mxs-dcp.o
diff --git a/drivers/crypto/geode-aes.c b/drivers/crypto/geode-aes.c
deleted file mode 100644
index d933f26aeb3aa..0000000000000
--- a/drivers/crypto/geode-aes.c
+++ /dev/null
@@ -1,436 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
- /* Copyright (C) 2004-2006, Advanced Micro Devices, Inc.
-  */
-
-#include <linux/module.h>
-#include <linux/kernel.h>
-#include <linux/pci.h>
-#include <linux/pci_ids.h>
-#include <linux/crypto.h>
-#include <linux/spinlock.h>
-#include <crypto/algapi.h>
-#include <crypto/aes.h>
-#include <crypto/internal/cipher.h>
-#include <crypto/internal/skcipher.h>
-
-#include <linux/io.h>
-#include <linux/delay.h>
-
-#include "geode-aes.h"
-
-/* Static structures */
-
-static void __iomem *_iobase;
-static DEFINE_SPINLOCK(lock);
-
-/* Write a 128 bit field (either a writable key or IV) */
-static inline void
-_writefield(u32 offset, const void *value)
-{
-	int i;
-
-	for (i = 0; i < 4; i++)
-		iowrite32(((const u32 *) value)[i], _iobase + offset + (i * 4));
-}
-
-/* Read a 128 bit field (either a writable key or IV) */
-static inline void
-_readfield(u32 offset, void *value)
-{
-	int i;
-
-	for (i = 0; i < 4; i++)
-		((u32 *) value)[i] = ioread32(_iobase + offset + (i * 4));
-}
-
-static int
-do_crypt(const void *src, void *dst, u32 len, u32 flags)
-{
-	u32 status;
-	u32 counter = AES_OP_TIMEOUT;
-
-	iowrite32(virt_to_phys((void *)src), _iobase + AES_SOURCEA_REG);
-	iowrite32(virt_to_phys(dst), _iobase + AES_DSTA_REG);
-	iowrite32(len,  _iobase + AES_LENA_REG);
-
-	/* Start the operation */
-	iowrite32(AES_CTRL_START | flags, _iobase + AES_CTRLA_REG);
-
-	do {
-		status = ioread32(_iobase + AES_INTR_REG);
-		cpu_relax();
-	} while (!(status & AES_INTRA_PENDING) && --counter);
-
-	/* Clear the event */
-	iowrite32((status & 0xFF) | AES_INTRA_PENDING, _iobase + AES_INTR_REG);
-	return counter ? 0 : 1;
-}
-
-static void
-geode_aes_crypt(const struct geode_aes_tfm_ctx *tctx, const void *src,
-		void *dst, u32 len, u8 *iv, int mode, int dir)
-{
-	u32 flags = 0;
-	unsigned long iflags;
-	int ret;
-
-	/* If the source and destination is the same, then
-	 * we need to turn on the coherent flags, otherwise
-	 * we don't need to worry
-	 */
-
-	flags |= (AES_CTRL_DCA | AES_CTRL_SCA);
-
-	if (dir == AES_DIR_ENCRYPT)
-		flags |= AES_CTRL_ENCRYPT;
-
-	/* Start the critical section */
-
-	spin_lock_irqsave(&lock, iflags);
-
-	if (mode == AES_MODE_CBC) {
-		flags |= AES_CTRL_CBC;
-		_writefield(AES_WRITEIV0_REG, iv);
-	}
-
-	flags |= AES_CTRL_WRKEY;
-	_writefield(AES_WRITEKEY0_REG, tctx->key);
-
-	ret = do_crypt(src, dst, len, flags);
-	BUG_ON(ret);
-
-	if (mode == AES_MODE_CBC)
-		_readfield(AES_WRITEIV0_REG, iv);
-
-	spin_unlock_irqrestore(&lock, iflags);
-}
-
-/* CRYPTO-API Functions */
-
-static int geode_setkey_cip(struct crypto_tfm *tfm, const u8 *key,
-		unsigned int len)
-{
-	struct geode_aes_tfm_ctx *tctx = crypto_tfm_ctx(tfm);
-
-	tctx->keylen = len;
-
-	if (len == AES_KEYSIZE_128) {
-		memcpy(tctx->key, key, len);
-		return 0;
-	}
-
-	if (len != AES_KEYSIZE_192 && len != AES_KEYSIZE_256)
-		/* not supported at all */
-		return -EINVAL;
-
-	/*
-	 * The requested key size is not supported by HW, do a fallback
-	 */
-	tctx->fallback.cip->base.crt_flags &= ~CRYPTO_TFM_REQ_MASK;
-	tctx->fallback.cip->base.crt_flags |=
-		(tfm->crt_flags & CRYPTO_TFM_REQ_MASK);
-
-	return crypto_cipher_setkey(tctx->fallback.cip, key, len);
-}
-
-static int geode_setkey_skcipher(struct crypto_skcipher *tfm, const u8 *key,
-				 unsigned int len)
-{
-	struct geode_aes_tfm_ctx *tctx = crypto_skcipher_ctx(tfm);
-
-	tctx->keylen = len;
-
-	if (len == AES_KEYSIZE_128) {
-		memcpy(tctx->key, key, len);
-		return 0;
-	}
-
-	if (len != AES_KEYSIZE_192 && len != AES_KEYSIZE_256)
-		/* not supported at all */
-		return -EINVAL;
-
-	/*
-	 * The requested key size is not supported by HW, do a fallback
-	 */
-	crypto_skcipher_clear_flags(tctx->fallback.skcipher,
-				    CRYPTO_TFM_REQ_MASK);
-	crypto_skcipher_set_flags(tctx->fallback.skcipher,
-				  crypto_skcipher_get_flags(tfm) &
-				  CRYPTO_TFM_REQ_MASK);
-	return crypto_skcipher_setkey(tctx->fallback.skcipher, key, len);
-}
-
-static void
-geode_encrypt(struct crypto_tfm *tfm, u8 *out, const u8 *in)
-{
-	const struct geode_aes_tfm_ctx *tctx = crypto_tfm_ctx(tfm);
-
-	if (unlikely(tctx->keylen != AES_KEYSIZE_128)) {
-		crypto_cipher_encrypt_one(tctx->fallback.cip, out, in);
-		return;
-	}
-
-	geode_aes_crypt(tctx, in, out, AES_BLOCK_SIZE, NULL,
-			AES_MODE_ECB, AES_DIR_ENCRYPT);
-}
-
-
-static void
-geode_decrypt(struct crypto_tfm *tfm, u8 *out, const u8 *in)
-{
-	const struct geode_aes_tfm_ctx *tctx = crypto_tfm_ctx(tfm);
-
-	if (unlikely(tctx->keylen != AES_KEYSIZE_128)) {
-		crypto_cipher_decrypt_one(tctx->fallback.cip, out, in);
-		return;
-	}
-
-	geode_aes_crypt(tctx, in, out, AES_BLOCK_SIZE, NULL,
-			AES_MODE_ECB, AES_DIR_DECRYPT);
-}
-
-static int fallback_init_cip(struct crypto_tfm *tfm)
-{
-	const char *name = crypto_tfm_alg_name(tfm);
-	struct geode_aes_tfm_ctx *tctx = crypto_tfm_ctx(tfm);
-
-	tctx->fallback.cip = crypto_alloc_cipher(name, 0,
-						 CRYPTO_ALG_NEED_FALLBACK);
-
-	if (IS_ERR(tctx->fallback.cip)) {
-		printk(KERN_ERR "Error allocating fallback algo %s\n", name);
-		return PTR_ERR(tctx->fallback.cip);
-	}
-
-	return 0;
-}
-
-static void fallback_exit_cip(struct crypto_tfm *tfm)
-{
-	struct geode_aes_tfm_ctx *tctx = crypto_tfm_ctx(tfm);
-
-	crypto_free_cipher(tctx->fallback.cip);
-}
-
-static struct crypto_alg geode_alg = {
-	.cra_name			=	"aes",
-	.cra_driver_name	=	"geode-aes",
-	.cra_priority		=	300,
-	.cra_alignmask		=	15,
-	.cra_flags			=	CRYPTO_ALG_TYPE_CIPHER |
-							CRYPTO_ALG_NEED_FALLBACK,
-	.cra_init			=	fallback_init_cip,
-	.cra_exit			=	fallback_exit_cip,
-	.cra_blocksize		=	AES_BLOCK_SIZE,
-	.cra_ctxsize		=	sizeof(struct geode_aes_tfm_ctx),
-	.cra_module			=	THIS_MODULE,
-	.cra_u				=	{
-		.cipher	=	{
-			.cia_min_keysize	=	AES_MIN_KEY_SIZE,
-			.cia_max_keysize	=	AES_MAX_KEY_SIZE,
-			.cia_setkey			=	geode_setkey_cip,
-			.cia_encrypt		=	geode_encrypt,
-			.cia_decrypt		=	geode_decrypt
-		}
-	}
-};
-
-static int geode_init_skcipher(struct crypto_skcipher *tfm)
-{
-	const char *name = crypto_tfm_alg_name(&tfm->base);
-	struct geode_aes_tfm_ctx *tctx = crypto_skcipher_ctx(tfm);
-
-	tctx->fallback.skcipher =
-		crypto_alloc_skcipher(name, 0, CRYPTO_ALG_NEED_FALLBACK |
-				      CRYPTO_ALG_ASYNC);
-	if (IS_ERR(tctx->fallback.skcipher)) {
-		printk(KERN_ERR "Error allocating fallback algo %s\n", name);
-		return PTR_ERR(tctx->fallback.skcipher);
-	}
-
-	crypto_skcipher_set_reqsize(tfm, sizeof(struct skcipher_request) +
-				    crypto_skcipher_reqsize(tctx->fallback.skcipher));
-	return 0;
-}
-
-static void geode_exit_skcipher(struct crypto_skcipher *tfm)
-{
-	struct geode_aes_tfm_ctx *tctx = crypto_skcipher_ctx(tfm);
-
-	crypto_free_skcipher(tctx->fallback.skcipher);
-}
-
-static int geode_skcipher_crypt(struct skcipher_request *req, int mode, int dir)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	const struct geode_aes_tfm_ctx *tctx = crypto_skcipher_ctx(tfm);
-	struct skcipher_walk walk;
-	unsigned int nbytes;
-	int err;
-
-	if (unlikely(tctx->keylen != AES_KEYSIZE_128)) {
-		struct skcipher_request *subreq = skcipher_request_ctx(req);
-
-		*subreq = *req;
-		skcipher_request_set_tfm(subreq, tctx->fallback.skcipher);
-		if (dir == AES_DIR_DECRYPT)
-			return crypto_skcipher_decrypt(subreq);
-		else
-			return crypto_skcipher_encrypt(subreq);
-	}
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while ((nbytes = walk.nbytes) != 0) {
-		geode_aes_crypt(tctx, walk.src.virt.addr, walk.dst.virt.addr,
-				round_down(nbytes, AES_BLOCK_SIZE),
-				walk.iv, mode, dir);
-		err = skcipher_walk_done(&walk, nbytes % AES_BLOCK_SIZE);
-	}
-
-	return err;
-}
-
-static int geode_cbc_encrypt(struct skcipher_request *req)
-{
-	return geode_skcipher_crypt(req, AES_MODE_CBC, AES_DIR_ENCRYPT);
-}
-
-static int geode_cbc_decrypt(struct skcipher_request *req)
-{
-	return geode_skcipher_crypt(req, AES_MODE_CBC, AES_DIR_DECRYPT);
-}
-
-static int geode_ecb_encrypt(struct skcipher_request *req)
-{
-	return geode_skcipher_crypt(req, AES_MODE_ECB, AES_DIR_ENCRYPT);
-}
-
-static int geode_ecb_decrypt(struct skcipher_request *req)
-{
-	return geode_skcipher_crypt(req, AES_MODE_ECB, AES_DIR_DECRYPT);
-}
-
-static struct skcipher_alg geode_skcipher_algs[] = {
-	{
-		.base.cra_name		= "cbc(aes)",
-		.base.cra_driver_name	= "cbc-aes-geode",
-		.base.cra_priority	= 400,
-		.base.cra_flags		= CRYPTO_ALG_KERN_DRIVER_ONLY |
-					  CRYPTO_ALG_NEED_FALLBACK,
-		.base.cra_blocksize	= AES_BLOCK_SIZE,
-		.base.cra_ctxsize	= sizeof(struct geode_aes_tfm_ctx),
-		.base.cra_alignmask	= 15,
-		.base.cra_module	= THIS_MODULE,
-		.init			= geode_init_skcipher,
-		.exit			= geode_exit_skcipher,
-		.setkey			= geode_setkey_skcipher,
-		.encrypt		= geode_cbc_encrypt,
-		.decrypt		= geode_cbc_decrypt,
-		.min_keysize		= AES_MIN_KEY_SIZE,
-		.max_keysize		= AES_MAX_KEY_SIZE,
-		.ivsize			= AES_BLOCK_SIZE,
-	}, {
-		.base.cra_name		= "ecb(aes)",
-		.base.cra_driver_name	= "ecb-aes-geode",
-		.base.cra_priority	= 400,
-		.base.cra_flags		= CRYPTO_ALG_KERN_DRIVER_ONLY |
-					  CRYPTO_ALG_NEED_FALLBACK,
-		.base.cra_blocksize	= AES_BLOCK_SIZE,
-		.base.cra_ctxsize	= sizeof(struct geode_aes_tfm_ctx),
-		.base.cra_alignmask	= 15,
-		.base.cra_module	= THIS_MODULE,
-		.init			= geode_init_skcipher,
-		.exit			= geode_exit_skcipher,
-		.setkey			= geode_setkey_skcipher,
-		.encrypt		= geode_ecb_encrypt,
-		.decrypt		= geode_ecb_decrypt,
-		.min_keysize		= AES_MIN_KEY_SIZE,
-		.max_keysize		= AES_MAX_KEY_SIZE,
-	},
-};
-
-static void geode_aes_remove(struct pci_dev *dev)
-{
-	crypto_unregister_alg(&geode_alg);
-	crypto_unregister_skciphers(geode_skcipher_algs,
-				    ARRAY_SIZE(geode_skcipher_algs));
-
-	pci_iounmap(dev, _iobase);
-	_iobase = NULL;
-
-	pci_release_regions(dev);
-	pci_disable_device(dev);
-}
-
-
-static int geode_aes_probe(struct pci_dev *dev, const struct pci_device_id *id)
-{
-	int ret;
-
-	ret = pci_enable_device(dev);
-	if (ret)
-		return ret;
-
-	ret = pci_request_regions(dev, "geode-aes");
-	if (ret)
-		goto eenable;
-
-	_iobase = pci_iomap(dev, 0, 0);
-
-	if (_iobase == NULL) {
-		ret = -ENOMEM;
-		goto erequest;
-	}
-
-	/* Clear any pending activity */
-	iowrite32(AES_INTR_PENDING | AES_INTR_MASK, _iobase + AES_INTR_REG);
-
-	ret = crypto_register_alg(&geode_alg);
-	if (ret)
-		goto eiomap;
-
-	ret = crypto_register_skciphers(geode_skcipher_algs,
-					ARRAY_SIZE(geode_skcipher_algs));
-	if (ret)
-		goto ealg;
-
-	dev_notice(&dev->dev, "GEODE AES engine enabled.\n");
-	return 0;
-
- ealg:
-	crypto_unregister_alg(&geode_alg);
-
- eiomap:
-	pci_iounmap(dev, _iobase);
-
- erequest:
-	pci_release_regions(dev);
-
- eenable:
-	pci_disable_device(dev);
-
-	dev_err(&dev->dev, "GEODE AES initialization failed.\n");
-	return ret;
-}
-
-static struct pci_device_id geode_aes_tbl[] = {
-	{ PCI_VDEVICE(AMD, PCI_DEVICE_ID_AMD_LX_AES), },
-	{ 0, }
-};
-
-MODULE_DEVICE_TABLE(pci, geode_aes_tbl);
-
-static struct pci_driver geode_aes_driver = {
-	.name = "Geode LX AES",
-	.id_table = geode_aes_tbl,
-	.probe = geode_aes_probe,
-	.remove = geode_aes_remove,
-};
-
-module_pci_driver(geode_aes_driver);
-
-MODULE_AUTHOR("Advanced Micro Devices, Inc.");
-MODULE_DESCRIPTION("Geode LX Hardware AES driver");
-MODULE_LICENSE("GPL");
-MODULE_IMPORT_NS("CRYPTO_INTERNAL");
diff --git a/drivers/crypto/geode-aes.h b/drivers/crypto/geode-aes.h
deleted file mode 100644
index 6d0a0cdc76473..0000000000000
--- a/drivers/crypto/geode-aes.h
+++ /dev/null
@@ -1,58 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
-/* Copyright (C) 2003-2006, Advanced Micro Devices, Inc.
- */
-
-#ifndef _GEODE_AES_H_
-#define _GEODE_AES_H_
-
-/* driver logic flags */
-#define AES_MODE_ECB 0
-#define AES_MODE_CBC 1
-
-#define AES_DIR_DECRYPT 0
-#define AES_DIR_ENCRYPT 1
-
-#define AES_FLAGS_HIDDENKEY (1 << 0)
-
-/* Register definitions */
-
-#define AES_CTRLA_REG  0x0000
-
-#define AES_CTRL_START     0x01
-#define AES_CTRL_DECRYPT   0x00
-#define AES_CTRL_ENCRYPT   0x02
-#define AES_CTRL_WRKEY     0x04
-#define AES_CTRL_DCA       0x08
-#define AES_CTRL_SCA       0x10
-#define AES_CTRL_CBC       0x20
-
-#define AES_INTR_REG  0x0008
-
-#define AES_INTRA_PENDING (1 << 16)
-#define AES_INTRB_PENDING (1 << 17)
-
-#define AES_INTR_PENDING  (AES_INTRA_PENDING | AES_INTRB_PENDING)
-#define AES_INTR_MASK     0x07
-
-#define AES_SOURCEA_REG   0x0010
-#define AES_DSTA_REG      0x0014
-#define AES_LENA_REG      0x0018
-#define AES_WRITEKEY0_REG 0x0030
-#define AES_WRITEIV0_REG  0x0040
-
-/*  A very large counter that is used to gracefully bail out of an
- *  operation in case of trouble
- */
-
-#define AES_OP_TIMEOUT    0x50000
-
-struct geode_aes_tfm_ctx {
-	u8 key[AES_KEYSIZE_128];
-	union {
-		struct crypto_skcipher *skcipher;
-		struct crypto_cipher *cip;
-	} fallback;
-	u32 keylen;
-};
-
-#endif

base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
prerequisite-patch-id: 0f053ed8f52fc28fe0f7335747a8e385d6644be0
-- 
2.56.1.915.g69d5ec7298-goog

