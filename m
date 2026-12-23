Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067071;
	b=nc9XYqYavN8JJ9AdiBX6ZGHf+jKTiMqP7zQr3E05UtBYh+hKJ/b2t2rOPeIwpcfssus/
	 kEpeM8H3J58WNUCVZfWxfuvnh1tX4BiSctmQcYsqi1SBfNupbbgMEGN6I+01lS8Xv8p/s
	 DeTI0ecHISdaYvuv/OwBpjTRvj/2iNpmptpkxIcBslIz1NukqxyeNxh1wDDAnqhof4jjF
	 9JO0G+DkGtOtfS7ZYGuw73deeMuEnekvX0o8n5bfrYpo+m3UnmjfgZ4dqJJXB/R5ZLoH+
	 oU8GjwkTQprbaJ/lVIYKvWeI7i+yRDy9OtxYN7Uywn9b0TI3Zt5hHRDSgRLyqUWvGtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3PqG46DRNVBdEfa7VwMcBFlJb/WV5pDxxOg321oyv8Y=;
	b=x8q3c7RLqKjSkhXgoRygCg4MEeVS8kfcxJqhcKV3LEg/No/RoFrgHnDwWWGvRye6q7mW
	 cVLAhT7pTX2m6dOyjKqJqk9NicPQ/jBCDqHKQFNRMuie5I32uPRw8BnZBbzGjei4oPJbo
	 BlrqL9OfGZUKvtbEitJ8jUsE+QYfPAoGUHMY5/dxn1AhoTnAUrwt6h6QQEVrbM2/MuADL
	 4d/VG7nVAyThH5bC1tn+mqPFHTn0RAYq+cQIJeRlPBNu30s8XyzYvg7JnYixyvdycdIRp
	 UsJ2PlUtcR4k/mZnwzZ4jlAO934wrWYD+r8+jZquaU8pR/TWdBSCJlGavFUbzpe8NRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auaqXc8U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6D6606A339
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 23:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auaqXc8U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8694B1F000DB;
	Wed, 23 Dec 2026 23:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067071;
	bh=3PqG46DRNVBdEfa7VwMcBFlJb/WV5pDxxOg321oyv8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=auaqXc8UumnBbcPcLgCfZMvICRGJYSrD7LAj4IJYD55CZhuafbBaTdJWlrfnSk/ub
	 dHjU4wuoWnJYsAB3LItslqq8ajOHyllVEPGboZA7YhodRXum8AuX0kQiG+vsLA1zOF
	 sTA0NQrwmvfjGv1i4oMOCBl+zHMisde3KuEFlgKOetlL8kQxNTOYily/gFJeoLdAB/
	 0p7vfZaQM5KEjxJ6vr3aAodrl7TlPQhUaZkglieLsN3GtnieZwrFgYGS6h/JcWNj8R
	 DUlTheFhtritWNtAXJWgn526ExHWwyFHadgWtdDI2m77pgA6wb3Ic+FIQflMuWQ9xS
	 PbuFjRbW/LmmQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 2/6] crypto: ecb - Convert from lskcipher back to skcipher
Date: Wed, 23 Dec 2026 15:02:14 -0800
Message-ID: <20261223230218.34649-3-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223230218.34649-1-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org>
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

lskcipher has existed for three years but never really got going.  The
only implementations of it have been arc4 (now removed) and the ecb and
cbc templates.  testmgr.c has never tested lskcipher directly, and it's
had quite a few bugs.  The lskcipher API is also unused; BPF crypto used
it for a while but now just uses lib/crypto/ instead.

It isn't worth keeping the ~1300 lines of unused lskcipher code around,
especially given the redundancy with lib/crypto/.

As a prerequisite for removing it, update the ecb template to expose an
"skcipher" algorithm instead of an "lskcipher" algorithm.  That is,
revert the changes to ecb.c from commit 32a8dc4afcfb ("crypto: ecb -
Convert from skcipher to lskcipher") and commit 0ae4dcc1ebf6 ("crypto:
skcipher - Add internal state support").

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/ecb.c | 192 +++++++++------------------------------------------
 1 file changed, 34 insertions(+), 158 deletions(-)

diff --git a/crypto/ecb.c b/crypto/ecb.c
index cd1b20456dad2..729a8d1018e1d 100644
--- a/crypto/ecb.c
+++ b/crypto/ecb.c
@@ -5,198 +5,75 @@
  * Copyright (c) 2006 Herbert Xu <herbert@gondor.apana.org.au>
  */
 
+#include <crypto/algapi.h>
 #include <crypto/internal/cipher.h>
 #include <crypto/internal/skcipher.h>
 #include <linux/err.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
-#include <linux/slab.h>
 
-static int crypto_ecb_crypt(struct crypto_cipher *cipher, const u8 *src,
-			    u8 *dst, unsigned nbytes, bool final,
+static int crypto_ecb_crypt(struct skcipher_request *req,
+			    struct crypto_cipher *cipher,
 			    void (*fn)(struct crypto_tfm *, u8 *, const u8 *))
 {
 	const unsigned int bsize = crypto_cipher_blocksize(cipher);
+	struct skcipher_walk walk;
+	unsigned int nbytes;
+	int err;
+
+	err = skcipher_walk_virt(&walk, req, false);
 
-	while (nbytes >= bsize) {
-		fn(crypto_cipher_tfm(cipher), dst, src);
+	while ((nbytes = walk.nbytes) != 0) {
+		const u8 *src = walk.src.virt.addr;
+		u8 *dst = walk.dst.virt.addr;
 
-		src += bsize;
-		dst += bsize;
+		do {
+			fn(crypto_cipher_tfm(cipher), dst, src);
 
-		nbytes -= bsize;
+			src += bsize;
+			dst += bsize;
+		} while ((nbytes -= bsize) >= bsize);
+
+		err = skcipher_walk_done(&walk, nbytes);
 	}
 
-	return nbytes && final ? -EINVAL : nbytes;
+	return err;
 }
 
-static int crypto_ecb_encrypt2(struct crypto_lskcipher *tfm, const u8 *src,
-			       u8 *dst, unsigned len, u8 *iv, u32 flags)
+static int crypto_ecb_encrypt(struct skcipher_request *req)
 {
-	struct crypto_cipher **ctx = crypto_lskcipher_ctx(tfm);
-	struct crypto_cipher *cipher = *ctx;
+	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
+	struct crypto_cipher *cipher = skcipher_cipher_simple(tfm);
 
-	return crypto_ecb_crypt(cipher, src, dst, len,
-				flags & CRYPTO_LSKCIPHER_FLAG_FINAL,
+	return crypto_ecb_crypt(req, cipher,
 				crypto_cipher_alg(cipher)->cia_encrypt);
 }
 
-static int crypto_ecb_decrypt2(struct crypto_lskcipher *tfm, const u8 *src,
-			       u8 *dst, unsigned len, u8 *iv, u32 flags)
+static int crypto_ecb_decrypt(struct skcipher_request *req)
 {
-	struct crypto_cipher **ctx = crypto_lskcipher_ctx(tfm);
-	struct crypto_cipher *cipher = *ctx;
+	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
+	struct crypto_cipher *cipher = skcipher_cipher_simple(tfm);
 
-	return crypto_ecb_crypt(cipher, src, dst, len,
-				flags & CRYPTO_LSKCIPHER_FLAG_FINAL,
+	return crypto_ecb_crypt(req, cipher,
 				crypto_cipher_alg(cipher)->cia_decrypt);
 }
 
-static int lskcipher_setkey_simple2(struct crypto_lskcipher *tfm,
-				    const u8 *key, unsigned int keylen)
-{
-	struct crypto_cipher **ctx = crypto_lskcipher_ctx(tfm);
-	struct crypto_cipher *cipher = *ctx;
-
-	crypto_cipher_clear_flags(cipher, CRYPTO_TFM_REQ_MASK);
-	crypto_cipher_set_flags(cipher, crypto_lskcipher_get_flags(tfm) &
-				CRYPTO_TFM_REQ_MASK);
-	return crypto_cipher_setkey(cipher, key, keylen);
-}
-
-static int lskcipher_init_tfm_simple2(struct crypto_lskcipher *tfm)
-{
-	struct lskcipher_instance *inst = lskcipher_alg_instance(tfm);
-	struct crypto_cipher **ctx = crypto_lskcipher_ctx(tfm);
-	struct crypto_cipher_spawn *spawn;
-	struct crypto_cipher *cipher;
-
-	spawn = lskcipher_instance_ctx(inst);
-	cipher = crypto_spawn_cipher(spawn);
-	if (IS_ERR(cipher))
-		return PTR_ERR(cipher);
-
-	*ctx = cipher;
-	return 0;
-}
-
-static void lskcipher_exit_tfm_simple2(struct crypto_lskcipher *tfm)
-{
-	struct crypto_cipher **ctx = crypto_lskcipher_ctx(tfm);
-
-	crypto_free_cipher(*ctx);
-}
-
-static void lskcipher_free_instance_simple2(struct lskcipher_instance *inst)
-{
-	crypto_drop_cipher(lskcipher_instance_ctx(inst));
-	kfree(inst);
-}
-
-static struct lskcipher_instance *lskcipher_alloc_instance_simple2(
-	struct crypto_template *tmpl, struct rtattr **tb)
-{
-	struct crypto_cipher_spawn *spawn;
-	struct lskcipher_instance *inst;
-	struct crypto_alg *cipher_alg;
-	u32 mask;
-	int err;
-
-	err = crypto_check_attr_type(tb, CRYPTO_ALG_TYPE_LSKCIPHER, &mask);
-	if (err)
-		return ERR_PTR(err);
-
-	inst = kzalloc(sizeof(*inst) + sizeof(*spawn), GFP_KERNEL);
-	if (!inst)
-		return ERR_PTR(-ENOMEM);
-	spawn = lskcipher_instance_ctx(inst);
-
-	err = crypto_grab_cipher(spawn, lskcipher_crypto_instance(inst),
-				 crypto_attr_alg_name(tb[1]), 0, mask);
-	if (err)
-		goto err_free_inst;
-	cipher_alg = crypto_spawn_cipher_alg(spawn);
-
-	err = crypto_inst_setname(lskcipher_crypto_instance(inst), tmpl->name,
-				  cipher_alg);
-	if (err)
-		goto err_free_inst;
-
-	inst->free = lskcipher_free_instance_simple2;
-
-	/* Default algorithm properties, can be overridden */
-	inst->alg.co.base.cra_blocksize = cipher_alg->cra_blocksize;
-	inst->alg.co.base.cra_alignmask = cipher_alg->cra_alignmask;
-	inst->alg.co.base.cra_priority = cipher_alg->cra_priority;
-	inst->alg.co.min_keysize = cipher_alg->cra_cipher.cia_min_keysize;
-	inst->alg.co.max_keysize = cipher_alg->cra_cipher.cia_max_keysize;
-	inst->alg.co.ivsize = cipher_alg->cra_blocksize;
-
-	/* Use struct crypto_cipher * by default, can be overridden */
-	inst->alg.co.base.cra_ctxsize = sizeof(struct crypto_cipher *);
-	inst->alg.setkey = lskcipher_setkey_simple2;
-	inst->alg.init = lskcipher_init_tfm_simple2;
-	inst->alg.exit = lskcipher_exit_tfm_simple2;
-
-	return inst;
-
-err_free_inst:
-	lskcipher_free_instance_simple2(inst);
-	return ERR_PTR(err);
-}
-
-static int crypto_ecb_create2(struct crypto_template *tmpl, struct rtattr **tb)
+static int crypto_ecb_create(struct crypto_template *tmpl, struct rtattr **tb)
 {
-	struct lskcipher_instance *inst;
+	struct skcipher_instance *inst;
 	int err;
 
-	inst = lskcipher_alloc_instance_simple2(tmpl, tb);
+	inst = skcipher_alloc_instance_simple(tmpl, tb);
 	if (IS_ERR(inst))
 		return PTR_ERR(inst);
 
-	/* ECB mode doesn't take an IV */
-	inst->alg.co.ivsize = 0;
-
-	inst->alg.encrypt = crypto_ecb_encrypt2;
-	inst->alg.decrypt = crypto_ecb_decrypt2;
-
-	err = lskcipher_register_instance(tmpl, inst);
-	if (err)
-		inst->free(inst);
-
-	return err;
-}
-
-static int crypto_ecb_create(struct crypto_template *tmpl, struct rtattr **tb)
-{
-	struct crypto_lskcipher_spawn *spawn;
-	struct lskcipher_alg *cipher_alg;
-	struct lskcipher_instance *inst;
-	int err;
-
-	inst = lskcipher_alloc_instance_simple(tmpl, tb);
-	if (IS_ERR(inst)) {
-		err = crypto_ecb_create2(tmpl, tb);
-		return err;
-	}
-
-	spawn = lskcipher_instance_ctx(inst);
-	cipher_alg = crypto_lskcipher_spawn_alg(spawn);
-
-	/* ECB mode doesn't take an IV */
-	inst->alg.co.ivsize = 0;
-	if (cipher_alg->co.ivsize)
-		return -EINVAL;
+	inst->alg.ivsize = 0; /* ECB mode doesn't take an IV */
 
-	inst->alg.co.base.cra_ctxsize = cipher_alg->co.base.cra_ctxsize;
-	inst->alg.setkey = cipher_alg->setkey;
-	inst->alg.encrypt = cipher_alg->encrypt;
-	inst->alg.decrypt = cipher_alg->decrypt;
-	inst->alg.init = cipher_alg->init;
-	inst->alg.exit = cipher_alg->exit;
+	inst->alg.encrypt = crypto_ecb_encrypt;
+	inst->alg.decrypt = crypto_ecb_decrypt;
 
-	err = lskcipher_register_instance(tmpl, inst);
+	err = skcipher_register_instance(tmpl, inst);
 	if (err)
 		inst->free(inst);
 
@@ -225,4 +102,3 @@ module_exit(crypto_ecb_module_exit);
 MODULE_LICENSE("GPL");
 MODULE_DESCRIPTION("ECB block cipher mode of operation");
 MODULE_ALIAS_CRYPTO("ecb");
-MODULE_IMPORT_NS("CRYPTO_INTERNAL");
-- 
2.98.0

