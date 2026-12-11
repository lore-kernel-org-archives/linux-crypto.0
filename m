Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021804;
	b=Qja4iDKh4bKBWS45cCanSYZ9AX+pGXIio3MxCv7vfsufemkBFwhK/kxGIovYTwm3XMYf
	 oRG+mlI8by43+f18VMy5RlTZ9MsFH2diXcqG9Vq3HXuon5yHB0K5+vxgYxPUuqE7r/r8Q
	 /v/usrHhQf1OFImY+cvWSbTj9KrYcwluWJpLpaO3ZPTXSl4ds5HlEBoGeHrDdaKfsQ2s5
	 NfBsrsCkWThbj2tTFNI7aLeyQajc0YckG1czbjcb6ExME/s428Q62fgWZOIz5g1LkVM3I
	 ccSiizITEWmQgfrZaS8xRok6dNdaiKPDf2gmH+cdu3fVbWtJ2gVXF2QuwDn7uvq5dBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021804;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=RDEOWjS7yl0/JIP9TofW15oWlTckyMK9HsNOW76mtUM=;
	b=AXipv5yJ7yvUYFN13jdTdxFXl2y/N3GchTh5N1xb6nTrd3RZLqcCnwcdjSQlEHiB9YGs
	 QnFybR2IHZwXZa6e2PF+4VdfzXwiALhhM7UvCQcBTxI7u9SVewLlcSiV5WIGMJUE6Nb4k
	 BwNV5QUMM3cK6suAPVUyFE0hMqscZkaot7kO5nXg1xVX387VVgurdfcrbAKPruL8rrH2I
	 l3Gqblpok1Cx7RYCxrt7jO9hp8g4Z+rWIIWUXb14NYw6143x7LnRZy/+7mOyN/v+n49jT
	 dNdMwu/OIunFa2aOpTbwnwfv/zuxY+83Yn559OWEMtx4wVSXgcX4v6t1lEqN+MG16Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUx1glXB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D403A606A325
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 20:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUx1glXB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AA331F01562;
	Fri, 11 Dec 2026 20:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021804;
	bh=RDEOWjS7yl0/JIP9TofW15oWlTckyMK9HsNOW76mtUM=;
	h=From:Date:Subject:To:Cc;
	b=fUx1glXBXPsvrlZRRvzkZ8XrwJ5XPvyKo/iBfzQ8C5FLbLAgIh+A0J7Cj5gSQwI/D
	 byw5Loqtv1x58Jf1Z7R2dkAJSGaFBCTvoVWPAAslsEA1Z5nQW5s+dQcRlFCubghBBG
	 bcIgUd6Akj3fsztpLJ2hh5E67uCmI4rBdeqASoQV8YVsTc7EzOOJfRAnfMgW+aSVoU
	 GIbbpLSHNeQD7AE+nsCpyTqG6ZDDZKWcUEPQ8Qi7hINS3eRwkNsshMTXcAHPYurciN
	 d/sdZS9M2kuvWTGJ7Qh5LJVmQq6ewhJkcpt78MMLCeSV295FZ474XnlFE/8+ARThzL
	 W67ONZ/eectDw==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 21:43:21 +0100
Subject: [PATCH] crypto: stm32/cryp - Use software for AES-CTR carry on
 Ux500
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
Message-Id: <20261211-ux500-crypto-fixes-v1-1-d312198e5eef@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3JwQpAQBAG4FeZ/rOpnS3SvoocWIO5oF1E8u7Kd
 /0eZE2mGYEeJD0t27ogkBSEOHfLpGwDAsE7X4kX4eMqneOY7m1febRLM/djp1FEtB5KFIQt6R8
 I1LTv+wEFjM5vZAAAAA==
X-Change-ID: 20261211-ux500-crypto-fixes-bfaec111e8d5
To: Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.16.0

DB8500 returns the wrong ciphertext for stm32-ctr-aes self-test
vector 3.

The 496-byte request starts with the low counter word at 0xfffffffd.
After three blocks the driver fails to carry into the upper 96 bits.

Use the synchronous software implementation for Ux500 requests whose
low counter word wraps, including when only the returned IV needs the
carry. Allocate and key the fallback with the CTR transform and give
each request its own subrequest. All other requests use the existing
hardware path.

Verified with CONFIG_CRYPTO_SELFTESTS_FULL on Janice and by comparing
ciphertext and updated IVs across the carry boundary in both directions.

Fixes: 0b496efbd2d0 ("crypto: stm32/cryp - enable for use with Ux500")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
The patch authoring was aided with an LLM.
---
 drivers/crypto/stm32/Kconfig      |  2 ++
 drivers/crypto/stm32/stm32-cryp.c | 76 +++++++++++++++++++++++++++++++++------
 2 files changed, 68 insertions(+), 10 deletions(-)

diff --git a/drivers/crypto/stm32/Kconfig b/drivers/crypto/stm32/Kconfig
index d6dc848c82ee..5215945a1997 100644
--- a/drivers/crypto/stm32/Kconfig
+++ b/drivers/crypto/stm32/Kconfig
@@ -17,6 +17,8 @@ config CRYPTO_DEV_STM32_HASH
 config CRYPTO_DEV_STM32_CRYP
 	tristate "Support for STM32 cryp accelerators"
 	depends on ARCH_STM32 || ARCH_U8500
+	select CRYPTO_AES if ARCH_U8500
+	select CRYPTO_CTR if ARCH_U8500
 	select CRYPTO_HASH
 	select CRYPTO_ENGINE
 	select CRYPTO_LIB_DES
diff --git a/drivers/crypto/stm32/stm32-cryp.c b/drivers/crypto/stm32/stm32-cryp.c
index 3fc2db290b0f..f316eb9e8d27 100644
--- a/drivers/crypto/stm32/stm32-cryp.c
+++ b/drivers/crypto/stm32/stm32-cryp.c
@@ -27,6 +27,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
 #include <linux/string.h>
+#include <linux/unaligned.h>
 
 #define DRIVER_NAME             "stm32-cryp"
 
@@ -158,6 +159,7 @@ struct stm32_cryp_caps {
 	bool			linear_aes_key;
 	bool			kp_mode;
 	bool			iv_protection;
+	bool			broken_ctr_carry;
 	bool			swap_final;
 	bool			padding_wa;
 	u32			cr;
@@ -177,6 +179,7 @@ struct stm32_cryp_caps {
 };
 
 struct stm32_cryp_ctx {
+	struct crypto_sync_skcipher *ctr_fallback;
 	struct stm32_cryp       *cryp;
 	int                     keylen;
 	__be32                  key[AES_KEYSIZE_256 / sizeof(u32)];
@@ -1099,6 +1102,29 @@ static int stm32_cryp_init_tfm(struct crypto_skcipher *tfm)
 	return 0;
 }
 
+static int stm32_cryp_ctr_init(struct crypto_skcipher *tfm)
+{
+	struct stm32_cryp_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct stm32_cryp *cryp = stm32_cryp_find_dev(ctx);
+
+	if (!cryp)
+		return -ENODEV;
+
+	stm32_cryp_init_tfm(tfm);
+	if (!cryp->caps->broken_ctr_carry)
+		return 0;
+
+	ctx->ctr_fallback = crypto_alloc_sync_skcipher("ctr-aes-lib", 0, 0);
+	return PTR_ERR_OR_ZERO(ctx->ctr_fallback);
+}
+
+static void stm32_cryp_ctr_exit(struct crypto_skcipher *tfm)
+{
+	struct stm32_cryp_ctx *ctx = crypto_skcipher_ctx(tfm);
+
+	crypto_free_sync_skcipher(ctx->ctr_fallback);
+}
+
 static int stm32_cryp_aead_one_req(struct crypto_engine *engine, void *areq);
 
 static int stm32_cryp_aes_aead_init(struct crypto_aead *tfm)
@@ -1151,11 +1177,20 @@ static int stm32_cryp_setkey(struct crypto_skcipher *tfm, const u8 *key,
 static int stm32_cryp_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 				 unsigned int keylen)
 {
+	struct stm32_cryp_ctx *ctx = crypto_skcipher_ctx(tfm);
+	int err;
+
 	if (keylen != AES_KEYSIZE_128 && keylen != AES_KEYSIZE_192 &&
 	    keylen != AES_KEYSIZE_256)
 		return -EINVAL;
-	else
-		return stm32_cryp_setkey(tfm, key, keylen);
+
+	if (ctx->ctr_fallback) {
+		err = crypto_sync_skcipher_setkey(ctx->ctr_fallback, key, keylen);
+		if (err)
+			return err;
+	}
+
+	return stm32_cryp_setkey(tfm, key, keylen);
 }
 
 static int stm32_cryp_des_setkey(struct crypto_skcipher *tfm, const u8 *key,
@@ -1269,20 +1304,39 @@ static int stm32_cryp_aes_cbc_decrypt(struct skcipher_request *req)
 	return stm32_cryp_crypt(req, FLG_AES | FLG_CBC);
 }
 
-static int stm32_cryp_aes_ctr_encrypt(struct skcipher_request *req)
+static int stm32_cryp_aes_ctr_crypt(struct skcipher_request *req,
+				    unsigned long mode)
 {
-	if (req->cryptlen == 0)
+	struct stm32_cryp_ctx *ctx = crypto_skcipher_ctx(crypto_skcipher_reqtfm(req));
+	unsigned int blocks = DIV_ROUND_UP((u64)req->cryptlen, AES_BLOCK_SIZE);
+
+	if (!blocks)
 		return 0;
 
-	return stm32_cryp_crypt(req, FLG_AES | FLG_CTR | FLG_ENCRYPT);
+	/* Include the carry into the IV returned after the last block. */
+	if (ctx->ctr_fallback && blocks > U32_MAX - get_unaligned_be32(req->iv + 12)) {
+		SYNC_SKCIPHER_REQUEST_ON_STACK(subreq, ctx->ctr_fallback);
+		int err;
+
+		skcipher_request_set_sync_tfm(subreq, ctx->ctr_fallback);
+		skcipher_request_set_callback(subreq, req->base.flags, NULL, NULL);
+		skcipher_request_set_crypt(subreq, req->src, req->dst, req->cryptlen, req->iv);
+		err = crypto_skcipher_encrypt(subreq);
+		skcipher_request_zero(subreq);
+		return err;
+	}
+
+	return stm32_cryp_crypt(req, FLG_AES | FLG_CTR | mode);
 }
 
-static int stm32_cryp_aes_ctr_decrypt(struct skcipher_request *req)
+static int stm32_cryp_aes_ctr_encrypt(struct skcipher_request *req)
 {
-	if (req->cryptlen == 0)
-		return 0;
+	return stm32_cryp_aes_ctr_crypt(req, FLG_ENCRYPT);
+}
 
-	return stm32_cryp_crypt(req, FLG_AES | FLG_CTR);
+static int stm32_cryp_aes_ctr_decrypt(struct skcipher_request *req)
+{
+	return stm32_cryp_aes_ctr_crypt(req, 0);
 }
 
 static int stm32_cryp_aes_gcm_encrypt(struct aead_request *req)
@@ -2330,7 +2384,8 @@ static struct skcipher_engine_alg crypto_algs[] = {
 		.base.cra_alignmask	= 0,
 		.base.cra_module	= THIS_MODULE,
 
-		.init			= stm32_cryp_init_tfm,
+		.init			= stm32_cryp_ctr_init,
+		.exit			= stm32_cryp_ctr_exit,
 		.min_keysize		= AES_MIN_KEY_SIZE,
 		.max_keysize		= AES_MAX_KEY_SIZE,
 		.ivsize			= AES_BLOCK_SIZE,
@@ -2484,6 +2539,7 @@ static struct aead_engine_alg aead_algs[] = {
 };
 
 static const struct stm32_cryp_caps ux500_data = {
+	.broken_ctr_carry = true,
 	.aeads_support = false,
 	.linear_aes_key = true,
 	.kp_mode = false,

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261211-ux500-crypto-fixes-bfaec111e8d5

Best regards,
--  
Linus Walleij <linusw@kernel.org>

