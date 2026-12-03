Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285044;
	b=N/tHmlRD8CvL4J+scDIgK5Q9PC07/RJaMsC5CJrvTWJ1jPh2WSluuSGrYF6Pw5K4qwMx
	 2Ufj6vTZlzrNDmR3Ycm8elTYWc+l4NbRx6b1OlmigtKQm+4x1FHDDZRyuuJ1Gs+XtWlbY
	 i7Hmfzd+ewb2flSOpzEwujV9ZL/MqXvrOu00ZWuIAu7GUJnAGHM4HdHS/HhFF7iYDIE9+
	 pWMTwpQZnIgIOiV8QE05+85KZpmQOslbYQBcrx/GyHTUqKy+gXXKh1s2St1q4yfagQ9k1
	 Oj/ktwccAd4anXTW2pPTH7EKexXZjtuwF9ExpW+5hai43xIHqxR1XAur2j5nC+w0a6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GgNrFupHZ3sO+iW5OftRSJIyIYmAgDxwYyEkoSvQafk=;
	b=ncRpl775fgr623+2kNSYqyzvDLVMkjTXmfCMOkubL4o2VSlxssHotfjLFvffPAPUYChC
	 8HCgBoxHB4R/4+A2U63++SGiP52HWRIXFfDBZnSHCPJB78ZCF3n+xKS8a9rDbox1mKbWX
	 se8Kapvy6WhIHL3cGrtEV7HxN2dGsRbNTs9BcRK8wnXoBL63kJ38yVh1+ktYxJyLkSKw0
	 8ih51/e34cWmKBi8oGL+RRD+elkl1oLp6RnuCwMXoSGcZtXkHWrj4BHZRLpBCdeNmfFJs
	 DflLuYi0Qmb5ndvVD6Z1elWTQ2JTOvSMyJFQTe77GO+a6qsziJqWbqk/33SlXzZxJ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DimqiHTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D23A606A330
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 08:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DimqiHTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A3A1F00893;
	Thu,  3 Dec 2026 08:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285044;
	bh=GgNrFupHZ3sO+iW5OftRSJIyIYmAgDxwYyEkoSvQafk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DimqiHTaCfaCg2+D32sNL8IBvuhl8kLMHS2ta4ggMxSOWvX9TEtiJKt6XVqF5fxX2
	 EHbQIuoQmrAJ3VQRuB8cEiOlyp15A1eQR+EuDDVq3koi1Vwt8kK97driZuDrtu2lh3
	 QJVCY2rVl+touK95Q9vshJNHiGPDgS9+D0i86Yu1Om69naF7/6ID1Rl44fvqswRSoN
	 nmpvS8ekIoT0aguBsjXWL4O6SyjNog/XcIIb9dbM7vfBvgrW9oH+UdMMdDbSURZXSZ
	 wciYZfMhDVepmxs4OioM8eZGjA992cAz2dRbpCg95Q8Trqi9/PyKckV96tSNXzckpv
	 hGishbGhtUD6w==
From: Eric Biggers <ebiggers@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: Danny Tsen <dtsen@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 2/5] crypto: cryptd - Remove unused AEAD functions
Date: Thu,  3 Dec 2026 00:03:30 -0800
Message-ID: <20261203080333.145409-3-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203080333.145409-1-ebiggers@kernel.org>
References: <20261203080333.145409-1-ebiggers@kernel.org>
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

Remove functions that were used only by the now-removed crypto_simd
module.

This eliminates the need for <crypto/cryptd.h>, so delete that too.
(Delete the includes of it from the marvell drivers, which weren't
necessary anyway.)

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/cryptd.c                               | 51 -------------------
 .../crypto/marvell/octeontx/otx_cptvf_algs.c  |  1 -
 .../marvell/octeontx2/otx2_cptvf_algs.c       |  1 -
 include/crypto/cryptd.h                       | 39 --------------
 4 files changed, 92 deletions(-)
 delete mode 100644 include/crypto/cryptd.h

diff --git a/crypto/cryptd.c b/crypto/cryptd.c
index d8dbf07ab4269..9c6a7c14f0e43 100644
--- a/crypto/cryptd.c
+++ b/crypto/cryptd.c
@@ -15,7 +15,6 @@
 #include <crypto/internal/hash.h>
 #include <crypto/internal/aead.h>
 #include <crypto/internal/skcipher.h>
-#include <crypto/cryptd.h>
 #include <linux/refcount.h>
 #include <linux/err.h>
 #include <linux/init.h>
@@ -937,56 +936,6 @@ static struct crypto_template cryptd_tmpl = {
 	.module = THIS_MODULE,
 };
 
-struct cryptd_aead *cryptd_alloc_aead(const char *alg_name,
-						  u32 type, u32 mask)
-{
-	char cryptd_alg_name[CRYPTO_MAX_ALG_NAME];
-	struct cryptd_aead_ctx *ctx;
-	struct crypto_aead *tfm;
-
-	if (snprintf(cryptd_alg_name, CRYPTO_MAX_ALG_NAME,
-		     "cryptd(%s)", alg_name) >= CRYPTO_MAX_ALG_NAME)
-		return ERR_PTR(-EINVAL);
-	tfm = crypto_alloc_aead(cryptd_alg_name, type, mask);
-	if (IS_ERR(tfm))
-		return ERR_CAST(tfm);
-	if (tfm->base.__crt_alg->cra_module != THIS_MODULE) {
-		crypto_free_aead(tfm);
-		return ERR_PTR(-EINVAL);
-	}
-
-	ctx = crypto_aead_ctx(tfm);
-	refcount_set(&ctx->refcnt, 1);
-
-	return __cryptd_aead_cast(tfm);
-}
-EXPORT_SYMBOL_GPL(cryptd_alloc_aead);
-
-struct crypto_aead *cryptd_aead_child(struct cryptd_aead *tfm)
-{
-	struct cryptd_aead_ctx *ctx;
-	ctx = crypto_aead_ctx(&tfm->base);
-	return ctx->child;
-}
-EXPORT_SYMBOL_GPL(cryptd_aead_child);
-
-bool cryptd_aead_queued(struct cryptd_aead *tfm)
-{
-	struct cryptd_aead_ctx *ctx = crypto_aead_ctx(&tfm->base);
-
-	return refcount_read(&ctx->refcnt) - 1;
-}
-EXPORT_SYMBOL_GPL(cryptd_aead_queued);
-
-void cryptd_free_aead(struct cryptd_aead *tfm)
-{
-	struct cryptd_aead_ctx *ctx = crypto_aead_ctx(&tfm->base);
-
-	if (refcount_dec_and_test(&ctx->refcnt))
-		crypto_free_aead(&tfm->base);
-}
-EXPORT_SYMBOL_GPL(cryptd_free_aead);
-
 static int __init cryptd_init(void)
 {
 	int err;
diff --git a/drivers/crypto/marvell/octeontx/otx_cptvf_algs.c b/drivers/crypto/marvell/octeontx/otx_cptvf_algs.c
index 2f088afc536df..3a8e0b5b058d0 100644
--- a/drivers/crypto/marvell/octeontx/otx_cptvf_algs.c
+++ b/drivers/crypto/marvell/octeontx/otx_cptvf_algs.c
@@ -10,7 +10,6 @@
 
 #include <crypto/aes.h>
 #include <crypto/authenc.h>
-#include <crypto/cryptd.h>
 #include <crypto/des.h>
 #include <crypto/internal/aead.h>
 #include <crypto/sha1.h>
diff --git a/drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c b/drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c
index 8d74e0274fdf8..13aebe0dbe73c 100644
--- a/drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c
+++ b/drivers/crypto/marvell/octeontx2/otx2_cptvf_algs.c
@@ -3,7 +3,6 @@
 
 #include <crypto/aes.h>
 #include <crypto/authenc.h>
-#include <crypto/cryptd.h>
 #include <crypto/des.h>
 #include <crypto/internal/aead.h>
 #include <crypto/sha1.h>
diff --git a/include/crypto/cryptd.h b/include/crypto/cryptd.h
deleted file mode 100644
index 29c5878a3609c..0000000000000
--- a/include/crypto/cryptd.h
+++ /dev/null
@@ -1,39 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * Software async crypto daemon
- *
- * Added AEAD support to cryptd.
- *    Authors: Tadeusz Struk (tadeusz.struk@intel.com)
- *             Adrian Hoban <adrian.hoban@intel.com>
- *             Gabriele Paoloni <gabriele.paoloni@intel.com>
- *             Aidan O'Mahony (aidan.o.mahony@intel.com)
- *    Copyright (c) 2010, Intel Corporation.
- */
-
-#ifndef _CRYPTO_CRYPT_H
-#define _CRYPTO_CRYPT_H
-
-#include <linux/types.h>
-
-#include <crypto/aead.h>
-
-struct cryptd_aead {
-	struct crypto_aead base;
-};
-
-static inline struct cryptd_aead *__cryptd_aead_cast(
-	struct crypto_aead *tfm)
-{
-	return (struct cryptd_aead *)tfm;
-}
-
-struct cryptd_aead *cryptd_alloc_aead(const char *alg_name,
-					  u32 type, u32 mask);
-
-struct crypto_aead *cryptd_aead_child(struct cryptd_aead *tfm);
-/* Must be called without moving CPUs. */
-bool cryptd_aead_queued(struct cryptd_aead *tfm);
-
-void cryptd_free_aead(struct cryptd_aead *tfm);
-
-#endif
-- 
2.56.1

