Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285044;
	b=ZQRhaf8oI8bf9CH5caSpPuVXjRc7UUo57twhe0dJHP5bmnKdpzf7xcG6LTi4FKG/Vukn
	 dIXhNA+qzstW3OgEnJAj9/pMDts5+WESkB/7PmEP0E/XYFZBMrsGjinePUbYOF+sl9wuU
	 /4D3qaMrdp8lk89Uk0/62AN+sUEztoRCOHayJc/zySE+Px185qDycvOj1McOcX+SCEOfy
	 91xTKxk8mAYcKeg/7Y24cxWa2lZrU+UM1EH4limf2M2B5wK1mDYebLiVmxZnZr+v+jCQ9
	 JosPMWufn/KSdGQeB3X1ocKgcfQ2GC8KLdLhHZiA5bJXReSMKxiInidTNejXR3Xrw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=06SbBxdlLnezHS70OnCbZMZObZ0yVoubZUuMpjXKPpY=;
	b=5H96ck10Nc7SxBW7VSMQZ2Am6zKaU9x4aENnzQUmjO9WoioQ24U6WshVQrZIW9dBIOCy
	 WKSnfyZDXqBtPfDP9L8Ca1YaCoz/HhzN46Uz5ccuXt5sMeY+YKMC8Vmf8SXaOxyS+UkxJ
	 kcsnKKtg6IzXYDdOs9rzRJiWaZdheWt35HZkiAMfjQouqcIyFUFmra/V+7RZSfa90U+xy
	 Tr6IiMwwKxOloSYhyAINt/2hmL+4TxFtRqj3XRxEmR0MWs5r/f0JtThkpsPMP7/1VUgqQ
	 FPhPST1n2gZVa0c+b3LNv6CKMhsWMlkpXm+bOvlfWz+M/vT60eXtqy9rB2o60kEc6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDqZCFYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C654F606A336
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 08:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDqZCFYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766281F000C1;
	Thu,  3 Dec 2026 08:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285044;
	bh=06SbBxdlLnezHS70OnCbZMZObZ0yVoubZUuMpjXKPpY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BDqZCFYVdq8hfMN6eLIMe3HAM60LWlAcUH6RiP1USnKwaAVlLRMXV0fOW6CyH85im
	 Ep9TCSlhIHgNXdUCkNBsU3KxrocfG0Fe1jW1CkRe6LgvOEks7aqblh56MoqTWljCzh
	 KHBbSuYZ9prgx6uqrKTM0X/t2PBU5ggx4NHD1vkRoy/9RoxtbOCH2nQ0wv2opQUHn4
	 1E9f6+c1QE5Xtovmeous1x90sJVuDEpWTp+P3EgoS0KmFEx0YQBmIFwXRqYqGf9LIg
	 WegKDFiBURFyv1fx5WrifD1TtcycT2vvEKqqO5NozFj42V/xZuPRZ3L3Fta30l1ePJ
	 mQ4j0NU+/NYnA==
From: Eric Biggers <ebiggers@kernel.org>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: Danny Tsen <dtsen@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 4/5] crypto: cryptd - Remove unused CRYPTO_ALG_INTERNAL support
Date: Thu,  3 Dec 2026 00:03:32 -0800
Message-ID: <20261203080333.145409-5-ebiggers@kernel.org>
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

cryptd's support for wrapping CRYPTO_ALG_INTERNAL algorithms existed
only for crypto_simd, which registered CRYPTO_ALG_INTERNAL algorithms
and wrapped them via cryptd_alloc_*().

However, with crypto_simd and the cryptd_alloc_*() helpers now removed,
nothing uses cryptd to wrap CRYPTO_ALG_INTERNAL algorithms anymore.

Therefore, remove the CRYPTO_ALG_INTERNAL handling.

This makes cryptd behave like all the other crypto templates and reject
CRYPTO_ALG_INTERNAL algorithms.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/cryptd.c | 44 +++++++++++---------------------------------
 1 file changed, 11 insertions(+), 33 deletions(-)

diff --git a/crypto/cryptd.c b/crypto/cryptd.c
index 29dde50f93603..7e871715117aa 100644
--- a/crypto/cryptd.c
+++ b/crypto/cryptd.c
@@ -181,20 +181,10 @@ static inline struct cryptd_queue *cryptd_get_queue(struct crypto_tfm *tfm)
 	return ictx->queue;
 }
 
-static void cryptd_type_and_mask(struct crypto_attr_type *algt,
-				 u32 *type, u32 *mask)
+static u32 cryptd_mask(struct crypto_attr_type *algt)
 {
-	/*
-	 * cryptd is allowed to wrap internal algorithms, but in that case the
-	 * resulting cryptd instance will be marked as internal as well.
-	 */
-	*type = algt->type & CRYPTO_ALG_INTERNAL;
-	*mask = algt->mask & CRYPTO_ALG_INTERNAL;
-
 	/* No point in cryptd wrapping an algorithm that's already async. */
-	*mask |= CRYPTO_ALG_ASYNC;
-
-	*mask |= crypto_algt_inherited_mask(algt);
+	return crypto_algt_inherited_mask(algt) | CRYPTO_ALG_ASYNC;
 }
 
 static int cryptd_init_instance(struct crypto_instance *inst,
@@ -364,12 +354,9 @@ static int cryptd_create_skcipher(struct crypto_template *tmpl,
 	struct skcipherd_instance_ctx *ctx;
 	struct skcipher_instance *inst;
 	struct skcipher_alg_common *alg;
-	u32 type;
-	u32 mask;
+	u32 mask = cryptd_mask(algt);
 	int err;
 
-	cryptd_type_and_mask(algt, &type, &mask);
-
 	inst = kzalloc(sizeof(*inst) + sizeof(*ctx), GFP_KERNEL);
 	if (!inst)
 		return -ENOMEM;
@@ -378,7 +365,7 @@ static int cryptd_create_skcipher(struct crypto_template *tmpl,
 	ctx->queue = queue;
 
 	err = crypto_grab_skcipher(&ctx->spawn, skcipher_crypto_instance(inst),
-				   crypto_attr_alg_name(tb[1]), type, mask);
+				   crypto_attr_alg_name(tb[1]), 0, mask);
 	if (err)
 		goto err_free_inst;
 
@@ -387,8 +374,7 @@ static int cryptd_create_skcipher(struct crypto_template *tmpl,
 	if (err)
 		goto err_free_inst;
 
-	inst->alg.base.cra_flags |= CRYPTO_ALG_ASYNC |
-		(alg->base.cra_flags & CRYPTO_ALG_INTERNAL);
+	inst->alg.base.cra_flags |= CRYPTO_ALG_ASYNC;
 	inst->alg.ivsize = alg->ivsize;
 	inst->alg.chunksize = alg->chunksize;
 	inst->alg.min_keysize = alg->min_keysize;
@@ -629,12 +615,9 @@ static int cryptd_create_hash(struct crypto_template *tmpl, struct rtattr **tb,
 	struct hashd_instance_ctx *ctx;
 	struct ahash_instance *inst;
 	struct shash_alg *alg;
-	u32 type;
-	u32 mask;
+	u32 mask = cryptd_mask(algt);
 	int err;
 
-	cryptd_type_and_mask(algt, &type, &mask);
-
 	inst = kzalloc(sizeof(*inst) + sizeof(*ctx), GFP_KERNEL);
 	if (!inst)
 		return -ENOMEM;
@@ -643,7 +626,7 @@ static int cryptd_create_hash(struct crypto_template *tmpl, struct rtattr **tb,
 	ctx->queue = queue;
 
 	err = crypto_grab_shash(&ctx->spawn, ahash_crypto_instance(inst),
-				crypto_attr_alg_name(tb[1]), type, mask);
+				crypto_attr_alg_name(tb[1]), 0, mask);
 	if (err)
 		goto err_free_inst;
 	alg = crypto_spawn_shash_alg(&ctx->spawn);
@@ -653,8 +636,7 @@ static int cryptd_create_hash(struct crypto_template *tmpl, struct rtattr **tb,
 		goto err_free_inst;
 
 	inst->alg.halg.base.cra_flags |= CRYPTO_ALG_ASYNC |
-		(alg->base.cra_flags & (CRYPTO_ALG_INTERNAL|
-					CRYPTO_ALG_OPTIONAL_KEY));
+		(alg->base.cra_flags & CRYPTO_ALG_OPTIONAL_KEY);
 	inst->alg.halg.digestsize = alg->digestsize;
 	inst->alg.halg.statesize = alg->statesize;
 	inst->alg.halg.base.cra_ctxsize = sizeof(struct cryptd_hash_ctx);
@@ -828,12 +810,9 @@ static int cryptd_create_aead(struct crypto_template *tmpl,
 	struct aead_instance_ctx *ctx;
 	struct aead_instance *inst;
 	struct aead_alg *alg;
-	u32 type;
-	u32 mask;
+	u32 mask = cryptd_mask(algt);
 	int err;
 
-	cryptd_type_and_mask(algt, &type, &mask);
-
 	inst = kzalloc(sizeof(*inst) + sizeof(*ctx), GFP_KERNEL);
 	if (!inst)
 		return -ENOMEM;
@@ -842,7 +821,7 @@ static int cryptd_create_aead(struct crypto_template *tmpl,
 	ctx->queue = queue;
 
 	err = crypto_grab_aead(&ctx->aead_spawn, aead_crypto_instance(inst),
-			       crypto_attr_alg_name(tb[1]), type, mask);
+			       crypto_attr_alg_name(tb[1]), 0, mask);
 	if (err)
 		goto err_free_inst;
 
@@ -851,8 +830,7 @@ static int cryptd_create_aead(struct crypto_template *tmpl,
 	if (err)
 		goto err_free_inst;
 
-	inst->alg.base.cra_flags |= CRYPTO_ALG_ASYNC |
-		(alg->base.cra_flags & CRYPTO_ALG_INTERNAL);
+	inst->alg.base.cra_flags |= CRYPTO_ALG_ASYNC;
 	inst->alg.base.cra_ctxsize = sizeof(struct cryptd_aead_ctx);
 
 	inst->alg.ivsize = crypto_aead_alg_ivsize(alg);
-- 
2.56.1

