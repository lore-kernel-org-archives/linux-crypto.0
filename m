Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420913;
	b=PWrh21vw2ckHp1MAZ54+7LlWIOwvuvo0/ADN/IBgZIFMG6PPyCzP2xV42sz9iZfGaKdq
	 5iLquAbZh1afw/DABfl2KtQwD9+YTu20clJ/4z6YiAqZapENh3SKr32yFfDMNVfVt2yF6
	 8HLdw44flDDMYOYTJ5jn0TxlXzK71ROJzqemgI56IrS3sVjaNlIGJee+pFYf9suk4KBFE
	 FbBcPqproqS4lj8Xe4N628zryzfo3OMMnE1mMrQ1sAqIHvuJ1XSqVvyfVA7KGWDZmA0Hq
	 vm/cTWeU/j+nDrWSq8HTj0or9V9nnSoYmQvrVPQPCzXFXE+fxT1NgX9FkgRho4oX6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
	b=jYwOyJ2p4/pvixxtgUZBEBwGe8xOZPeDY1o26BUoxHWC3tHjnLe4K/rIAryDKIYoC5Hx
	 gdMW+i497IP8TVJoaGXKvUpbN70pZN1GD7ID4AC5ASYyddP/saVcJoFX+EZ7Wmdv2W9gz
	 pUOKd0Xroe0xqd8LAZPD9MBj3WHZgT3tL36dwCrXf0gIfSZTSiz0xAscIEsqyy2a7Xe06
	 /lvUjDvk+M+E9V+2jPifVDLubpwusi6MSK3AqJenzlBgO1SXYv3bILVs0NXjWrml+AO1J
	 eOP4UF1jOy/mX4dpZl9FImggyRAFJBvvKs14Rcmn4N7wZMWB+qOpZlksU/IKsVAgw1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBhuUpiS;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8270606A33A
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 11:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8270606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBhuUpiS
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f01f296937so14258825ad.3
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 03:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420912; x=1798025712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
        b=TBhuUpiSDb9JgtmS3HHIVfMtdqMW1SXYm7s+CgAolzh/9ygUzolhAGPFDOuXKAMm+8
         thTH1u/bQupM/c56uAnEoshZZZNxqDZXZYtiyYOmyp6PXfgoN61ooCp52xgMAaLSPn9I
         8kePeRqfRREPK1w4/XNvpg9eJbuFWlJqjBawlbCJh552eskhcqDCorbsRY6bjfVZWgMl
         GBdwlWxXvPMf6quAZsitqufHY5fVdpZuGcfaVbED5wKEliQ1mpsf79l0rKhJ62chNAu6
         Pj1N6QY9iy/Hm5QHl+lH+wNJWMKzUMQKxVLLR1OeDvrUtkDqifZ+Ruvcgieswiw9gb9a
         Ml7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420912; x=1798025712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvvXv3zqlSnJtcg6ka5Y2plgIswqUVdrc//212pEeU4=;
        b=te/m//oXi7FTdCmbOH2+5VoJfthk8G1vTz4hEiwcxMZ98v4kjTaEh1wxlvyHIuNF7G
         ByybDjZk4kyZBCGngxW9I3ASzUsluSjnIVWf4v4aqMnN1xmUlhcZrm9bOe0lLfMBAaJm
         ROA2DyBH8klqxP0NuBbfCraDsyJXox7FrSVqA2E9s04JOPABfFZ3vbv+Wzp5nH3gc5QC
         rcOXe2zNSgz1f1Q/l39etWISDMWrbYSUJELxgFJDKo766QWOpLOUp0Xs1U5DscJcGAp5
         5/V27NPNEk4HJrhX38rKwOe97ss1g/1Cfa85Uf7MIIPTS+Mqh4sY7ic1Aq8zc5+EndV9
         DLWQ==
X-Gm-Message-State: AB4q+uGfQyOLQnC0WzQNay541nqjVWUyx1vo6az5GK8rAlqm/wIsXUAK
	eq9gGUXZeqCZzRSIxJdXw8Fn0S9Dm7CE377ps9tPUAUYjmUFnQD8z/SC
X-Gm-Gg: AZFdTZeyDgofSsJIxAbrurG1/3aSGyAjXDz4uQ4qMKG15RfbqeMRibray6Sv7YKRC1+
	jFCitNMI6rDHsCjSWrK6Z5t+V2z5n0G+p1hEVbhrn8lTTNkSYLuUNKh8boWWKvWC6ppaQX9kQnW
	pcG9sltmVs21vSPod6TIgKQQMCDvHJdpjUIMUX7iAT15HsKXn2zErFkLMvPmQms0w9nLrWX1Act
	IoUdKViGdyYyMVjk4budOjXHNLPsf9h1nSvndy9m181BM2yjBs3SEdULUM7kJ8dXgsfjL2UAGx9
	Fbwl0UJpolwvXBy9T6pkyvGsBozJ9i+HP6VC04Qj+t3ukfFjFl0qECQah/wuk5yW2BNT92iXnKa
	oWuDNOloTFImnN8QQj5Xwcp4FWzV+qzRtjgTYeUaEc0vXixQ57pJm96MeDnjydO0F1jmeWoA7pR
	zDWj1d5q15UoPNZBVhLP5znbpjYc6YAm19nJ9YFBVonZQKzZggEXi+XJBAJ0nzqxE58rTJxXJF5
	BhH6A95YALG2ipI1pvap6QmYyKt9Q8WZN4XUje9aiNmBSzoptGvvOH294PmLHjRmjyl8cr8Un/1
	Xn82p7zPFL4WO5uDudR+Ckb7F/OKCUtFscfNiorIQc3TgcZqeDYNbXI=
X-Received: by 2002:a17:902:f78c:b0:2f4:66a0:905e with SMTP id d9443c01a7336-2f51ff5c330mr20788725ad.15.1797420912093;
        Wed, 16 Dec 2026 03:35:12 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:11 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:28 +0700
Subject: [PATCH 4/4] crypto: sun8i-ce - enable hmac(sha256) on H6/H616
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-hmac-v1-4-c8228105579b@gmail.com>
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
In-Reply-To: <20261216-hmac-v1-0-c8228105579b@gmail.com>
To: Corentin Labbe <clabbe.montjoie@gmail.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=6512;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=b9+DJTxCbyFkZJcWYoY4PP4c7pmIwffBHQuxT/b+4HQ=;
 b=8MxGBv85PUeQ/Z/5SbvXOHDBcVR9IG+RLEEfuykjsoIP7nT8l5U+fLbF/hv3vHNNkyp7DJCqk
 1uTodA54w1MD2Y1cywejhqXUdwlopTpplR8Tt/n7PZBCkcl4mqhhQ3b
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Add hardware-accelerated hmac(sha256) support for Allwinner H6/H616 Crypto
Engine.

The H6/H616 CE computes HMAC-SHA256 using the same hardware pipeline as
HMAC-SHA256.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c | 47 +++++++++++++++++++----
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 10 ++++-
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  5 ++-
 3 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 41d58982e03f..380a6a2deb34 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -39,7 +39,7 @@ static const struct ce_variant ce_h3_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -55,7 +55,7 @@ static const struct ce_variant ce_h5_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -71,7 +71,7 @@ static const struct ce_variant ce_h6_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1, CE_ALG_HMAC_SHA256,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -92,7 +92,7 @@ static const struct ce_variant ce_h616_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1, CE_ALG_HMAC_SHA256,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -115,7 +115,7 @@ static const struct ce_variant ce_a64_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -131,7 +131,7 @@ static const struct ce_variant ce_d1_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -149,7 +149,7 @@ static const struct ce_variant ce_r40_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -638,6 +638,39 @@ static struct sun8i_ce_alg_template ce_algs[] = {
 		.do_one_request = sun8i_ce_hash_run,
 	},
 },
+{	.type = CRYPTO_ALG_TYPE_AHASH,
+	.ce_algo_id = CE_ID_HASH_HMAC_SHA256,
+	.alg.hash.base = {
+		.init = sun8i_ce_hash_init,
+		.update = sun8i_ce_hash_update,
+		.final = sun8i_ce_hash_final,
+		.finup = sun8i_ce_hash_finup,
+		.digest = sun8i_ce_hash_digest,
+		.export = sun8i_ce_hash_export,
+		.import = sun8i_ce_hash_import,
+		.init_tfm = sun8i_ce_hash_init_tfm,
+		.exit_tfm = sun8i_ce_hash_exit_tfm,
+		.setkey = sun8i_ce_hmac_setkey,
+		.halg = {
+			.digestsize = SHA256_DIGEST_SIZE,
+			.statesize = sizeof(struct sha256_state),
+			.base = {
+				.cra_name = "hmac(sha256)",
+				.cra_driver_name = "hmac-sha256-sun8i-ce",
+				.cra_priority = 300,
+				.cra_flags = CRYPTO_ALG_TYPE_AHASH |
+					CRYPTO_ALG_ASYNC |
+					CRYPTO_ALG_NEED_FALLBACK,
+				.cra_blocksize = SHA256_BLOCK_SIZE,
+				.cra_ctxsize = sizeof(struct sun8i_ce_hash_tfm_ctx),
+				.cra_module = THIS_MODULE,
+			}
+		}
+	},
+	.alg.hash.op = {
+		.do_one_request = sun8i_ce_hash_run,
+	},
+},
 #endif
 };
 
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index af1444541088..e9737d7fb9b6 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -40,11 +40,19 @@ int sun8i_ce_hmac_setkey(struct crypto_ahash *tfm, const u8 *inkey,
 			unsigned int keylen)
 {
 	struct sun8i_ce_hash_tfm_ctx *tfmctx = crypto_ahash_ctx(tfm);
+	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
+	struct sun8i_ce_alg_template *algt;
 	unsigned int bs = crypto_ahash_blocksize(tfm);
 	unsigned int digestsize = crypto_ahash_digestsize(tfm);
 
+	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+
 	if (keylen > bs) {
-		sha1(inkey, keylen, tfmctx->key);
+		if (algt->ce_algo_id == CE_ID_HASH_HMAC_SHA1)
+			sha1(inkey, keylen, tfmctx->key);
+		else
+			sha256(inkey, keylen, tfmctx->key);
+
 		tfmctx->keylen = digestsize;
 	} else {
 		memcpy(tfmctx->key, inkey, keylen);
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index c438cdb6af71..b8311f24744b 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -58,6 +58,7 @@
 #define CE_ALG_SHA384           20
 #define CE_ALG_SHA512           21
 #define CE_ALG_HMAC_SHA1        22
+#define CE_ALG_HMAC_SHA256      23
 #define CE_ALG_TRNG		48
 #define CE_ALG_TRNG_V2		0x1c
 
@@ -76,7 +77,8 @@
 #define CE_ID_HASH_SHA384	4
 #define CE_ID_HASH_SHA512	5
 #define CE_ID_HASH_HMAC_SHA1	6
-#define CE_ID_HASH_MAX		7
+#define CE_ID_HASH_HMAC_SHA256	7
+#define CE_ID_HASH_MAX		8
 
 #define CE_ID_OP_ECB	0
 #define CE_ID_OP_CBC	1
@@ -384,6 +386,7 @@ static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_id)
 {
 	switch (ce_algo_id) {
 	case CE_ID_HASH_HMAC_SHA1:
+	case CE_ID_HASH_HMAC_SHA256:
 		return true;
 	default:
 		return false;

-- 
2.53.0

