Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067072;
	b=QzX6D/7cL2u4LQRaMOu6HWP1EOA25OQn+OLNgvIqQX+EsK9Z7wwCFFHSh4nOSMOuO5tc
	 HsI4my8v2EiwtbL7OP2p6j+jKOoNNh1amhsfMyV6NiqjiSPJ9rwPhTwqIulyfg9e2Dbc7
	 xR9f871D5O4dYPXb3a6oFj9Rzu6fx5FkEexJpxA1S3o4H5/poDmSGKL26dmfl6o9fjdXw
	 3Ik+MmD9ecdVplg6eiBobpVsmiHD/zyElgqKrBi+14ZiIMGSB9IiRVtvntxqMQ8PsAfzU
	 QRb0ESpHN8vRSHIvQfhGsxfrMFLzhb96NennFj/yNrBwLvT0ayaaVliN0BIYPddCpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FT9Z9fd5s1HTWW8q3GeK1TRi+gh+ZB9BdHszdCpCQ3I=;
	b=007QkhAJBhkQAoUNkwhb6UfWvzhkhKFLjfykS4Oqo2vKw39MlcOdSHFfkv2iqmbWyh2D
	 0k+EKFEBnkV1NqM9KSTys5E95llPHT5p8sp1OyK9UYvzJz7TFcTNRwpTQjWfOXYWd6o1T
	 gm6u4hVdoaxSxVTSZB5sW1FRTrVumMJcM5Q8hBzdQtDAPYs0ngqPqMXsT072lH3LPN28b
	 HrhXN0xIqpLjgeOZuJXfCFFuckiKUVUpzevpnkUVPbNsKBcPhh/+4Kja6zTEkyTMpvGz8
	 kfI2Wo4kGIq7Dz4t+BJRjR/Mm+3f9nhu8brgueQKcWMBKgm+YbOL9Cs7UvUoHZqWwRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6K5Q45n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4BE606A33F
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 23:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6K5Q45n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0A161F000D9;
	Wed, 23 Dec 2026 23:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067072;
	bh=FT9Z9fd5s1HTWW8q3GeK1TRi+gh+ZB9BdHszdCpCQ3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P6K5Q45nJAXd6Fm1XedE8AmnbqAssC1Or323zcK9i+J4aLrhblq0v22q9xRTWUR70
	 uvEtLr0ryzKMFR4vV5Z3wryUmdt4EDdHVXo/UAHZiYSXDLm8OgfIogtjAmuOa82+1u
	 HvGMT8vcAaFAkb3WAvWKy3fBPXnd8UCGanizVZFekWoJKrl/uwVgUyiPzzLQsKMjGp
	 DvH/OQWY4RA86HEJFCEmxsPOsHUNbeMgGrEcqKdFD1jIektjb4Gi/FRxK+QdQtlrsc
	 7ODrIw7LrztM6kSvRjO9Ne6HNL3e+XN7T7BPKA/0r41DMZnoHd37mu0Wz+YeBzAH5r
	 kYKET64Y+2fWQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 3/6] crypto: skcipher - Remove lskcipher
Date: Wed, 23 Dec 2026 15:02:15 -0800
Message-ID: <20261223230218.34649-4-ebiggers@kernel.org>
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
only implementations of it have been arc4 (now removed entirely) and the
ecb and cbc templates (now converted back to skcipher).  testmgr.c has
never tested lskcipher directly, and it's had quite a few bugs.  The
lskcipher API is also unused; BPF crypto used it for a while but now
just uses lib/crypto/ instead.

It isn't worth keeping the ~1300 lines of unused lskcipher code around,
especially given the redundancy with lib/crypto/.

With no remaining users or implementations, remove the lskcipher API,
algorithm type, and skcipher-to-lskcipher adapter.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/Makefile                    |   6 +-
 crypto/cryptd.c                    |   2 +-
 crypto/essiv.c                     |   6 +-
 crypto/lskcipher.c                 | 589 -----------------------------
 crypto/skcipher.c                  | 108 +-----
 crypto/skcipher.h                  |  18 -
 crypto/testmgr.c                   |  19 -
 include/crypto/internal/skcipher.h |  91 -----
 include/crypto/skcipher.h          | 262 -------------
 include/linux/crypto.h             |   3 +-
 10 files changed, 13 insertions(+), 1091 deletions(-)
 delete mode 100644 crypto/lskcipher.c
 delete mode 100644 crypto/skcipher.h

diff --git a/crypto/Makefile b/crypto/Makefile
index 968d862c65ae5..4aff0cdb3a7b8 100644
--- a/crypto/Makefile
+++ b/crypto/Makefile
@@ -18,11 +18,7 @@ obj-$(CONFIG_CRYPTO_ALGAPI2) += crypto_algapi.o
 obj-$(CONFIG_CRYPTO_AEAD2) += aead.o
 obj-$(CONFIG_CRYPTO_GENIV) += geniv.o
 
-crypto_skcipher-y += lskcipher.o
-crypto_skcipher-y += skcipher.o
-
-obj-$(CONFIG_CRYPTO_SKCIPHER2) += crypto_skcipher.o
-
+obj-$(CONFIG_CRYPTO_SKCIPHER2) += skcipher.o
 obj-$(CONFIG_CRYPTO_SEQIV) += seqiv.o
 obj-$(CONFIG_CRYPTO_ECHAINIV) += echainiv.o
 
diff --git a/crypto/cryptd.c b/crypto/cryptd.c
index 3649a7750c65b..7490acb7b34f2 100644
--- a/crypto/cryptd.c
+++ b/crypto/cryptd.c
@@ -808,7 +808,7 @@ static int cryptd_create(struct crypto_template *tmpl, struct rtattr **tb)
 		return PTR_ERR(algt);
 
 	switch (algt->type & algt->mask & CRYPTO_ALG_TYPE_MASK) {
-	case CRYPTO_ALG_TYPE_LSKCIPHER:
+	case CRYPTO_ALG_TYPE_SKCIPHER:
 		return cryptd_create_skcipher(tmpl, tb, algt);
 	case CRYPTO_ALG_TYPE_HASH:
 		return cryptd_create_hash(tmpl, tb, algt);
diff --git a/crypto/essiv.c b/crypto/essiv.c
index 3505b2769d93c..b8412b19c0abd 100644
--- a/crypto/essiv.c
+++ b/crypto/essiv.c
@@ -472,7 +472,7 @@ static int essiv_create(struct crypto_template *tmpl, struct rtattr **tb)
 	mask = crypto_algt_inherited_mask(algt);
 
 	switch (type) {
-	case CRYPTO_ALG_TYPE_LSKCIPHER:
+	case CRYPTO_ALG_TYPE_SKCIPHER:
 		skcipher_inst = kzalloc(sizeof(*skcipher_inst) +
 					sizeof(*ictx), GFP_KERNEL);
 		if (!skcipher_inst)
@@ -571,7 +571,7 @@ static int essiv_create(struct crypto_template *tmpl, struct rtattr **tb)
 	base->cra_alignmask	= block_base->cra_alignmask;
 	base->cra_priority	= block_base->cra_priority;
 
-	if (type == CRYPTO_ALG_TYPE_LSKCIPHER) {
+	if (type == CRYPTO_ALG_TYPE_SKCIPHER) {
 		skcipher_inst->alg.setkey	= essiv_skcipher_setkey;
 		skcipher_inst->alg.encrypt	= essiv_skcipher_encrypt;
 		skcipher_inst->alg.decrypt	= essiv_skcipher_decrypt;
@@ -612,7 +612,7 @@ static int essiv_create(struct crypto_template *tmpl, struct rtattr **tb)
 out_free_hash:
 	crypto_mod_put(_hash_alg);
 out_drop_skcipher:
-	if (type == CRYPTO_ALG_TYPE_LSKCIPHER)
+	if (type == CRYPTO_ALG_TYPE_SKCIPHER)
 		crypto_drop_skcipher(&ictx->u.skcipher_spawn);
 	else
 		crypto_drop_aead(&ictx->u.aead_spawn);
diff --git a/crypto/lskcipher.c b/crypto/lskcipher.c
deleted file mode 100644
index 6c30436a11354..0000000000000
--- a/crypto/lskcipher.c
+++ /dev/null
@@ -1,589 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * Linear symmetric key cipher operations.
- *
- * Generic encrypt/decrypt wrapper for ciphers.
- *
- * Copyright (c) 2023 Herbert Xu <herbert@gondor.apana.org.au>
- */
-
-#include <linux/cryptouser.h>
-#include <linux/err.h>
-#include <linux/export.h>
-#include <linux/kernel.h>
-#include <linux/seq_file.h>
-#include <linux/slab.h>
-#include <linux/string.h>
-#include <net/netlink.h>
-#include "skcipher.h"
-
-static inline struct crypto_lskcipher *__crypto_lskcipher_cast(
-	struct crypto_tfm *tfm)
-{
-	return container_of(tfm, struct crypto_lskcipher, base);
-}
-
-static inline struct lskcipher_alg *__crypto_lskcipher_alg(
-	struct crypto_alg *alg)
-{
-	return container_of(alg, struct lskcipher_alg, co.base);
-}
-
-static int lskcipher_setkey_unaligned(struct crypto_lskcipher *tfm,
-				      const u8 *key, unsigned int keylen)
-{
-	unsigned long alignmask = crypto_lskcipher_alignmask(tfm);
-	struct lskcipher_alg *cipher = crypto_lskcipher_alg(tfm);
-	u8 *buffer, *alignbuffer;
-	unsigned long absize;
-	int ret;
-
-	absize = keylen + alignmask;
-	buffer = kmalloc(absize, GFP_ATOMIC);
-	if (!buffer)
-		return -ENOMEM;
-
-	alignbuffer = (u8 *)ALIGN((unsigned long)buffer, alignmask + 1);
-	memcpy(alignbuffer, key, keylen);
-	ret = cipher->setkey(tfm, alignbuffer, keylen);
-	kfree_sensitive(buffer);
-	return ret;
-}
-
-int crypto_lskcipher_setkey(struct crypto_lskcipher *tfm, const u8 *key,
-			    unsigned int keylen)
-{
-	unsigned long alignmask = crypto_lskcipher_alignmask(tfm);
-	struct lskcipher_alg *cipher = crypto_lskcipher_alg(tfm);
-
-	if (keylen < cipher->co.min_keysize || keylen > cipher->co.max_keysize)
-		return -EINVAL;
-
-	if ((unsigned long)key & alignmask)
-		return lskcipher_setkey_unaligned(tfm, key, keylen);
-	else
-		return cipher->setkey(tfm, key, keylen);
-}
-EXPORT_SYMBOL_GPL(crypto_lskcipher_setkey);
-
-static int crypto_lskcipher_crypt_unaligned(
-	struct crypto_lskcipher *tfm, const u8 *src, u8 *dst, unsigned len,
-	u8 *iv, int (*crypt)(struct crypto_lskcipher *tfm, const u8 *src,
-			     u8 *dst, unsigned len, u8 *iv, u32 flags))
-{
-	unsigned statesize = crypto_lskcipher_statesize(tfm);
-	unsigned ivsize = crypto_lskcipher_ivsize(tfm);
-	unsigned bs = crypto_lskcipher_blocksize(tfm);
-	unsigned cs = crypto_lskcipher_chunksize(tfm);
-	u32 flags = 0;
-	int err;
-	u8 *tiv;
-	u8 *p;
-
-	BUILD_BUG_ON(MAX_CIPHER_BLOCKSIZE > PAGE_SIZE ||
-		     MAX_CIPHER_ALIGNMASK >= PAGE_SIZE);
-
-	tiv = kmalloc(PAGE_SIZE, GFP_ATOMIC);
-	if (!tiv)
-		return -ENOMEM;
-
-	memcpy(tiv, iv, ivsize + statesize);
-
-	p = kmalloc(PAGE_SIZE, GFP_ATOMIC);
-	err = -ENOMEM;
-	if (!p)
-		goto out;
-
-	while (len >= bs) {
-		unsigned chunk = min((unsigned)PAGE_SIZE, len);
-
-		if (chunk > cs)
-			chunk &= ~(cs - 1);
-		if (chunk == len)
-			flags |= CRYPTO_LSKCIPHER_FLAG_FINAL;
-
-		memcpy(p, src, chunk);
-		err = crypt(tfm, p, p, chunk, tiv, flags);
-		if (err)
-			goto out;
-
-		memcpy(dst, p, chunk);
-		flags |= CRYPTO_LSKCIPHER_FLAG_CONT;
-		src += chunk;
-		dst += chunk;
-		len -= chunk;
-	}
-
-	err = len ? -EINVAL : 0;
-
-out:
-	memcpy(iv, tiv, ivsize + statesize);
-	kfree_sensitive(p);
-	kfree_sensitive(tiv);
-	return err;
-}
-
-static int crypto_lskcipher_crypt(struct crypto_lskcipher *tfm, const u8 *src,
-				  u8 *dst, unsigned len, u8 *iv,
-				  int (*crypt)(struct crypto_lskcipher *tfm,
-					       const u8 *src, u8 *dst,
-					       unsigned len, u8 *iv,
-					       u32 flags))
-{
-	unsigned long alignmask = crypto_lskcipher_alignmask(tfm);
-
-	if (((unsigned long)src | (unsigned long)dst | (unsigned long)iv) &
-	    alignmask)
-		return crypto_lskcipher_crypt_unaligned(tfm, src, dst, len, iv,
-							crypt);
-
-	return crypt(tfm, src, dst, len, iv, CRYPTO_LSKCIPHER_FLAG_FINAL);
-}
-
-int crypto_lskcipher_encrypt(struct crypto_lskcipher *tfm, const u8 *src,
-			     u8 *dst, unsigned len, u8 *iv)
-{
-	struct lskcipher_alg *alg = crypto_lskcipher_alg(tfm);
-
-	return crypto_lskcipher_crypt(tfm, src, dst, len, iv, alg->encrypt);
-}
-EXPORT_SYMBOL_GPL(crypto_lskcipher_encrypt);
-
-int crypto_lskcipher_decrypt(struct crypto_lskcipher *tfm, const u8 *src,
-			     u8 *dst, unsigned len, u8 *iv)
-{
-	struct lskcipher_alg *alg = crypto_lskcipher_alg(tfm);
-
-	return crypto_lskcipher_crypt(tfm, src, dst, len, iv, alg->decrypt);
-}
-EXPORT_SYMBOL_GPL(crypto_lskcipher_decrypt);
-
-static int crypto_lskcipher_crypt_sg(struct skcipher_request *req,
-				     int (*crypt)(struct crypto_lskcipher *tfm,
-						  const u8 *src, u8 *dst,
-						  unsigned len, u8 *ivs,
-						  u32 flags))
-{
-	struct crypto_skcipher *skcipher = crypto_skcipher_reqtfm(req);
-	struct crypto_lskcipher **ctx = crypto_skcipher_ctx(skcipher);
-	u8 *ivs = skcipher_request_ctx(req);
-	struct crypto_lskcipher *tfm = *ctx;
-	struct skcipher_walk walk;
-	unsigned ivsize;
-	u32 flags;
-	int err;
-
-	ivsize = crypto_lskcipher_ivsize(tfm);
-	ivs = PTR_ALIGN(ivs, crypto_skcipher_alignmask(skcipher) + 1);
-	memcpy(ivs, req->iv, ivsize);
-
-	flags = req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP;
-
-	if (req->base.flags & CRYPTO_SKCIPHER_REQ_CONT)
-		flags |= CRYPTO_LSKCIPHER_FLAG_CONT;
-
-	if (!(req->base.flags & CRYPTO_SKCIPHER_REQ_NOTFINAL))
-		flags |= CRYPTO_LSKCIPHER_FLAG_FINAL;
-
-	err = skcipher_walk_virt(&walk, req, false);
-
-	while (walk.nbytes) {
-		err = crypt(tfm, walk.src.virt.addr, walk.dst.virt.addr,
-			    walk.nbytes, ivs,
-			    flags & ~(walk.nbytes == walk.total ?
-			    0 : CRYPTO_LSKCIPHER_FLAG_FINAL));
-		err = skcipher_walk_done(&walk, err);
-		flags |= CRYPTO_LSKCIPHER_FLAG_CONT;
-	}
-
-	memcpy(req->iv, ivs, ivsize);
-
-	return err;
-}
-
-int crypto_lskcipher_encrypt_sg(struct skcipher_request *req)
-{
-	struct crypto_skcipher *skcipher = crypto_skcipher_reqtfm(req);
-	struct crypto_lskcipher **ctx = crypto_skcipher_ctx(skcipher);
-	struct lskcipher_alg *alg = crypto_lskcipher_alg(*ctx);
-
-	return crypto_lskcipher_crypt_sg(req, alg->encrypt);
-}
-
-int crypto_lskcipher_decrypt_sg(struct skcipher_request *req)
-{
-	struct crypto_skcipher *skcipher = crypto_skcipher_reqtfm(req);
-	struct crypto_lskcipher **ctx = crypto_skcipher_ctx(skcipher);
-	struct lskcipher_alg *alg = crypto_lskcipher_alg(*ctx);
-
-	return crypto_lskcipher_crypt_sg(req, alg->decrypt);
-}
-
-static void crypto_lskcipher_exit_tfm(struct crypto_tfm *tfm)
-{
-	struct crypto_lskcipher *skcipher = __crypto_lskcipher_cast(tfm);
-	struct lskcipher_alg *alg = crypto_lskcipher_alg(skcipher);
-
-	alg->exit(skcipher);
-}
-
-static int crypto_lskcipher_init_tfm(struct crypto_tfm *tfm)
-{
-	struct crypto_lskcipher *skcipher = __crypto_lskcipher_cast(tfm);
-	struct lskcipher_alg *alg = crypto_lskcipher_alg(skcipher);
-
-	if (alg->exit)
-		skcipher->base.exit = crypto_lskcipher_exit_tfm;
-
-	if (alg->init)
-		return alg->init(skcipher);
-
-	return 0;
-}
-
-static void crypto_lskcipher_free_instance(struct crypto_instance *inst)
-{
-	struct lskcipher_instance *skcipher =
-		container_of(inst, struct lskcipher_instance, s.base);
-
-	skcipher->free(skcipher);
-}
-
-static void __maybe_unused crypto_lskcipher_show(
-	struct seq_file *m, struct crypto_alg *alg)
-{
-	struct lskcipher_alg *skcipher = __crypto_lskcipher_alg(alg);
-
-	seq_printf(m, "type         : lskcipher\n");
-	seq_printf(m, "blocksize    : %u\n", alg->cra_blocksize);
-	seq_printf(m, "min keysize  : %u\n", skcipher->co.min_keysize);
-	seq_printf(m, "max keysize  : %u\n", skcipher->co.max_keysize);
-	seq_printf(m, "ivsize       : %u\n", skcipher->co.ivsize);
-	seq_printf(m, "chunksize    : %u\n", skcipher->co.chunksize);
-	seq_printf(m, "statesize    : %u\n", skcipher->co.statesize);
-}
-
-static int __maybe_unused crypto_lskcipher_report(
-	struct sk_buff *skb, struct crypto_alg *alg)
-{
-	struct lskcipher_alg *skcipher = __crypto_lskcipher_alg(alg);
-	struct crypto_report_blkcipher rblkcipher = {
-		.type = "lskcipher",
-		.geniv = "<none>",
-	};
-
-	rblkcipher.blocksize = alg->cra_blocksize;
-	rblkcipher.min_keysize = skcipher->co.min_keysize;
-	rblkcipher.max_keysize = skcipher->co.max_keysize;
-	rblkcipher.ivsize = skcipher->co.ivsize;
-
-	return nla_put(skb, CRYPTOCFGA_REPORT_BLKCIPHER,
-		       sizeof(rblkcipher), &rblkcipher);
-}
-
-static const struct crypto_type crypto_lskcipher_type = {
-	.extsize = crypto_alg_extsize,
-	.init_tfm = crypto_lskcipher_init_tfm,
-	.free = crypto_lskcipher_free_instance,
-#ifdef CONFIG_PROC_FS
-	.show = crypto_lskcipher_show,
-#endif
-#if IS_ENABLED(CONFIG_CRYPTO_USER)
-	.report = crypto_lskcipher_report,
-#endif
-	.maskclear = ~CRYPTO_ALG_TYPE_MASK,
-	.maskset = CRYPTO_ALG_TYPE_MASK,
-	.type = CRYPTO_ALG_TYPE_LSKCIPHER,
-	.tfmsize = offsetof(struct crypto_lskcipher, base),
-	.algsize = offsetof(struct lskcipher_alg, co.base),
-};
-
-static void crypto_lskcipher_exit_tfm_sg(struct crypto_tfm *tfm)
-{
-	struct crypto_lskcipher **ctx = crypto_tfm_ctx(tfm);
-
-	crypto_free_lskcipher(*ctx);
-}
-
-int crypto_init_lskcipher_ops_sg(struct crypto_tfm *tfm)
-{
-	struct crypto_lskcipher **ctx = crypto_tfm_ctx(tfm);
-	struct crypto_alg *calg = tfm->__crt_alg;
-	struct crypto_lskcipher *skcipher;
-
-	if (!crypto_mod_get(calg))
-		return -EAGAIN;
-
-	skcipher = crypto_create_tfm(calg, &crypto_lskcipher_type);
-	if (IS_ERR(skcipher)) {
-		crypto_mod_put(calg);
-		return PTR_ERR(skcipher);
-	}
-
-	*ctx = skcipher;
-	tfm->exit = crypto_lskcipher_exit_tfm_sg;
-
-	return 0;
-}
-
-int crypto_grab_lskcipher(struct crypto_lskcipher_spawn *spawn,
-			  struct crypto_instance *inst,
-			  const char *name, u32 type, u32 mask)
-{
-	spawn->base.frontend = &crypto_lskcipher_type;
-	return crypto_grab_spawn(&spawn->base, inst, name, type, mask);
-}
-EXPORT_SYMBOL_GPL(crypto_grab_lskcipher);
-
-struct crypto_lskcipher *crypto_alloc_lskcipher(const char *alg_name,
-						u32 type, u32 mask)
-{
-	return crypto_alloc_tfm(alg_name, &crypto_lskcipher_type, type, mask);
-}
-EXPORT_SYMBOL_GPL(crypto_alloc_lskcipher);
-
-static int lskcipher_prepare_alg(struct lskcipher_alg *alg)
-{
-	struct crypto_alg *base = &alg->co.base;
-	int err;
-
-	err = skcipher_prepare_alg_common(&alg->co);
-	if (err)
-		return err;
-
-	if (alg->co.chunksize & (alg->co.chunksize - 1))
-		return -EINVAL;
-
-	base->cra_type = &crypto_lskcipher_type;
-	base->cra_flags |= CRYPTO_ALG_TYPE_LSKCIPHER;
-
-	return 0;
-}
-
-int crypto_register_lskcipher(struct lskcipher_alg *alg)
-{
-	struct crypto_alg *base = &alg->co.base;
-	int err;
-
-	err = lskcipher_prepare_alg(alg);
-	if (err)
-		return err;
-
-	return crypto_register_alg(base);
-}
-EXPORT_SYMBOL_GPL(crypto_register_lskcipher);
-
-void crypto_unregister_lskcipher(struct lskcipher_alg *alg)
-{
-	crypto_unregister_alg(&alg->co.base);
-}
-EXPORT_SYMBOL_GPL(crypto_unregister_lskcipher);
-
-int crypto_register_lskciphers(struct lskcipher_alg *algs, int count)
-{
-	int i, ret;
-
-	for (i = 0; i < count; i++) {
-		ret = crypto_register_lskcipher(&algs[i]);
-		if (ret) {
-			crypto_unregister_lskciphers(algs, i);
-			return ret;
-		}
-	}
-
-	return 0;
-}
-EXPORT_SYMBOL_GPL(crypto_register_lskciphers);
-
-void crypto_unregister_lskciphers(struct lskcipher_alg *algs, int count)
-{
-	int i;
-
-	for (i = count - 1; i >= 0; --i)
-		crypto_unregister_lskcipher(&algs[i]);
-}
-EXPORT_SYMBOL_GPL(crypto_unregister_lskciphers);
-
-int lskcipher_register_instance(struct crypto_template *tmpl,
-				struct lskcipher_instance *inst)
-{
-	int err;
-
-	if (WARN_ON(!inst->free))
-		return -EINVAL;
-
-	err = lskcipher_prepare_alg(&inst->alg);
-	if (err)
-		return err;
-
-	return crypto_register_instance(tmpl, lskcipher_crypto_instance(inst));
-}
-EXPORT_SYMBOL_GPL(lskcipher_register_instance);
-
-static int lskcipher_setkey_simple(struct crypto_lskcipher *tfm, const u8 *key,
-				   unsigned int keylen)
-{
-	struct crypto_lskcipher *cipher = lskcipher_cipher_simple(tfm);
-
-	crypto_lskcipher_clear_flags(cipher, CRYPTO_TFM_REQ_MASK);
-	crypto_lskcipher_set_flags(cipher, crypto_lskcipher_get_flags(tfm) &
-				   CRYPTO_TFM_REQ_MASK);
-	return crypto_lskcipher_setkey(cipher, key, keylen);
-}
-
-static int lskcipher_init_tfm_simple(struct crypto_lskcipher *tfm)
-{
-	struct lskcipher_instance *inst = lskcipher_alg_instance(tfm);
-	struct crypto_lskcipher **ctx = crypto_lskcipher_ctx(tfm);
-	struct crypto_lskcipher_spawn *spawn;
-	struct crypto_lskcipher *cipher;
-
-	spawn = lskcipher_instance_ctx(inst);
-	cipher = crypto_spawn_lskcipher(spawn);
-	if (IS_ERR(cipher))
-		return PTR_ERR(cipher);
-
-	*ctx = cipher;
-	return 0;
-}
-
-static void lskcipher_exit_tfm_simple(struct crypto_lskcipher *tfm)
-{
-	struct crypto_lskcipher **ctx = crypto_lskcipher_ctx(tfm);
-
-	crypto_free_lskcipher(*ctx);
-}
-
-static void lskcipher_free_instance_simple(struct lskcipher_instance *inst)
-{
-	crypto_drop_lskcipher(lskcipher_instance_ctx(inst));
-	kfree(inst);
-}
-
-/**
- * lskcipher_alloc_instance_simple - allocate instance of simple block cipher
- *
- * Allocate an lskcipher_instance for a simple block cipher mode of operation,
- * e.g. cbc or ecb.  The instance context will have just a single crypto_spawn,
- * that for the underlying cipher.  The {min,max}_keysize, ivsize, blocksize,
- * alignmask, and priority are set from the underlying cipher but can be
- * overridden if needed.  The tfm context defaults to
- * struct crypto_lskcipher *, and default ->setkey(), ->init(), and
- * ->exit() methods are installed.
- *
- * @tmpl: the template being instantiated
- * @tb: the template parameters
- *
- * Return: a pointer to the new instance, or an ERR_PTR().  The caller still
- *	   needs to register the instance.
- */
-struct lskcipher_instance *lskcipher_alloc_instance_simple(
-	struct crypto_template *tmpl, struct rtattr **tb)
-{
-	u32 mask;
-	struct lskcipher_instance *inst;
-	struct crypto_lskcipher_spawn *spawn;
-	char ecb_name[CRYPTO_MAX_ALG_NAME];
-	struct lskcipher_alg *cipher_alg;
-	const char *cipher_name;
-	int err;
-
-	err = crypto_check_attr_type(tb, CRYPTO_ALG_TYPE_LSKCIPHER, &mask);
-	if (err)
-		return ERR_PTR(err);
-
-	cipher_name = crypto_attr_alg_name(tb[1]);
-	if (IS_ERR(cipher_name))
-		return ERR_CAST(cipher_name);
-
-	inst = kzalloc(sizeof(*inst) + sizeof(*spawn), GFP_KERNEL);
-	if (!inst)
-		return ERR_PTR(-ENOMEM);
-
-	spawn = lskcipher_instance_ctx(inst);
-	err = crypto_grab_lskcipher(spawn,
-				    lskcipher_crypto_instance(inst),
-				    cipher_name, 0, mask);
-
-	ecb_name[0] = 0;
-	if (err == -ENOENT && !!memcmp(tmpl->name, "ecb", 4)) {
-		err = -ENAMETOOLONG;
-		if (snprintf(ecb_name, CRYPTO_MAX_ALG_NAME, "ecb(%s)",
-			     cipher_name) >= CRYPTO_MAX_ALG_NAME)
-			goto err_free_inst;
-
-		err = crypto_grab_lskcipher(spawn,
-					    lskcipher_crypto_instance(inst),
-					    ecb_name, 0, mask);
-	}
-
-	if (err)
-		goto err_free_inst;
-
-	cipher_alg = crypto_lskcipher_spawn_alg(spawn);
-
-	err = crypto_inst_setname(lskcipher_crypto_instance(inst), tmpl->name,
-				  &cipher_alg->co.base);
-	if (err)
-		goto err_free_inst;
-
-	if (ecb_name[0]) {
-		int len;
-
-		err = -EINVAL;
-		len = strscpy(ecb_name, &cipher_alg->co.base.cra_name[4]);
-		if (len < 2)
-			goto err_free_inst;
-
-		if (ecb_name[len - 1] != ')')
-			goto err_free_inst;
-
-		ecb_name[len - 1] = 0;
-
-		err = -ENAMETOOLONG;
-		if (snprintf(inst->alg.co.base.cra_name, CRYPTO_MAX_ALG_NAME,
-			     "%s(%s)", tmpl->name, ecb_name) >=
-		    CRYPTO_MAX_ALG_NAME)
-			goto err_free_inst;
-
-		if (strcmp(ecb_name, cipher_name) &&
-		    snprintf(inst->alg.co.base.cra_driver_name,
-			     CRYPTO_MAX_ALG_NAME,
-			     "%s(%s)", tmpl->name, cipher_name) >=
-		    CRYPTO_MAX_ALG_NAME)
-			goto err_free_inst;
-	} else {
-		/* Don't allow nesting. */
-		err = -ELOOP;
-		if ((cipher_alg->co.base.cra_flags & CRYPTO_ALG_INSTANCE))
-			goto err_free_inst;
-	}
-
-	err = -EINVAL;
-	if (cipher_alg->co.ivsize)
-		goto err_free_inst;
-
-	inst->free = lskcipher_free_instance_simple;
-
-	/* Default algorithm properties, can be overridden */
-	inst->alg.co.base.cra_blocksize = cipher_alg->co.base.cra_blocksize;
-	inst->alg.co.base.cra_alignmask = cipher_alg->co.base.cra_alignmask;
-	inst->alg.co.base.cra_priority = cipher_alg->co.base.cra_priority;
-	inst->alg.co.min_keysize = cipher_alg->co.min_keysize;
-	inst->alg.co.max_keysize = cipher_alg->co.max_keysize;
-	inst->alg.co.ivsize = cipher_alg->co.base.cra_blocksize;
-	inst->alg.co.statesize = cipher_alg->co.statesize;
-
-	/* Use struct crypto_lskcipher * by default, can be overridden */
-	inst->alg.co.base.cra_ctxsize = sizeof(struct crypto_lskcipher *);
-	inst->alg.setkey = lskcipher_setkey_simple;
-	inst->alg.init = lskcipher_init_tfm_simple;
-	inst->alg.exit = lskcipher_exit_tfm_simple;
-
-	return inst;
-
-err_free_inst:
-	lskcipher_free_instance_simple(inst);
-	return ERR_PTR(err);
-}
-EXPORT_SYMBOL_GPL(lskcipher_alloc_instance_simple);
diff --git a/crypto/skcipher.c b/crypto/skcipher.c
index 617e840432b17..21db13c23d9dd 100644
--- a/crypto/skcipher.c
+++ b/crypto/skcipher.c
@@ -24,9 +24,7 @@
 #include <linux/string.h>
 #include <linux/string_choices.h>
 #include <net/netlink.h>
-#include "skcipher.h"
-
-#define CRYPTO_ALG_TYPE_SKCIPHER_MASK	0x0000000e
+#include "internal.h"
 
 enum {
 	SKCIPHER_WALK_SLOW = 1 << 0,
@@ -35,8 +33,6 @@ enum {
 	SKCIPHER_WALK_SLEEP = 1 << 3,
 };
 
-static const struct crypto_type crypto_skcipher_type;
-
 static int skcipher_walk_next(struct skcipher_walk *walk);
 
 static inline gfp_t skcipher_walk_gfp(struct skcipher_walk *walk)
@@ -284,12 +280,9 @@ int skcipher_walk_virt(struct skcipher_walk *__restrict walk,
 		       struct skcipher_request *__restrict req, bool atomic)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct skcipher_alg *alg;
 
 	might_sleep_if(req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP);
 
-	alg = crypto_skcipher_alg(tfm);
-
 	walk->total = req->cryptlen;
 	walk->nbytes = 0;
 	walk->iv = req->iv;
@@ -308,11 +301,7 @@ int skcipher_walk_virt(struct skcipher_walk *__restrict walk,
 	walk->blocksize = crypto_skcipher_blocksize(tfm);
 	walk->ivsize = crypto_skcipher_ivsize(tfm);
 	walk->alignmask = crypto_skcipher_alignmask(tfm);
-
-	if (alg->co.base.cra_type != &crypto_skcipher_type)
-		walk->stride = alg->co.chunksize;
-	else
-		walk->stride = alg->walksize;
+	walk->stride = crypto_skcipher_alg(tfm)->walksize;
 
 	return skcipher_walk_first(walk);
 }
@@ -402,17 +391,6 @@ int crypto_skcipher_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	unsigned long alignmask = crypto_skcipher_alignmask(tfm);
 	int err;
 
-	if (cipher->co.base.cra_type != &crypto_skcipher_type) {
-		struct crypto_lskcipher **ctx = crypto_skcipher_ctx(tfm);
-
-		crypto_lskcipher_clear_flags(*ctx, CRYPTO_TFM_REQ_MASK);
-		crypto_lskcipher_set_flags(*ctx,
-					   crypto_skcipher_get_flags(tfm) &
-					   CRYPTO_TFM_REQ_MASK);
-		err = crypto_lskcipher_setkey(*ctx, key, keylen);
-		goto out;
-	}
-
 	if (keylen < cipher->min_keysize || keylen > cipher->max_keysize)
 		return -EINVAL;
 
@@ -421,7 +399,6 @@ int crypto_skcipher_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	else
 		err = cipher->setkey(tfm, key, keylen);
 
-out:
 	if (unlikely(err)) {
 		skcipher_set_needkey(tfm);
 		return err;
@@ -439,8 +416,6 @@ int crypto_skcipher_encrypt(struct skcipher_request *req)
 
 	if (crypto_skcipher_get_flags(tfm) & CRYPTO_TFM_NEED_KEY)
 		return -ENOKEY;
-	if (alg->co.base.cra_type != &crypto_skcipher_type)
-		return crypto_lskcipher_encrypt_sg(req);
 	return alg->encrypt(req);
 }
 EXPORT_SYMBOL_GPL(crypto_skcipher_encrypt);
@@ -452,38 +427,10 @@ int crypto_skcipher_decrypt(struct skcipher_request *req)
 
 	if (crypto_skcipher_get_flags(tfm) & CRYPTO_TFM_NEED_KEY)
 		return -ENOKEY;
-	if (alg->co.base.cra_type != &crypto_skcipher_type)
-		return crypto_lskcipher_decrypt_sg(req);
 	return alg->decrypt(req);
 }
 EXPORT_SYMBOL_GPL(crypto_skcipher_decrypt);
 
-static int crypto_lskcipher_export(struct skcipher_request *req, void *out)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	u8 *ivs = skcipher_request_ctx(req);
-
-	ivs = PTR_ALIGN(ivs, crypto_skcipher_alignmask(tfm) + 1);
-
-	memcpy(out, ivs + crypto_skcipher_ivsize(tfm),
-	       crypto_skcipher_statesize(tfm));
-
-	return 0;
-}
-
-static int crypto_lskcipher_import(struct skcipher_request *req, const void *in)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	u8 *ivs = skcipher_request_ctx(req);
-
-	ivs = PTR_ALIGN(ivs, crypto_skcipher_alignmask(tfm) + 1);
-
-	memcpy(ivs + crypto_skcipher_ivsize(tfm), in,
-	       crypto_skcipher_statesize(tfm));
-
-	return 0;
-}
-
 static int skcipher_noexport(struct skcipher_request *req, void *out)
 {
 	return 0;
@@ -499,8 +446,6 @@ int crypto_skcipher_export(struct skcipher_request *req, void *out)
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
 
-	if (alg->co.base.cra_type != &crypto_skcipher_type)
-		return crypto_lskcipher_export(req, out);
 	return alg->export(req, out);
 }
 EXPORT_SYMBOL_GPL(crypto_skcipher_export);
@@ -510,8 +455,6 @@ int crypto_skcipher_import(struct skcipher_request *req, const void *in)
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
 
-	if (alg->co.base.cra_type != &crypto_skcipher_type)
-		return crypto_lskcipher_import(req, in);
 	return alg->import(req, in);
 }
 EXPORT_SYMBOL_GPL(crypto_skcipher_import);
@@ -531,18 +474,6 @@ static int crypto_skcipher_init_tfm(struct crypto_tfm *tfm)
 
 	skcipher_set_needkey(skcipher);
 
-	if (tfm->__crt_alg->cra_type != &crypto_skcipher_type) {
-		unsigned am = crypto_skcipher_alignmask(skcipher);
-		unsigned reqsize;
-
-		reqsize = am & ~(crypto_tfm_ctx_alignment() - 1);
-		reqsize += crypto_skcipher_ivsize(skcipher);
-		reqsize += crypto_skcipher_statesize(skcipher);
-		crypto_skcipher_set_reqsize(skcipher, reqsize);
-
-		return crypto_init_lskcipher_ops_sg(tfm);
-	}
-
 	crypto_skcipher_set_reqsize(skcipher, crypto_tfm_alg_reqsize(tfm));
 
 	if (alg->exit)
@@ -554,14 +485,6 @@ static int crypto_skcipher_init_tfm(struct crypto_tfm *tfm)
 	return 0;
 }
 
-static unsigned int crypto_skcipher_extsize(struct crypto_alg *alg)
-{
-	if (alg->cra_type != &crypto_skcipher_type)
-		return sizeof(struct crypto_lskcipher *);
-
-	return crypto_alg_extsize(alg);
-}
-
 static void crypto_skcipher_free_instance(struct crypto_instance *inst)
 {
 	struct skcipher_instance *skcipher =
@@ -606,7 +529,7 @@ static int __maybe_unused crypto_skcipher_report(
 }
 
 static const struct crypto_type crypto_skcipher_type = {
-	.extsize = crypto_skcipher_extsize,
+	.extsize = crypto_alg_extsize,
 	.init_tfm = crypto_skcipher_init_tfm,
 	.free = crypto_skcipher_free_instance,
 #ifdef CONFIG_PROC_FS
@@ -616,7 +539,7 @@ static const struct crypto_type crypto_skcipher_type = {
 	.report = crypto_skcipher_report,
 #endif
 	.maskclear = ~CRYPTO_ALG_TYPE_MASK,
-	.maskset = CRYPTO_ALG_TYPE_SKCIPHER_MASK,
+	.maskset = CRYPTO_ALG_TYPE_MASK,
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
 	.tfmsize = offsetof(struct crypto_skcipher, base),
 	.algsize = offsetof(struct skcipher_alg, base),
@@ -669,35 +592,17 @@ int crypto_has_skcipher(const char *alg_name, u32 type, u32 mask)
 }
 EXPORT_SYMBOL_GPL(crypto_has_skcipher);
 
-int skcipher_prepare_alg_common(struct skcipher_alg_common *alg)
+static int skcipher_prepare_alg(struct skcipher_alg *alg)
 {
 	struct crypto_alg *base = &alg->base;
 
 	if (alg->ivsize > PAGE_SIZE / 8 || alg->chunksize > PAGE_SIZE / 8 ||
-	    alg->statesize > PAGE_SIZE / 2 ||
+	    alg->walksize > PAGE_SIZE / 8 || alg->statesize > PAGE_SIZE / 2 ||
 	    (alg->ivsize + alg->statesize) > PAGE_SIZE / 2)
 		return -EINVAL;
 
 	if (!alg->chunksize)
 		alg->chunksize = base->cra_blocksize;
-
-	base->cra_flags &= ~CRYPTO_ALG_TYPE_MASK;
-
-	return 0;
-}
-
-static int skcipher_prepare_alg(struct skcipher_alg *alg)
-{
-	struct crypto_alg *base = &alg->base;
-	int err;
-
-	err = skcipher_prepare_alg_common(&alg->co);
-	if (err)
-		return err;
-
-	if (alg->walksize > PAGE_SIZE / 8)
-		return -EINVAL;
-
 	if (!alg->walksize)
 		alg->walksize = alg->chunksize;
 
@@ -708,6 +613,7 @@ static int skcipher_prepare_alg(struct skcipher_alg *alg)
 		return -EINVAL;
 
 	base->cra_type = &crypto_skcipher_type;
+	base->cra_flags &= ~CRYPTO_ALG_TYPE_MASK;
 	base->cra_flags |= CRYPTO_ALG_TYPE_SKCIPHER;
 
 	return 0;
diff --git a/crypto/skcipher.h b/crypto/skcipher.h
deleted file mode 100644
index 703651367dd87..0000000000000
--- a/crypto/skcipher.h
+++ /dev/null
@@ -1,18 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-or-later */
-/*
- * Cryptographic API.
- *
- * Copyright (c) 2023 Herbert Xu <herbert@gondor.apana.org.au>
- */
-#ifndef _LOCAL_CRYPTO_SKCIPHER_H
-#define _LOCAL_CRYPTO_SKCIPHER_H
-
-#include <crypto/internal/skcipher.h>
-#include "internal.h"
-
-int crypto_lskcipher_encrypt_sg(struct skcipher_request *req);
-int crypto_lskcipher_decrypt_sg(struct skcipher_request *req);
-int crypto_init_lskcipher_ops_sg(struct crypto_tfm *tfm);
-int skcipher_prepare_alg_common(struct skcipher_alg_common *alg);
-
-#endif	/* _LOCAL_CRYPTO_SKCIPHER_H */
diff --git a/crypto/testmgr.c b/crypto/testmgr.c
index 417977f127354..3a46ed2d5fd03 100644
--- a/crypto/testmgr.c
+++ b/crypto/testmgr.c
@@ -5580,25 +5580,6 @@ int alg_test(const char *driver, const char *alg, u32 type, u32 mask)
 	return rc;
 
 notest:
-	if ((type & CRYPTO_ALG_TYPE_MASK) == CRYPTO_ALG_TYPE_LSKCIPHER) {
-		char nalg[CRYPTO_MAX_ALG_NAME];
-
-		if (snprintf(nalg, sizeof(nalg), "ecb(%s)", alg) >=
-		    sizeof(nalg))
-			goto notest2;
-
-		i = alg_find_test(nalg);
-		if (i < 0)
-			goto notest2;
-
-		if (fips_enabled && !alg_test_descs[i].fips_allowed)
-			goto non_fips_alg;
-
-		rc = alg_test_skcipher(alg_test_descs + i, driver, type, mask);
-		goto test_done;
-	}
-
-notest2:
 	printk(KERN_INFO "alg: No test for %s (%s)\n", alg, driver);
 
 	if (type & CRYPTO_ALG_FIPS_INTERNAL)
diff --git a/include/crypto/internal/skcipher.h b/include/crypto/internal/skcipher.h
index a965b6aabf616..07c5ff1feff1d 100644
--- a/include/crypto/internal/skcipher.h
+++ b/include/crypto/internal/skcipher.h
@@ -35,25 +35,10 @@ struct skcipher_instance {
 	};
 };
 
-struct lskcipher_instance {
-	void (*free)(struct lskcipher_instance *inst);
-	union {
-		struct {
-			char head[offsetof(struct lskcipher_alg, co.base)];
-			struct crypto_instance base;
-		} s;
-		struct lskcipher_alg alg;
-	};
-};
-
 struct crypto_skcipher_spawn {
 	struct crypto_spawn base;
 };
 
-struct crypto_lskcipher_spawn {
-	struct crypto_spawn base;
-};
-
 struct skcipher_walk {
 	union {
 		/* Virtual address of the source. */
@@ -101,12 +86,6 @@ static inline struct crypto_instance *skcipher_crypto_instance(
 	return &inst->s.base;
 }
 
-static inline struct crypto_instance *lskcipher_crypto_instance(
-	struct lskcipher_instance *inst)
-{
-	return &inst->s.base;
-}
-
 static inline struct skcipher_instance *skcipher_alg_instance(
 	struct crypto_skcipher *skcipher)
 {
@@ -114,23 +93,11 @@ static inline struct skcipher_instance *skcipher_alg_instance(
 			    struct skcipher_instance, alg);
 }
 
-static inline struct lskcipher_instance *lskcipher_alg_instance(
-	struct crypto_lskcipher *lskcipher)
-{
-	return container_of(crypto_lskcipher_alg(lskcipher),
-			    struct lskcipher_instance, alg);
-}
-
 static inline void *skcipher_instance_ctx(struct skcipher_instance *inst)
 {
 	return crypto_instance_ctx(skcipher_crypto_instance(inst));
 }
 
-static inline void *lskcipher_instance_ctx(struct lskcipher_instance *inst)
-{
-	return crypto_instance_ctx(lskcipher_crypto_instance(inst));
-}
-
 static inline void skcipher_request_complete(struct skcipher_request *req, int err)
 {
 	crypto_request_complete(&req->base, err);
@@ -140,50 +107,23 @@ int crypto_grab_skcipher(struct crypto_skcipher_spawn *spawn,
 			 struct crypto_instance *inst,
 			 const char *name, u32 type, u32 mask);
 
-int crypto_grab_lskcipher(struct crypto_lskcipher_spawn *spawn,
-			  struct crypto_instance *inst,
-			  const char *name, u32 type, u32 mask);
-
 static inline void crypto_drop_skcipher(struct crypto_skcipher_spawn *spawn)
 {
 	crypto_drop_spawn(&spawn->base);
 }
 
-static inline void crypto_drop_lskcipher(struct crypto_lskcipher_spawn *spawn)
-{
-	crypto_drop_spawn(&spawn->base);
-}
-
-static inline struct lskcipher_alg *crypto_lskcipher_spawn_alg(
-	struct crypto_lskcipher_spawn *spawn)
-{
-	return container_of(spawn->base.alg, struct lskcipher_alg, co.base);
-}
-
 static inline struct skcipher_alg_common *crypto_spawn_skcipher_alg_common(
 	struct crypto_skcipher_spawn *spawn)
 {
 	return container_of(spawn->base.alg, struct skcipher_alg_common, base);
 }
 
-static inline struct lskcipher_alg *crypto_spawn_lskcipher_alg(
-	struct crypto_lskcipher_spawn *spawn)
-{
-	return crypto_lskcipher_spawn_alg(spawn);
-}
-
 static inline struct crypto_skcipher *crypto_spawn_skcipher(
 	struct crypto_skcipher_spawn *spawn)
 {
 	return crypto_spawn_tfm2(&spawn->base);
 }
 
-static inline struct crypto_lskcipher *crypto_spawn_lskcipher(
-	struct crypto_lskcipher_spawn *spawn)
-{
-	return crypto_spawn_tfm2(&spawn->base);
-}
-
 static inline void crypto_skcipher_set_reqsize(
 	struct crypto_skcipher *skcipher, unsigned int reqsize)
 {
@@ -204,13 +144,6 @@ void crypto_unregister_skciphers(struct skcipher_alg *algs, int count);
 int skcipher_register_instance(struct crypto_template *tmpl,
 			       struct skcipher_instance *inst);
 
-int crypto_register_lskcipher(struct lskcipher_alg *alg);
-void crypto_unregister_lskcipher(struct lskcipher_alg *alg);
-int crypto_register_lskciphers(struct lskcipher_alg *algs, int count);
-void crypto_unregister_lskciphers(struct lskcipher_alg *algs, int count);
-int lskcipher_register_instance(struct crypto_template *tmpl,
-				struct lskcipher_instance *inst);
-
 int skcipher_walk_done(struct skcipher_walk *walk, int res);
 int skcipher_walk_virt(struct skcipher_walk *__restrict walk,
 		       struct skcipher_request *__restrict req,
@@ -232,11 +165,6 @@ static inline void *crypto_skcipher_ctx(struct crypto_skcipher *tfm)
 	return crypto_tfm_ctx(&tfm->base);
 }
 
-static inline void *crypto_lskcipher_ctx(struct crypto_lskcipher *tfm)
-{
-	return crypto_tfm_ctx(&tfm->base);
-}
-
 static inline void *crypto_skcipher_ctx_dma(struct crypto_skcipher *tfm)
 {
 	return crypto_tfm_ctx_dma(&tfm->base);
@@ -292,24 +220,5 @@ static inline struct crypto_alg *skcipher_ialg_simple(
 	return crypto_spawn_cipher_alg(spawn);
 }
 
-static inline struct crypto_lskcipher *lskcipher_cipher_simple(
-	struct crypto_lskcipher *tfm)
-{
-	struct crypto_lskcipher **ctx = crypto_lskcipher_ctx(tfm);
-
-	return *ctx;
-}
-
-struct lskcipher_instance *lskcipher_alloc_instance_simple(
-	struct crypto_template *tmpl, struct rtattr **tb);
-
-static inline struct lskcipher_alg *lskcipher_ialg_simple(
-	struct lskcipher_instance *inst)
-{
-	struct crypto_lskcipher_spawn *spawn = lskcipher_instance_ctx(inst);
-
-	return crypto_lskcipher_spawn_alg(spawn);
-}
-
 #endif	/* _CRYPTO_INTERNAL_SKCIPHER_H */
 
diff --git a/include/crypto/skcipher.h b/include/crypto/skcipher.h
index 4efe2ca8c4d10..2c74e643312f3 100644
--- a/include/crypto/skcipher.h
+++ b/include/crypto/skcipher.h
@@ -15,12 +15,6 @@
 #include <linux/string.h>
 #include <linux/types.h>
 
-/* Set this bit if the lskcipher operation is a continuation. */
-#define CRYPTO_LSKCIPHER_FLAG_CONT	0x00000001
-/* Set this bit if the lskcipher operation is final. */
-#define CRYPTO_LSKCIPHER_FLAG_FINAL	0x00000002
-/* The bit CRYPTO_TFM_REQ_MAY_SLEEP can also be set if needed. */
-
 /* Set this bit if the skcipher operation is a continuation. */
 #define CRYPTO_SKCIPHER_REQ_CONT	0x00000001
 /* Set this bit if the skcipher operation is not final. */
@@ -60,10 +54,6 @@ struct crypto_sync_skcipher {
 	struct crypto_skcipher base;
 };
 
-struct crypto_lskcipher {
-	struct crypto_tfm base;
-};
-
 /*
  * struct skcipher_alg_common - common properties of skcipher_alg
  * @min_keysize: Minimum key size supported by the transformation. This is the
@@ -167,52 +157,6 @@ struct skcipher_alg {
 	};
 };
 
-/**
- * struct lskcipher_alg - linear symmetric key cipher definition
- * @setkey: Set key for the transformation. This function is used to either
- *	    program a supplied key into the hardware or store the key in the
- *	    transformation context for programming it later. Note that this
- *	    function does modify the transformation context. This function can
- *	    be called multiple times during the existence of the transformation
- *	    object, so one must make sure the key is properly reprogrammed into
- *	    the hardware. This function is also responsible for checking the key
- *	    length for validity. In case a software fallback was put in place in
- *	    the @cra_init call, this function might need to use the fallback if
- *	    the algorithm doesn't support all of the key sizes.
- * @encrypt: Encrypt a number of bytes. This function is used to encrypt
- *	     the supplied data.  This function shall not modify
- *	     the transformation context, as this function may be called
- *	     in parallel with the same transformation object.  Data
- *	     may be left over if length is not a multiple of blocks
- *	     and there is more to come (final == false).  The number of
- *	     left-over bytes should be returned in case of success.
- *	     The siv field shall be as long as ivsize + statesize with
- *	     the IV placed at the front.  The state will be used by the
- *	     algorithm internally.
- * @decrypt: Decrypt a number of bytes. This is a reverse counterpart to
- *	     @encrypt and the conditions are exactly the same.
- * @init: Initialize the cryptographic transformation object. This function
- *	  is used to initialize the cryptographic transformation object.
- *	  This function is called only once at the instantiation time, right
- *	  after the transformation context was allocated.
- * @exit: Deinitialize the cryptographic transformation object. This is a
- *	  counterpart to @init, used to remove various changes set in
- *	  @init.
- * @co: see struct skcipher_alg_common
- */
-struct lskcipher_alg {
-	int (*setkey)(struct crypto_lskcipher *tfm, const u8 *key,
-	              unsigned int keylen);
-	int (*encrypt)(struct crypto_lskcipher *tfm, const u8 *src,
-		       u8 *dst, unsigned len, u8 *siv, u32 flags);
-	int (*decrypt)(struct crypto_lskcipher *tfm, const u8 *src,
-		       u8 *dst, unsigned len, u8 *siv, u32 flags);
-	int (*init)(struct crypto_lskcipher *tfm);
-	void (*exit)(struct crypto_lskcipher *tfm);
-
-	struct skcipher_alg_common co;
-};
-
 #define MAX_SYNC_SKCIPHER_REQSIZE      384
 /*
  * This performs a type-check against the "_tfm" argument to make sure
@@ -283,36 +227,12 @@ struct crypto_skcipher *crypto_alloc_skcipher(const char *alg_name,
 struct crypto_sync_skcipher *crypto_alloc_sync_skcipher(const char *alg_name,
 					      u32 type, u32 mask);
 
-
-/**
- * crypto_alloc_lskcipher() - allocate linear symmetric key cipher handle
- * @alg_name: is the cra_name / name or cra_driver_name / driver name of the
- *	      lskcipher
- * @type: specifies the type of the cipher
- * @mask: specifies the mask for the cipher
- *
- * Allocate a cipher handle for an lskcipher. The returned struct
- * crypto_lskcipher is the cipher handle that is required for any subsequent
- * API invocation for that lskcipher.
- *
- * Return: allocated cipher handle in case of success; IS_ERR() is true in case
- *	   of an error, PTR_ERR() returns the error code.
- */
-struct crypto_lskcipher *crypto_alloc_lskcipher(const char *alg_name,
-						u32 type, u32 mask);
-
 static inline struct crypto_tfm *crypto_skcipher_tfm(
 	struct crypto_skcipher *tfm)
 {
 	return &tfm->base;
 }
 
-static inline struct crypto_tfm *crypto_lskcipher_tfm(
-	struct crypto_lskcipher *tfm)
-{
-	return &tfm->base;
-}
-
 static inline struct crypto_tfm *crypto_sync_skcipher_tfm(
 	struct crypto_sync_skcipher *tfm)
 {
@@ -335,17 +255,6 @@ static inline void crypto_free_sync_skcipher(struct crypto_sync_skcipher *tfm)
 	crypto_free_skcipher(&tfm->base);
 }
 
-/**
- * crypto_free_lskcipher() - zeroize and free cipher handle
- * @tfm: cipher handle to be freed
- *
- * If @tfm is a NULL or error pointer, this function does nothing.
- */
-static inline void crypto_free_lskcipher(struct crypto_lskcipher *tfm)
-{
-	crypto_destroy_tfm(tfm, crypto_lskcipher_tfm(tfm));
-}
-
 /**
  * crypto_has_skcipher() - Search for the availability of an skcipher.
  * @alg_name: is the cra_name / name or cra_driver_name / driver name of the
@@ -364,12 +273,6 @@ static inline const char *crypto_skcipher_driver_name(
 	return crypto_tfm_alg_driver_name(crypto_skcipher_tfm(tfm));
 }
 
-static inline const char *crypto_lskcipher_driver_name(
-	struct crypto_lskcipher *tfm)
-{
-	return crypto_tfm_alg_driver_name(crypto_lskcipher_tfm(tfm));
-}
-
 static inline struct skcipher_alg_common *crypto_skcipher_alg_common(
 	struct crypto_skcipher *tfm)
 {
@@ -384,13 +287,6 @@ static inline struct skcipher_alg *crypto_skcipher_alg(
 			    struct skcipher_alg, base);
 }
 
-static inline struct lskcipher_alg *crypto_lskcipher_alg(
-	struct crypto_lskcipher *tfm)
-{
-	return container_of(crypto_lskcipher_tfm(tfm)->__crt_alg,
-			    struct lskcipher_alg, co.base);
-}
-
 /**
  * crypto_skcipher_ivsize() - obtain IV size
  * @tfm: cipher handle
@@ -411,21 +307,6 @@ static inline unsigned int crypto_sync_skcipher_ivsize(
 	return crypto_skcipher_ivsize(&tfm->base);
 }
 
-/**
- * crypto_lskcipher_ivsize() - obtain IV size
- * @tfm: cipher handle
- *
- * The size of the IV for the lskcipher referenced by the cipher handle is
- * returned. This IV size may be zero if the cipher does not need an IV.
- *
- * Return: IV size in bytes
- */
-static inline unsigned int crypto_lskcipher_ivsize(
-	struct crypto_lskcipher *tfm)
-{
-	return crypto_lskcipher_alg(tfm)->co.ivsize;
-}
-
 /**
  * crypto_skcipher_blocksize() - obtain block size of cipher
  * @tfm: cipher handle
@@ -442,22 +323,6 @@ static inline unsigned int crypto_skcipher_blocksize(
 	return crypto_tfm_alg_blocksize(crypto_skcipher_tfm(tfm));
 }
 
-/**
- * crypto_lskcipher_blocksize() - obtain block size of cipher
- * @tfm: cipher handle
- *
- * The block size for the lskcipher referenced with the cipher handle is
- * returned. The caller may use that information to allocate appropriate
- * memory for the data returned by the encryption or decryption operation
- *
- * Return: block size of cipher
- */
-static inline unsigned int crypto_lskcipher_blocksize(
-	struct crypto_lskcipher *tfm)
-{
-	return crypto_tfm_alg_blocksize(crypto_lskcipher_tfm(tfm));
-}
-
 /**
  * crypto_skcipher_chunksize() - obtain chunk size
  * @tfm: cipher handle
@@ -475,23 +340,6 @@ static inline unsigned int crypto_skcipher_chunksize(
 	return crypto_skcipher_alg_common(tfm)->chunksize;
 }
 
-/**
- * crypto_lskcipher_chunksize() - obtain chunk size
- * @tfm: cipher handle
- *
- * The block size is set to one for ciphers such as CTR.  However,
- * you still need to provide incremental updates in multiples of
- * the underlying block size as the IV does not have sub-block
- * granularity.  This is known in this API as the chunk size.
- *
- * Return: chunk size in bytes
- */
-static inline unsigned int crypto_lskcipher_chunksize(
-	struct crypto_lskcipher *tfm)
-{
-	return crypto_lskcipher_alg(tfm)->co.chunksize;
-}
-
 /**
  * crypto_skcipher_statesize() - obtain state size
  * @tfm: cipher handle
@@ -509,23 +357,6 @@ static inline unsigned int crypto_skcipher_statesize(
 	return crypto_skcipher_alg_common(tfm)->statesize;
 }
 
-/**
- * crypto_lskcipher_statesize() - obtain state size
- * @tfm: cipher handle
- *
- * Some algorithms cannot be chained with the IV alone.  They carry
- * internal state which must be replicated if data is to be processed
- * incrementally.  The size of that state can be obtained with this
- * function.
- *
- * Return: state size in bytes
- */
-static inline unsigned int crypto_lskcipher_statesize(
-	struct crypto_lskcipher *tfm)
-{
-	return crypto_lskcipher_alg(tfm)->co.statesize;
-}
-
 static inline unsigned int crypto_sync_skcipher_blocksize(
 	struct crypto_sync_skcipher *tfm)
 {
@@ -538,12 +369,6 @@ static inline unsigned int crypto_skcipher_alignmask(
 	return crypto_tfm_alg_alignmask(crypto_skcipher_tfm(tfm));
 }
 
-static inline unsigned int crypto_lskcipher_alignmask(
-	struct crypto_lskcipher *tfm)
-{
-	return crypto_tfm_alg_alignmask(crypto_lskcipher_tfm(tfm));
-}
-
 static inline u32 crypto_skcipher_get_flags(struct crypto_skcipher *tfm)
 {
 	return crypto_tfm_get_flags(crypto_skcipher_tfm(tfm));
@@ -579,23 +404,6 @@ static inline void crypto_sync_skcipher_clear_flags(
 	crypto_skcipher_clear_flags(&tfm->base, flags);
 }
 
-static inline u32 crypto_lskcipher_get_flags(struct crypto_lskcipher *tfm)
-{
-	return crypto_tfm_get_flags(crypto_lskcipher_tfm(tfm));
-}
-
-static inline void crypto_lskcipher_set_flags(struct crypto_lskcipher *tfm,
-					       u32 flags)
-{
-	crypto_tfm_set_flags(crypto_lskcipher_tfm(tfm), flags);
-}
-
-static inline void crypto_lskcipher_clear_flags(struct crypto_lskcipher *tfm,
-						 u32 flags)
-{
-	crypto_tfm_clear_flags(crypto_lskcipher_tfm(tfm), flags);
-}
-
 /**
  * crypto_skcipher_setkey() - set key for cipher
  * @tfm: cipher handle
@@ -621,25 +429,6 @@ static inline int crypto_sync_skcipher_setkey(struct crypto_sync_skcipher *tfm,
 	return crypto_skcipher_setkey(&tfm->base, key, keylen);
 }
 
-/**
- * crypto_lskcipher_setkey() - set key for cipher
- * @tfm: cipher handle
- * @key: buffer holding the key
- * @keylen: length of the key in bytes
- *
- * The caller provided key is set for the lskcipher referenced by the cipher
- * handle.
- *
- * Note, the key length determines the cipher type. Many block ciphers implement
- * different cipher modes depending on the key size, such as AES-128 vs AES-192
- * vs. AES-256. When providing a 16 byte key for an AES cipher handle, AES-128
- * is performed.
- *
- * Return: 0 if the setting of the key was successful; < 0 if an error occurred
- */
-int crypto_lskcipher_setkey(struct crypto_lskcipher *tfm,
-			    const u8 *key, unsigned int keylen);
-
 static inline unsigned int crypto_skcipher_min_keysize(
 	struct crypto_skcipher *tfm)
 {
@@ -652,18 +441,6 @@ static inline unsigned int crypto_skcipher_max_keysize(
 	return crypto_skcipher_alg_common(tfm)->max_keysize;
 }
 
-static inline unsigned int crypto_lskcipher_min_keysize(
-	struct crypto_lskcipher *tfm)
-{
-	return crypto_lskcipher_alg(tfm)->co.min_keysize;
-}
-
-static inline unsigned int crypto_lskcipher_max_keysize(
-	struct crypto_lskcipher *tfm)
-{
-	return crypto_lskcipher_alg(tfm)->co.max_keysize;
-}
-
 /**
  * crypto_skcipher_reqtfm() - obtain cipher handle from request
  * @req: skcipher_request out of which the cipher handle is to be obtained
@@ -746,45 +523,6 @@ int crypto_skcipher_export(struct skcipher_request *req, void *out);
  */
 int crypto_skcipher_import(struct skcipher_request *req, const void *in);
 
-/**
- * crypto_lskcipher_encrypt() - encrypt plaintext
- * @tfm: lskcipher handle
- * @src: source buffer
- * @dst: destination buffer
- * @len: number of bytes to process
- * @siv: IV + state for the cipher operation.  The length of the IV must
- *	 comply with the IV size defined by crypto_lskcipher_ivsize.  The
- *	 IV is then followed with a buffer with the length as specified by
- *	 crypto_lskcipher_statesize.
- * Encrypt plaintext data using the lskcipher handle.
- *
- * Return: >=0 if the cipher operation was successful, if positive
- *	   then this many bytes have been left unprocessed;
- *	   < 0 if an error occurred
- */
-int crypto_lskcipher_encrypt(struct crypto_lskcipher *tfm, const u8 *src,
-			     u8 *dst, unsigned len, u8 *siv);
-
-/**
- * crypto_lskcipher_decrypt() - decrypt ciphertext
- * @tfm: lskcipher handle
- * @src: source buffer
- * @dst: destination buffer
- * @len: number of bytes to process
- * @siv: IV + state for the cipher operation.  The length of the IV must
- *	 comply with the IV size defined by crypto_lskcipher_ivsize.  The
- *	 IV is then followed with a buffer with the length as specified by
- *	 crypto_lskcipher_statesize.
- *
- * Decrypt ciphertext data using the lskcipher handle.
- *
- * Return: >=0 if the cipher operation was successful, if positive
- *	   then this many bytes have been left unprocessed;
- *	   < 0 if an error occurred
- */
-int crypto_lskcipher_decrypt(struct crypto_lskcipher *tfm, const u8 *src,
-			     u8 *dst, unsigned len, u8 *siv);
-
 /**
  * DOC: Symmetric Key Cipher Request Handle
  *
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index bfad00a1339ca..06437cac8853d 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -24,7 +24,6 @@
 #define CRYPTO_ALG_TYPE_MASK		0x0000000f
 #define CRYPTO_ALG_TYPE_CIPHER		0x00000001
 #define CRYPTO_ALG_TYPE_AEAD		0x00000003
-#define CRYPTO_ALG_TYPE_LSKCIPHER	0x00000004
 #define CRYPTO_ALG_TYPE_SKCIPHER	0x00000005
 #define CRYPTO_ALG_TYPE_AKCIPHER	0x00000006
 #define CRYPTO_ALG_TYPE_SIG		0x00000007
@@ -275,7 +274,7 @@ struct cipher_alg {
  * @cra_ctxsize: Size of the operational context of the transformation. This
  *		 value informs the kernel crypto API about the memory size
  *		 needed to be allocated for the transformation context.
- * @cra_alignmask: For cipher, skcipher, lskcipher, and aead algorithms this is
+ * @cra_alignmask: For cipher, skcipher, and aead algorithms this is
  *		   1 less than the alignment, in bytes, that the algorithm
  *		   implementation requires for input and output buffers.  When
  *		   the crypto API is invoked with buffers that are not aligned
-- 
2.98.0

