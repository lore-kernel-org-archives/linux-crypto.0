Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420909;
	b=Ou5tP1wVqyU3sZssVJD90ex2ErOQPcMv9qs6O1TdmeN9Is/Nm+3O6nqH0y+7iUTM1rSS
	 Lh1FMjT4yGCpkaDIOEEt5oqe+/FYgn+yKUPrSH0ot2Yw16sR3jBf1V0BLzcT//AvYiwrq
	 SyPj0hkwgDpqj01w1rNrV0aX2lc9zHI11WrShTL44xd7VmaB0RYZ561xro5SDKtWmPuoY
	 N6/JH2p7+J+jQcL5fFNkURo3BQW3o1/tLogLij1ytJtXiBfeFN34IA1iu8eDiOOiO40jk
	 MZhR9h67Uf3jzm4TEo8YeV1JoIFjHEIpuol87htsGERGz3l4lmNQqHygtPXK9pptihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=261tVDbDhKIrlgSyBKpj7OTAVQq1Rn0HJo3MQd1UEUM=;
	b=jo9IXjKEsMlLAWce697hUlorptXo6IGAgLwFsdUCHIKkcznYrWLserTVon5kc0GvpsWE
	 kE0T6XlKehZhigE6rPCqwvLvNpv/fiq+ZeNCWs4x0KHJUEA/XWGEmsiB57iCBKHmtBIOP
	 tCApaf5WVayfg5fZeM3OAGaTp/YUXs+4XERw8dcjizTVnmhZ+ImobnbGOdFvqgtW0LbZ+
	 FlXlfeDo9iThPqApgw4rBHKBtzyOlXWtPA6T3WkVSJzVP34Y2Or7b/sa3LDMY3Av451qH
	 lP/RgVkgcboDNSKTRjVlFUHlTqFfVghFkqi7VtWv0FImhhTWxkSBzE2WTU0hMt6VtsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqoZRdwh;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB6E606A320
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 11:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB6E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqoZRdwh
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so948113a91.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 03:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420909; x=1798025709; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=261tVDbDhKIrlgSyBKpj7OTAVQq1Rn0HJo3MQd1UEUM=;
        b=kqoZRdwhYZBGfQIJgrSjUk6+Fx4cBkN+c/6vSw/P1ZpsbTCSiOlus5taeLl7qAhQ2i
         ZOcD2umnnbfeOjFyAmUxjDaezRzwDJYSaODriiDk/oDLeX62lGujZPcy0O7cV6aaVEs6
         EJusO6rKPpVTXzsS9kpt/7zVlbxcguCRt3mDsED/Rmm9BOXVQK8x8JQgjj17IlI4mZcs
         vvqohok7n/y4jWc+u1Eln1kMkbU6RQEp/dQ7gnO/QZZ5B4Pg3f0mWzvN2IPIq+gdzTrc
         tYzCxJ07z0Yj3bCpgeTV3whxRBfg8cBQpuVQepBm/mGDIfaVpUoX74DubIZh5g2btrJS
         q72Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420909; x=1798025709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=261tVDbDhKIrlgSyBKpj7OTAVQq1Rn0HJo3MQd1UEUM=;
        b=dd4BFKUIe2z5Le7WCQJLIzg/EZFk4Aw01CwtGN478mmVkciOKb0g9Z2tsxCHGM4pXI
         xHXIg97JuEEn6MMJvs3fb0AoDAD7AkAlCCHPSOs7w4qjeb1IeyhPTOajUwxrdQMy8dpz
         wybMIiVdqxvGnZTN+h0zsbUF7uIyStHsXHxByOqUrE6qSgNs6IdzX6GhD+4WdlyBhHsO
         RG/fJk30WwLtsQjxLopBb4PE/ao7feof6XknrZKAxEEGCVBAw4XjZJHaVe+nz09ihE8p
         5QlzpKImZdQ+/Q5iyI3aq4Lh/iVVj8zk6dUXNT2j2asFndm7622GTq1j71m6x/XvpJIE
         Ohtw==
X-Gm-Message-State: AB4q+uFiRDrGzsJu+K6c2MSYT23XwApgtJSAfmcqMsHkDBYWSD+Cqnny
	7Uy/WF8BFF2HBg9W64MrOy0c1D+GCw97oRbjNA7JnnS4AftUfje7JHr3
X-Gm-Gg: AZFdTZcwm9v/Xm1LKijPysvuzKSh+tOiYRSxkHQZIg5xe7k0qakPD3I+m8a9iMLFnIf
	VTGLVnOzZtzz0xzhQ5LW88rdIdUCVlm1nEfvHnxcodxmfme1Nlib+0LkEZ+LWgLYrApZup8XVUz
	IangzUSkS68jX2wNoBOxZ71dvvi1qCDPj1lswQ8laJw9UqN0nQzbZVGGo82U+JVwhKPO7qgfHFu
	ePHwS7E8Zf2elU3KHaAIhLf7tg0XdzxP2NqPkgp54HEhvvhKQ/R43dRWtIxh45BxmndBntyar+z
	kh5LApJ943QOvY7B50hjBaCS7CJSjjG8rmdsg4OB4Uu9JazXv92DSf+X4EUiGTzu7H7ZvMcdDbe
	s/XSGVZIOu7OaIadCX2DZjhJGZUQFWMSX5Dh1fqlFG+OQIz4PHlCGvvX12/YFnCFccUyj6DqTLF
	0nv0IP+0QaeHQamhWPWnkFtHJ+MXJtcEJsXc28lJmeCDaQxuoolxmqvbnhG0u7RanQ+giU4MhFX
	htnT14LmIf/SFTuhWKXcXlbO1fn2N9cFEYkwPRo4TVgBPiYfuHTKvLxFxUMKOwS9BgRk9ax71TM
	zu2ld21N3qVveMHZFn9FVxgcAHFhUgqfvEybr64n2IhEUKnFSW8KGvuBMBNkodlenNfGPhivb8g
	x
X-Received: by 2002:a17:90b:3b42:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b94c97ae6cmr1693015a91.46.1797420908377;
        Wed, 16 Dec 2026 03:35:08 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:07 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:27 +0700
Subject: [PATCH 3/4] crypto: sun8i-ce - enable hmac(sha1) on H6/H616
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
Message-Id: <20261216-hmac-v1-3-c8228105579b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=17686;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=iqK5gh9B9GQlKg/bcuvym6kDNGV8reOuAM+33tCDc4Y=;
 b=foQ+C+TTSbsj+6qhSb0zEB1utw778o4PH1H7VAnSABkzLf/SwI0rhIq/sGH9vtdlAv9mMtuuC
 RTm5iQ95+dbCR7AzzZ5cFT7DxsY6b+zeMnlNEg1odlznGyRk1YDjvJO
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Add hardware-accelerated hmac(sha1) support for Allwinner H6/H616 Crypto
Engine.

The H6/H616 CE computes the HMAC-SHA1 using the hardware pipeline:

	SHA1(key || SHA1(data))

where:
  - key is the block sized key, hashed with sha1 if longer than block size
    or padded with zero if shorter. The hardware does the outer 0x5C XOR
    internally, so the block sized key is passed directly via t_ctr.
  - data = ipad || msg, where ipad is the block sized key XOR with 0x36.

With hardware padding enabled, the trailing SG is no longer reserved for
padding, allowing ipad to be placed in sg[0] and the data in sg[1] to
sg[7].

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  57 +++++++++--
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 115 +++++++++++++++++++---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      |  32 +++++-
 3 files changed, 184 insertions(+), 20 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 4228f0f4197d..41d58982e03f 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -39,7 +39,7 @@ static const struct ce_variant ce_h3_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -55,7 +55,7 @@ static const struct ce_variant ce_h5_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -71,7 +71,7 @@ static const struct ce_variant ce_h6_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -92,7 +92,7 @@ static const struct ce_variant ce_h616_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ALG_HMAC_SHA1,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -115,7 +115,7 @@ static const struct ce_variant ce_a64_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -131,7 +131,7 @@ static const struct ce_variant ce_d1_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ALG_SHA384, CE_ALG_SHA512
+		CE_ALG_SHA384, CE_ALG_SHA512, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -149,7 +149,7 @@ static const struct ce_variant ce_r40_variant = {
 	.alg_cipher = { CE_ALG_AES, CE_ALG_DES, CE_ALG_3DES,
 	},
 	.alg_hash = { CE_ALG_MD5, CE_ALG_SHA1, CE_ALG_SHA224, CE_ALG_SHA256,
-		CE_ID_NOTSUPP, CE_ID_NOTSUPP
+		CE_ID_NOTSUPP, CE_ID_NOTSUPP, CE_ID_NOTSUPP,
 	},
 	.op_mode = { CE_OP_ECB, CE_OP_CBC
 	},
@@ -605,6 +605,39 @@ static struct sun8i_ce_alg_template ce_algs[] = {
 		.do_one_request = sun8i_ce_hash_run,
 	},
 },
+{	.type = CRYPTO_ALG_TYPE_AHASH,
+	.ce_algo_id = CE_ID_HASH_HMAC_SHA1,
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
+			.digestsize = SHA1_DIGEST_SIZE,
+			.statesize = sizeof(struct sha1_state),
+			.base = {
+				.cra_name = "hmac(sha1)",
+				.cra_driver_name = "hmac-sha1-sun8i-ce",
+				.cra_priority = 300,
+				.cra_flags = CRYPTO_ALG_TYPE_AHASH |
+					CRYPTO_ALG_ASYNC |
+					CRYPTO_ALG_NEED_FALLBACK,
+				.cra_blocksize = SHA1_BLOCK_SIZE,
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
 
@@ -885,6 +918,16 @@ static int sun8i_ce_register_algs(struct sun8i_ce_dev *ce)
 				ce_algs[i].ce = NULL;
 				break;
 			}
+
+			if (sun8i_ce_hash_is_hmac(id) && ce->variant->esr == ESR_H6
+					&& !ce->variant->hash_hardware_padding) {
+				dev_info(ce->dev,
+					 "DEBUG: Software padding of %s on H6/H616 not supported\n",
+					 ce_algs[i].alg.hash.base.halg.base.cra_name);
+				ce_algs[i].ce = NULL;
+				break;
+			}
+
 			dev_info(ce->dev, "Register %s\n",
 				 ce_algs[i].alg.hash.base.halg.base.cra_name);
 			err = crypto_engine_register_ahash(&ce_algs[i].alg.hash);
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index e7f8cbbd6d86..af1444541088 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -10,6 +10,7 @@
  * You could find the datasheet in Documentation/arch/arm/sunxi.rst
  */
 
+#include <crypto/hmac.h>
 #include <crypto/internal/hash.h>
 #include <crypto/md5.h>
 #include <crypto/sha1.h>
@@ -35,6 +36,31 @@ static void sun8i_ce_hash_stat_fb_inc(struct crypto_ahash *tfm)
 	}
 }
 
+int sun8i_ce_hmac_setkey(struct crypto_ahash *tfm, const u8 *inkey,
+			unsigned int keylen)
+{
+	struct sun8i_ce_hash_tfm_ctx *tfmctx = crypto_ahash_ctx(tfm);
+	unsigned int bs = crypto_ahash_blocksize(tfm);
+	unsigned int digestsize = crypto_ahash_digestsize(tfm);
+
+	if (keylen > bs) {
+		sha1(inkey, keylen, tfmctx->key);
+		tfmctx->keylen = digestsize;
+	} else {
+		memcpy(tfmctx->key, inkey, keylen);
+		tfmctx->keylen = keylen;
+	}
+
+	memset(tfmctx->key + tfmctx->keylen, 0, bs - tfmctx->keylen);
+	memcpy(tfmctx->ipad, tfmctx->key, bs);
+	tfmctx->keylen = bs;
+
+	for (int i = 0; i < bs; i++)
+		tfmctx->ipad[i] ^= HMAC_IPAD_VALUE;
+
+	return crypto_ahash_setkey(tfmctx->fallback_tfm, inkey, keylen);
+}
+
 int sun8i_ce_hash_init_tfm(struct crypto_ahash *tfm)
 {
 	struct sun8i_ce_hash_tfm_ctx *op = crypto_ahash_ctx(tfm);
@@ -79,6 +105,8 @@ void sun8i_ce_hash_exit_tfm(struct crypto_ahash *tfm)
 {
 	struct sun8i_ce_hash_tfm_ctx *tfmctx = crypto_ahash_ctx(tfm);
 
+	memzero_explicit(tfmctx->ipad, tfmctx->keylen);
+	memzero_explicit(tfmctx->key, tfmctx->keylen);
 	crypto_free_ahash(tfmctx->fallback_tfm);
 	pm_runtime_put_sync_suspend(tfmctx->ce->dev);
 }
@@ -201,10 +229,12 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
 	struct sun8i_ce_alg_template *algt;
 	struct scatterlist *sg;
+	bool hmac;
 	int max_sg;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
-	max_sg = MAX_SG - !algt->ce->variant->hash_hardware_padding;
+	hmac = sun8i_ce_hash_is_hmac(algt->ce_algo_id);
+	max_sg = MAX_SG - !algt->ce->variant->hash_hardware_padding - hmac;
 
 	if (areq->nbytes == 0) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
@@ -212,7 +242,9 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 
 		return true;
 	}
-	/* Without hardware padding we need to reserve one SG for padding */
+	/* Without hardware padding we need to reserve one or two SG for
+	 * padding and/or HMAC ipad key
+	 */
 	if (sg_nents_for_len(areq->src, areq->nbytes) > max_sg) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
 			algt->stat_fb_maxsg++;
@@ -319,6 +351,7 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(areq);
 	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
+	struct sun8i_ce_hash_tfm_ctx *tfmctx = crypto_ahash_ctx(tfm);
 	struct sun8i_ce_hash_reqctx *rctx = ahash_request_ctx_dma(areq);
 	struct sun8i_ce_alg_template *algt;
 	struct sun8i_ce_dev *ce;
@@ -333,6 +366,7 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	u64 bs;
 	int digestsize;
 	bool hardware_padding;
+	bool hmac;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
 	ce = algt->ce;
@@ -348,6 +382,7 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	total_length = rctx->total_length;
 
 	hardware_padding = ce->variant->hash_hardware_padding;
+	hmac = sun8i_ce_hash_is_hmac(algt->ce_algo_id);
 
 	if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
 		algt->stat_req++;
@@ -378,9 +413,9 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 
 	len = areq->nbytes;
 	for_each_sg(areq->src, sg, nr_sgs, i) {
-		cet->t_src[i].addr = desc_addr_val_le32(ce, sg_dma_address(sg));
+		cet->t_src[i + hmac].addr = desc_addr_val_le32(ce, sg_dma_address(sg));
 		todo = min(len, sg_dma_len(sg));
-		cet->t_src[i].len = cpu_to_le32(todo / 4);
+		cet->t_src[i + hmac].len = cpu_to_le32(todo / 4);
 		len -= todo;
 	}
 	if (len > 0) {
@@ -403,6 +438,34 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	byte_count = areq->nbytes;
 	j = 0;
 
+	if (hmac) {
+		memcpy(rctx->ipad, tfmctx->ipad, bs);
+		memcpy(rctx->key, tfmctx->key, bs);
+
+		rctx->ipad_len = bs;
+		rctx->addr_ipad = dma_map_single(ce->dev, rctx->ipad, rctx->ipad_len,
+						DMA_TO_DEVICE);
+		cet->t_src[0].addr = desc_addr_val_le32(ce, rctx->addr_ipad);
+		cet->t_src[0].len = cpu_to_le32(rctx->ipad_len / 4);
+		if (dma_mapping_error(ce->dev, rctx->addr_ipad)) {
+			dev_err(ce->dev, "DMA error on ipad\n");
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
+
+		byte_count += rctx->ipad_len;
+
+		rctx->key_len = bs;
+		rctx->addr_key = dma_map_single(ce->dev, rctx->key, rctx->key_len,
+						DMA_TO_DEVICE);
+		cet->t_ctr = desc_addr_val_le32(ce, rctx->addr_key);
+		if (dma_mapping_error(ce->dev, rctx->addr_key)) {
+			dev_err(ce->dev, "DMA error on key\n");
+			err = -EINVAL;
+			goto err_unmap_ipad;
+		}
+	}
+
 	if (hardware_padding) {
 		total_length[0] = cpu_to_le64(byte_count << 3);
 		total_length[1] = 0;
@@ -414,7 +477,7 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 		if (dma_mapping_error(ce->dev, rctx->addr_total_length)) {
 			dev_err(ce->dev, "DMA map total length\n");
 			err = -EINVAL;
-			goto err_unmap_result;
+			goto err_unmap_key;
 		}
 		cet->t_key = desc_addr_val_le32(ce, rctx->addr_total_length);
 	} else {
@@ -425,6 +488,7 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 		case CE_ID_HASH_SHA1:
 		case CE_ID_HASH_SHA224:
 		case CE_ID_HASH_SHA256:
+		case CE_ID_HASH_HMAC_SHA1:
 			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
 			break;
 		case CE_ID_HASH_SHA384:
@@ -434,32 +498,45 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 		}
 		if (!j) {
 			err = -EINVAL;
-			goto err_unmap_result;
+			goto err_unmap_key;
 		}
 
 		rctx->pad_len = j * 4;
 		rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
 						DMA_TO_DEVICE);
-		cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
-		cet->t_src[i].len = cpu_to_le32(j);
+		cet->t_src[i + hmac].addr = desc_addr_val_le32(ce, rctx->addr_pad);
+		cet->t_src[i + hmac].len = cpu_to_le32(j);
 		if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
 			dev_err(ce->dev, "DMA error on padding SG\n");
 			err = -EINVAL;
-			goto err_unmap_result;
+			goto err_unmap_key;
 		}
 	}
 
 	if (ce->variant->hash_t_dlen_in_bits)
-		cet->t_dlen = cpu_to_le32((areq->nbytes + j * 4) * 8);
+		cet->t_dlen = cpu_to_le32((byte_count + j * 4) * 8);
 	else
-		cet->t_dlen = cpu_to_le32(areq->nbytes / 4 + j);
+		cet->t_dlen = cpu_to_le32(byte_count / 4 + j);
 
 	return 0;
 
+err_unmap_key:
+	if (hmac) {
+		dma_unmap_single(ce->dev, rctx->addr_key, rctx->key_len,
+			DMA_TO_DEVICE);
+		memzero_explicit(rctx->key, rctx->key_len);
+	}
+
+err_unmap_ipad:
+	if (hmac) {
+		dma_unmap_single(ce->dev, rctx->addr_ipad, rctx->ipad_len,
+			DMA_TO_DEVICE);
+		memzero_explicit(rctx->ipad, rctx->ipad_len);
+	}
+
 err_unmap_result:
 	dma_unmap_single(ce->dev, rctx->addr_res, rctx->result_len,
 			 DMA_FROM_DEVICE);
-
 err_unmap_src:
 	dma_unmap_sg(ce->dev, areq->src, rctx->nr_sgs, DMA_TO_DEVICE);
 
@@ -474,6 +551,20 @@ static void sun8i_ce_hash_unprepare(struct ahash_request *areq,
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(areq);
 	struct sun8i_ce_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	struct sun8i_ce_dev *ce = ctx->ce;
+	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
+	struct sun8i_ce_alg_template *algt;
+
+	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+
+	if (sun8i_ce_hash_is_hmac(algt->ce_algo_id)) {
+		dma_unmap_single(ce->dev, rctx->addr_key, rctx->key_len,
+			DMA_TO_DEVICE);
+		memzero_explicit(rctx->key, rctx->key_len);
+
+		dma_unmap_single(ce->dev, rctx->addr_ipad, rctx->ipad_len,
+			DMA_TO_DEVICE);
+		memzero_explicit(rctx->ipad, rctx->ipad_len);
+	}
 
 	if (ce->variant->hash_hardware_padding)
 		dma_unmap_single(ce->dev, rctx->addr_total_length, rctx->total_length_len,
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 349d0736e0e3..c438cdb6af71 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -57,6 +57,7 @@
 #define CE_ALG_SHA256           19
 #define CE_ALG_SHA384           20
 #define CE_ALG_SHA512           21
+#define CE_ALG_HMAC_SHA1        22
 #define CE_ALG_TRNG		48
 #define CE_ALG_TRNG_V2		0x1c
 
@@ -74,7 +75,8 @@
 #define CE_ID_HASH_SHA256	3
 #define CE_ID_HASH_SHA384	4
 #define CE_ID_HASH_SHA512	5
-#define CE_ID_HASH_MAX		6
+#define CE_ID_HASH_HMAC_SHA1	6
+#define CE_ID_HASH_MAX		7
 
 #define CE_ID_OP_ECB	0
 #define CE_ID_OP_CBC	1
@@ -287,10 +289,16 @@ struct sun8i_cipher_tfm_ctx {
 
 /*
  * struct sun8i_ce_hash_tfm_ctx - context for an ahash TFM
+ * @ipad:		inner padded key for HMAC
+ * @key:		block sized key for HMAC
+ * @keylen:		len of the key
  * @ce:			pointer to the private data of driver handling this TFM
  * @fallback_tfm:	pointer to the fallback TFM
  */
 struct sun8i_ce_hash_tfm_ctx {
+	u8 ipad[SHA256_BLOCK_SIZE];
+	u8 key[SHA256_BLOCK_SIZE];
+	unsigned int keylen;
 	struct sun8i_ce_dev *ce;
 	struct crypto_ahash *fallback_tfm;
 };
@@ -303,9 +311,13 @@ struct sun8i_ce_hash_tfm_ctx {
  * @result_len: result length in bytes
  * @pad_len: padding length in bytes
  * @total_length_len: total length buffer size in bytes (8 or 16)
+ * @ipad_len: inner padded key buffer size in bytes
+ * @key_len: block sized key buffer size in bytes
  * @addr_res: DMA address of the result buffer, returned by dma_map_single()
  * @addr_pad: DMA address of the padding buffer, returned by dma_map_single()
  * @addr_total_length: DMA address of the total length buffer, returned by dma_map_single()
+ * @addr_ipad: DMA address of the ipad buffer, returned by dma_map_single()
+ * @addr_key: DMA address of the key buffer, returned by dma_map_single()
  * @result: per-request result buffer
  * @pad: per-request padding buffer (up to 2 blocks)
  * @total_length: per-request message bit-length buffer for hardware padding
@@ -316,14 +328,20 @@ struct sun8i_ce_hash_reqctx {
 	size_t result_len;
 	size_t pad_len;
 	size_t total_length_len;
+	size_t ipad_len;
+	size_t key_len;
 	dma_addr_t addr_res;
 	dma_addr_t addr_pad;
 	dma_addr_t addr_total_length;
+	dma_addr_t addr_ipad;
+	dma_addr_t addr_key;
 	u8 result[CE_MAX_HASH_DIGEST_SIZE] __aligned(CRYPTO_DMA_ALIGN);
 	union {
 		u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
 		__le64 total_length[2];
 	} __aligned(CRYPTO_DMA_ALIGN);
+	u8 ipad[SHA256_BLOCK_SIZE] __aligned(CRYPTO_DMA_ALIGN);
+	u8 key[SHA256_BLOCK_SIZE] __aligned(CRYPTO_DMA_ALIGN);
 	struct ahash_request fallback_req; // keep at the end
 };
 
@@ -362,6 +380,16 @@ struct sun8i_ce_alg_template {
 	char fbname[CRYPTO_MAX_ALG_NAME];
 };
 
+static inline bool sun8i_ce_hash_is_hmac(u32 ce_algo_id)
+{
+	switch (ce_algo_id) {
+	case CE_ID_HASH_HMAC_SHA1:
+		return true;
+	default:
+		return false;
+	}
+}
+
 int sun8i_ce_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 			unsigned int keylen);
 int sun8i_ce_des3_setkey(struct crypto_skcipher *tfm, const u8 *key,
@@ -386,6 +414,8 @@ int sun8i_ce_hash_update(struct ahash_request *areq);
 int sun8i_ce_hash_finup(struct ahash_request *areq);
 int sun8i_ce_hash_digest(struct ahash_request *areq);
 int sun8i_ce_hash_run(struct crypto_engine *engine, void *breq);
+int sun8i_ce_hmac_setkey(struct crypto_ahash *tfm, const u8 *key,
+			unsigned int keylen);
 
 int sun8i_ce_hwrng_register(struct sun8i_ce_dev *ce);
 void sun8i_ce_hwrng_unregister(struct sun8i_ce_dev *ce);

-- 
2.53.0

