Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067073;
	b=AUBNHYFZlxrcUEbndwfJZML9CItJ4DMQAEf2Od5EkHfK2AAEj7Pz1U7LY2mTcysxrHLu
	 /JFF83fzg0mJ32fdrPZRlcIWpMm1Ub28/JPVNNaW3pBBKAQ1pC34OxQ+Bf6DiKfbNSTGh
	 TfFmhtlx6gm6nvYVAQQIY3GsW6VsyPsz9xamj/77IKBegykrFFQ2HLZnV8IeGxdMeSgWO
	 ji2I0Kkf6bDZP6kTZpOqEChYy1kcGVmo8O31dX5IqTFB8nEF+S38h58ckR8Kgx9pK4Pv5
	 f/9oXTpv1Gg4h/W9JhxgLa8Nn1+GkBWh40T/LSjp12POuHCS7O7toVbk8bujPjnMK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VflH9aUSAnbNWWApgziponIGu/NEsXkxrN3gQCnY41w=;
	b=nKDkaJw1XtxERrrceP7Gj6t551veDrzmHBng4NXeDKpkdlYupK3ESbvyErhoEy2zAbKD
	 DSBn4Q1UBXY/pBUiCJSGduH6r33rBs/NHBlAXutyAoEsx0bE8+UKtm5YIbNtTgbW7iwHo
	 E9QV+VykBwTsNY2VhZNlemofS8DfkxH2lcIWZxq7dYYO9qXOU3QpXsvtDkT1JFRWgTagP
	 7G2jidDto/Az5pJ8mbM2AVuY62nJHAMVbYWW/kcG+Q6bNZRm+hbd8+GQBbTIpzrXfzIQc
	 YfnaEuUh1/Gwa3hOKNZVA4IzUr5PvgA6pWRydsc83bzRGZTgSJ40fxbun7mDR/5CTdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjAa2nBE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD48606A33D
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 23:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjAa2nBE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFAEC1F000DC;
	Wed, 23 Dec 2026 23:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067072;
	bh=VflH9aUSAnbNWWApgziponIGu/NEsXkxrN3gQCnY41w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SjAa2nBEFsFcSUGzA8cs7FrXe8kcgdYDDu6xBgO6DAOImn7xxnveh/kCNS+3BuNQI
	 RY7C/Er0aC7J7ngSlH92Nkb5+eI26BK2fVa+FYYhorwAN4qPYcnosEKuiBMpt36YkP
	 7zxg1T/TLcxguQ7PrcK3CKO0L2RkzuPwNbLauD31RpJdx79lN7IUxEXBwf9iYWcU/7
	 Lc5gORoSpNGOD4lEKk2CAq8IgmP3vGXUYWNcOKiX8IjSfN4idDdML749HO/bb6V4hF
	 Ry1aXJQoK4mJP0P0LTi9CzeepZixwV5gLvRLVYWy7YxeHrJALZDRBz749Z42O3vJrw
	 W5Qr/v4T9JIUg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 5/6] crypto: skcipher - Remove struct skcipher_alg_common
Date: Wed, 23 Dec 2026 15:02:17 -0800
Message-ID: <20261223230218.34649-6-ebiggers@kernel.org>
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

Now that struct lskcipher_alg has been removed, struct skcipher_alg is
the only user of struct skcipher_alg_common and SKCIPHER_ALG_COMMON.

Fold struct skcipher_alg_common directly back into struct skcipher_alg.
Update inline helper functions accordingly.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/authenc.c                   |  4 +-
 crypto/authencesn.c                |  4 +-
 crypto/ccm.c                       |  4 +-
 crypto/chacha20poly1305.c          |  4 +-
 crypto/cryptd.c                    |  4 +-
 crypto/ctr.c                       |  4 +-
 crypto/cts.c                       |  4 +-
 crypto/essiv.c                     |  6 +--
 crypto/gcm.c                       |  4 +-
 crypto/hctr2.c                     |  4 +-
 crypto/krb5enc.c                   |  4 +-
 crypto/lrw.c                       |  4 +-
 crypto/xts.c                       |  4 +-
 include/crypto/internal/skcipher.h |  4 +-
 include/crypto/skcipher.h          | 59 ++++++++++--------------------
 15 files changed, 48 insertions(+), 69 deletions(-)

diff --git a/crypto/authenc.c b/crypto/authenc.c
index ac679ce2cb953..e68c7d01c11e9 100644
--- a/crypto/authenc.c
+++ b/crypto/authenc.c
@@ -362,7 +362,7 @@ static int crypto_authenc_create(struct crypto_template *tmpl,
 	u32 mask;
 	struct aead_instance *inst;
 	struct authenc_instance_ctx *ctx;
-	struct skcipher_alg_common *enc;
+	struct skcipher_alg *enc;
 	struct hash_alg_common *auth;
 	struct crypto_alg *auth_base;
 	int err;
@@ -387,7 +387,7 @@ static int crypto_authenc_create(struct crypto_template *tmpl,
 				   crypto_attr_alg_name(tb[2]), 0, mask);
 	if (err)
 		goto err_free_inst;
-	enc = crypto_spawn_skcipher_alg_common(&ctx->enc);
+	enc = crypto_spawn_skcipher_alg(&ctx->enc);
 
 	ctx->reqoff = 2 * auth->digestsize;
 
diff --git a/crypto/authencesn.c b/crypto/authencesn.c
index ca063576f6706..24ba79afd9fce 100644
--- a/crypto/authencesn.c
+++ b/crypto/authencesn.c
@@ -368,7 +368,7 @@ static int crypto_authenc_esn_create(struct crypto_template *tmpl,
 	u32 mask;
 	struct aead_instance *inst;
 	struct authenc_esn_instance_ctx *ctx;
-	struct skcipher_alg_common *enc;
+	struct skcipher_alg *enc;
 	struct hash_alg_common *auth;
 	struct crypto_alg *auth_base;
 	int err;
@@ -398,7 +398,7 @@ static int crypto_authenc_esn_create(struct crypto_template *tmpl,
 				   crypto_attr_alg_name(tb[2]), 0, mask);
 	if (err)
 		goto err_free_inst;
-	enc = crypto_spawn_skcipher_alg_common(&ctx->enc);
+	enc = crypto_spawn_skcipher_alg(&ctx->enc);
 
 	err = -ENAMETOOLONG;
 	if (snprintf(inst->alg.base.cra_name, CRYPTO_MAX_ALG_NAME,
diff --git a/crypto/ccm.c b/crypto/ccm.c
index b7ed78b7a168e..bdbcbd7174072 100644
--- a/crypto/ccm.c
+++ b/crypto/ccm.c
@@ -444,7 +444,7 @@ static int crypto_ccm_create_common(struct crypto_template *tmpl,
 				    const char *ctr_name,
 				    const char *mac_name)
 {
-	struct skcipher_alg_common *ctr;
+	struct skcipher_alg *ctr;
 	u32 mask;
 	struct aead_instance *inst;
 	struct ccm_instance_ctx *ictx;
@@ -475,7 +475,7 @@ static int crypto_ccm_create_common(struct crypto_template *tmpl,
 				   ctr_name, 0, mask);
 	if (err)
 		goto err_free_inst;
-	ctr = crypto_spawn_skcipher_alg_common(&ictx->ctr);
+	ctr = crypto_spawn_skcipher_alg(&ictx->ctr);
 
 	/* The skcipher algorithm must be CTR mode, using 16-byte blocks. */
 	err = -EINVAL;
diff --git a/crypto/chacha20poly1305.c b/crypto/chacha20poly1305.c
index 27df9e1eb0580..bfe40efb55032 100644
--- a/crypto/chacha20poly1305.c
+++ b/crypto/chacha20poly1305.c
@@ -374,7 +374,7 @@ static int chachapoly_create(struct crypto_template *tmpl, struct rtattr **tb,
 	u32 mask;
 	struct aead_instance *inst;
 	struct chachapoly_instance_ctx *ctx;
-	struct skcipher_alg_common *chacha;
+	struct skcipher_alg *chacha;
 	const char *poly_name;
 	int err;
 
@@ -395,7 +395,7 @@ static int chachapoly_create(struct crypto_template *tmpl, struct rtattr **tb,
 				   crypto_attr_alg_name(tb[1]), 0, mask);
 	if (err)
 		goto err_free_inst;
-	chacha = crypto_spawn_skcipher_alg_common(&ctx->chacha);
+	chacha = crypto_spawn_skcipher_alg(&ctx->chacha);
 
 	poly_name = crypto_attr_alg_name(tb[2]);
 	if (IS_ERR(poly_name)) {
diff --git a/crypto/cryptd.c b/crypto/cryptd.c
index 7490acb7b34f2..bfcf63ac9fb01 100644
--- a/crypto/cryptd.c
+++ b/crypto/cryptd.c
@@ -315,7 +315,7 @@ static int cryptd_create_skcipher(struct crypto_template *tmpl,
 {
 	struct crypto_skcipher_spawn *spawn;
 	struct skcipher_instance *inst;
-	struct skcipher_alg_common *alg;
+	struct skcipher_alg *alg;
 	u32 mask = cryptd_mask(algt);
 	int err;
 
@@ -330,7 +330,7 @@ static int cryptd_create_skcipher(struct crypto_template *tmpl,
 	if (err)
 		goto err_free_inst;
 
-	alg = crypto_spawn_skcipher_alg_common(spawn);
+	alg = crypto_spawn_skcipher_alg(spawn);
 	err = cryptd_init_instance(skcipher_crypto_instance(inst), &alg->base);
 	if (err)
 		goto err_free_inst;
diff --git a/crypto/ctr.c b/crypto/ctr.c
index a388f0ceb3a00..c420ce665270c 100644
--- a/crypto/ctr.c
+++ b/crypto/ctr.c
@@ -259,7 +259,7 @@ static int crypto_rfc3686_create(struct crypto_template *tmpl,
 {
 	struct skcipher_instance *inst;
 	struct crypto_skcipher_spawn *spawn;
-	struct skcipher_alg_common *alg;
+	struct skcipher_alg *alg;
 	u32 mask;
 	int err;
 
@@ -278,7 +278,7 @@ static int crypto_rfc3686_create(struct crypto_template *tmpl,
 	if (err)
 		goto err_free_inst;
 
-	alg = crypto_spawn_skcipher_alg_common(spawn);
+	alg = crypto_spawn_skcipher_alg(spawn);
 
 	/* We only support 16-byte blocks. */
 	err = -EINVAL;
diff --git a/crypto/cts.c b/crypto/cts.c
index 48898d5e24ffa..e337021a624e0 100644
--- a/crypto/cts.c
+++ b/crypto/cts.c
@@ -324,7 +324,7 @@ static void crypto_cts_free(struct skcipher_instance *inst)
 static int crypto_cts_create(struct crypto_template *tmpl, struct rtattr **tb)
 {
 	struct crypto_skcipher_spawn *spawn;
-	struct skcipher_alg_common *alg;
+	struct skcipher_alg *alg;
 	struct skcipher_instance *inst;
 	u32 mask;
 	int err;
@@ -344,7 +344,7 @@ static int crypto_cts_create(struct crypto_template *tmpl, struct rtattr **tb)
 	if (err)
 		goto err_free_inst;
 
-	alg = crypto_spawn_skcipher_alg_common(spawn);
+	alg = crypto_spawn_skcipher_alg(spawn);
 
 	err = -EINVAL;
 	if (alg->ivsize != alg->base.cra_blocksize)
diff --git a/crypto/essiv.c b/crypto/essiv.c
index b8412b19c0abd..6b8fb5866a727 100644
--- a/crypto/essiv.c
+++ b/crypto/essiv.c
@@ -439,7 +439,7 @@ static bool essiv_supported_algorithms(const char *essiv_cipher_name,
 
 static int essiv_create(struct crypto_template *tmpl, struct rtattr **tb)
 {
-	struct skcipher_alg_common *skcipher_alg = NULL;
+	struct skcipher_alg *skcipher_alg = NULL;
 	struct crypto_attr_type *algt;
 	const char *inner_cipher_name;
 	const char *shash_name;
@@ -486,8 +486,7 @@ static int essiv_create(struct crypto_template *tmpl, struct rtattr **tb)
 					   inner_cipher_name, 0, mask);
 		if (err)
 			goto out_free_inst;
-		skcipher_alg = crypto_spawn_skcipher_alg_common(
-			&ictx->u.skcipher_spawn);
+		skcipher_alg = crypto_spawn_skcipher_alg(&ictx->u.skcipher_spawn);
 		block_base = &skcipher_alg->base;
 		ivsize = skcipher_alg->ivsize;
 		break;
@@ -582,6 +581,7 @@ static int essiv_create(struct crypto_template *tmpl, struct rtattr **tb)
 		skcipher_inst->alg.max_keysize	= skcipher_alg->max_keysize;
 		skcipher_inst->alg.ivsize	= ivsize;
 		skcipher_inst->alg.chunksize	= skcipher_alg->chunksize;
+		skcipher_inst->alg.walksize	= skcipher_alg->walksize;
 
 		skcipher_inst->free		= essiv_skcipher_free_instance;
 
diff --git a/crypto/gcm.c b/crypto/gcm.c
index 5f16b237b3c5c..6a02a7d2f3a4f 100644
--- a/crypto/gcm.c
+++ b/crypto/gcm.c
@@ -333,7 +333,7 @@ static void crypto_gcm_free(struct aead_instance *inst)
 static int crypto_gcm_create_common(struct crypto_template *tmpl,
 				    struct rtattr **tb, const char *ctr_name)
 {
-	struct skcipher_alg_common *ctr;
+	struct skcipher_alg *ctr;
 	u32 mask;
 	struct aead_instance *inst;
 	struct gcm_instance_ctx *ctx;
@@ -352,7 +352,7 @@ static int crypto_gcm_create_common(struct crypto_template *tmpl,
 				   ctr_name, 0, mask);
 	if (err)
 		goto err_free_inst;
-	ctr = crypto_spawn_skcipher_alg_common(&ctx->ctr);
+	ctr = crypto_spawn_skcipher_alg(&ctx->ctr);
 
 	/* The skcipher algorithm must be CTR mode, using 16-byte blocks. */
 	err = -EINVAL;
diff --git a/crypto/hctr2.c b/crypto/hctr2.c
index cfc2343bcc1cc..bc24959cefc2f 100644
--- a/crypto/hctr2.c
+++ b/crypto/hctr2.c
@@ -325,7 +325,7 @@ static void hctr2_free_instance(struct skcipher_instance *inst)
 static int hctr2_create_common(struct crypto_template *tmpl, struct rtattr **tb,
 			       const char *xctr_name)
 {
-	struct skcipher_alg_common *xctr_alg;
+	struct skcipher_alg *xctr_alg;
 	u32 mask;
 	struct skcipher_instance *inst;
 	struct hctr2_instance_ctx *ictx;
@@ -349,7 +349,7 @@ static int hctr2_create_common(struct crypto_template *tmpl, struct rtattr **tb,
 				   xctr_name, 0, mask);
 	if (err)
 		goto err_free_inst;
-	xctr_alg = crypto_spawn_skcipher_alg_common(&ictx->xctr_spawn);
+	xctr_alg = crypto_spawn_skcipher_alg(&ictx->xctr_spawn);
 
 	err = -EINVAL;
 	if (strncmp(xctr_alg->base.cra_name, "xctr(", 5))
diff --git a/crypto/krb5enc.c b/crypto/krb5enc.c
index fefa8d2c75322..f97af3acbb2ed 100644
--- a/crypto/krb5enc.c
+++ b/crypto/krb5enc.c
@@ -410,7 +410,7 @@ static void krb5enc_free(struct aead_instance *inst)
 static int krb5enc_create(struct crypto_template *tmpl, struct rtattr **tb)
 {
 	struct krb5enc_instance_ctx *ictx;
-	struct skcipher_alg_common *enc;
+	struct skcipher_alg *enc;
 	struct hash_alg_common *auth;
 	struct aead_instance *inst;
 	struct crypto_alg *auth_base;
@@ -443,7 +443,7 @@ static int krb5enc_create(struct crypto_template *tmpl, struct rtattr **tb)
 		pr_err("grab skcipher failed\n");
 		goto err_free_inst;
 	}
-	enc = crypto_spawn_skcipher_alg_common(&ictx->enc);
+	enc = crypto_spawn_skcipher_alg(&ictx->enc);
 
 	ictx->reqoff = 2 * auth->digestsize;
 
diff --git a/crypto/lrw.c b/crypto/lrw.c
index 6baae2971e432..b19171e9dfd48 100644
--- a/crypto/lrw.c
+++ b/crypto/lrw.c
@@ -297,7 +297,7 @@ static void lrw_free_instance(struct skcipher_instance *inst)
 static int lrw_create(struct crypto_template *tmpl, struct rtattr **tb)
 {
 	struct crypto_skcipher_spawn *spawn;
-	struct skcipher_alg_common *alg;
+	struct skcipher_alg *alg;
 	struct skcipher_instance *inst;
 	const char *cipher_name;
 	char ecb_name[CRYPTO_MAX_ALG_NAME];
@@ -334,7 +334,7 @@ static int lrw_create(struct crypto_template *tmpl, struct rtattr **tb)
 	if (err)
 		goto err_free_inst;
 
-	alg = crypto_spawn_skcipher_alg_common(spawn);
+	alg = crypto_spawn_skcipher_alg(spawn);
 
 	err = -EINVAL;
 	if (alg->base.cra_blocksize != LRW_BLOCK_SIZE)
diff --git a/crypto/xts.c b/crypto/xts.c
index 1dc9487454442..49b0c239ea500 100644
--- a/crypto/xts.c
+++ b/crypto/xts.c
@@ -340,7 +340,7 @@ static void xts_free_instance(struct skcipher_instance *inst)
 
 static int xts_create(struct crypto_template *tmpl, struct rtattr **tb)
 {
-	struct skcipher_alg_common *alg;
+	struct skcipher_alg *alg;
 	char name[CRYPTO_MAX_ALG_NAME];
 	struct skcipher_instance *inst;
 	struct xts_instance_ctx *ctx;
@@ -378,7 +378,7 @@ static int xts_create(struct crypto_template *tmpl, struct rtattr **tb)
 	if (err)
 		goto err_free_inst;
 
-	alg = crypto_spawn_skcipher_alg_common(&ctx->spawn);
+	alg = crypto_spawn_skcipher_alg(&ctx->spawn);
 
 	err = -EINVAL;
 	if (alg->base.cra_blocksize != XTS_BLOCK_SIZE)
diff --git a/include/crypto/internal/skcipher.h b/include/crypto/internal/skcipher.h
index 07c5ff1feff1d..160d4d93cece4 100644
--- a/include/crypto/internal/skcipher.h
+++ b/include/crypto/internal/skcipher.h
@@ -112,10 +112,10 @@ static inline void crypto_drop_skcipher(struct crypto_skcipher_spawn *spawn)
 	crypto_drop_spawn(&spawn->base);
 }
 
-static inline struct skcipher_alg_common *crypto_spawn_skcipher_alg_common(
+static inline struct skcipher_alg *crypto_spawn_skcipher_alg(
 	struct crypto_skcipher_spawn *spawn)
 {
-	return container_of(spawn->base.alg, struct skcipher_alg_common, base);
+	return container_of(spawn->base.alg, struct skcipher_alg, base);
 }
 
 static inline struct crypto_skcipher *crypto_spawn_skcipher(
diff --git a/include/crypto/skcipher.h b/include/crypto/skcipher.h
index 2c74e643312f3..d12fc2b0f5b02 100644
--- a/include/crypto/skcipher.h
+++ b/include/crypto/skcipher.h
@@ -54,8 +54,8 @@ struct crypto_sync_skcipher {
 	struct crypto_skcipher base;
 };
 
-/*
- * struct skcipher_alg_common - common properties of skcipher_alg
+/**
+ * struct skcipher_alg - symmetric key cipher definition
  * @min_keysize: Minimum key size supported by the transformation. This is the
  *		 smallest key length supported by this transformation algorithm.
  *		 This must be set to one of the pre-defined values as this is
@@ -66,26 +66,6 @@ struct crypto_sync_skcipher {
  *		 This must be set to one of the pre-defined values as this is
  *		 not hardware specific. Possible values for this field can be
  *		 found via git grep "_MAX_KEY_SIZE" include/crypto/
- * @ivsize: IV size applicable for transformation. The consumer must provide an
- *	    IV of exactly that size to perform the encrypt or decrypt operation.
- * @chunksize: Equal to the block size except for stream ciphers such as
- *	       CTR where it is set to the underlying block size.
- * @statesize: Size of the internal state for the algorithm.
- * @base: Definition of a generic crypto algorithm.
- */
-#define SKCIPHER_ALG_COMMON {		\
-	unsigned int min_keysize;	\
-	unsigned int max_keysize;	\
-	unsigned int ivsize;		\
-	unsigned int chunksize;		\
-	unsigned int statesize;		\
-					\
-	struct crypto_alg base;		\
-}
-struct skcipher_alg_common SKCIPHER_ALG_COMMON;
-
-/**
- * struct skcipher_alg - symmetric key cipher definition
  * @setkey: Set key for the transformation. This function is used to either
  *	    program a supplied key into the hardware or store the key in the
  *	    transformation context for programming it later. Note that this
@@ -131,11 +111,15 @@ struct skcipher_alg_common SKCIPHER_ALG_COMMON;
  * @exit: Deinitialize the cryptographic transformation object. This is a
  *	  counterpart to @init, used to remove various changes set in
  *	  @init.
+ * @ivsize: IV size applicable for transformation. The consumer must provide an
+ *	    IV of exactly that size to perform the encrypt or decrypt operation.
+ * @chunksize: Equal to the block size except for stream ciphers such as
+ *	       CTR where it is set to the underlying block size.
  * @walksize: Equal to the chunk size except in cases where the algorithm is
  * 	      considerably more efficient if it can operate on multiple chunks
  * 	      in parallel. Should be a multiple of chunksize.
- * @co: see struct skcipher_alg_common
- * @SKCIPHER_ALG_COMMON: see struct skcipher_alg_common
+ * @statesize: Size of the internal state for the algorithm.
+ * @base: Definition of a generic crypto algorithm.
  *
  * All fields except @ivsize are mandatory and must be filled.
  */
@@ -149,12 +133,14 @@ struct skcipher_alg {
 	int (*init)(struct crypto_skcipher *tfm);
 	void (*exit)(struct crypto_skcipher *tfm);
 
+	unsigned int min_keysize;
+	unsigned int max_keysize;
+	unsigned int ivsize;
+	unsigned int chunksize;
 	unsigned int walksize;
+	unsigned int statesize;
 
-	union {
-		struct SKCIPHER_ALG_COMMON;
-		struct skcipher_alg_common co;
-	};
+	struct crypto_alg base;
 };
 
 #define MAX_SYNC_SKCIPHER_REQSIZE      384
@@ -273,13 +259,6 @@ static inline const char *crypto_skcipher_driver_name(
 	return crypto_tfm_alg_driver_name(crypto_skcipher_tfm(tfm));
 }
 
-static inline struct skcipher_alg_common *crypto_skcipher_alg_common(
-	struct crypto_skcipher *tfm)
-{
-	return container_of(crypto_skcipher_tfm(tfm)->__crt_alg,
-			    struct skcipher_alg_common, base);
-}
-
 static inline struct skcipher_alg *crypto_skcipher_alg(
 	struct crypto_skcipher *tfm)
 {
@@ -298,7 +277,7 @@ static inline struct skcipher_alg *crypto_skcipher_alg(
  */
 static inline unsigned int crypto_skcipher_ivsize(struct crypto_skcipher *tfm)
 {
-	return crypto_skcipher_alg_common(tfm)->ivsize;
+	return crypto_skcipher_alg(tfm)->ivsize;
 }
 
 static inline unsigned int crypto_sync_skcipher_ivsize(
@@ -337,7 +316,7 @@ static inline unsigned int crypto_skcipher_blocksize(
 static inline unsigned int crypto_skcipher_chunksize(
 	struct crypto_skcipher *tfm)
 {
-	return crypto_skcipher_alg_common(tfm)->chunksize;
+	return crypto_skcipher_alg(tfm)->chunksize;
 }
 
 /**
@@ -354,7 +333,7 @@ static inline unsigned int crypto_skcipher_chunksize(
 static inline unsigned int crypto_skcipher_statesize(
 	struct crypto_skcipher *tfm)
 {
-	return crypto_skcipher_alg_common(tfm)->statesize;
+	return crypto_skcipher_alg(tfm)->statesize;
 }
 
 static inline unsigned int crypto_sync_skcipher_blocksize(
@@ -432,13 +411,13 @@ static inline int crypto_sync_skcipher_setkey(struct crypto_sync_skcipher *tfm,
 static inline unsigned int crypto_skcipher_min_keysize(
 	struct crypto_skcipher *tfm)
 {
-	return crypto_skcipher_alg_common(tfm)->min_keysize;
+	return crypto_skcipher_alg(tfm)->min_keysize;
 }
 
 static inline unsigned int crypto_skcipher_max_keysize(
 	struct crypto_skcipher *tfm)
 {
-	return crypto_skcipher_alg_common(tfm)->max_keysize;
+	return crypto_skcipher_alg(tfm)->max_keysize;
 }
 
 /**
-- 
2.98.0

