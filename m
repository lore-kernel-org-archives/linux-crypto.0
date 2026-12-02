Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206270;
	b=ApKy9LduMNcIVmjGdNxyGJ90NUGYjW3QxzT6tMtcDOWdlxOVwMLqTTem6p+UGz6FAqIZ
	 LunCT58l8t65aV0k07thV1FVmeYsfRgs0ogZ4oBB5h7iOZgCtble4V5QaUL8AV9EOqUaF
	 DIwF8vVMBqpN+KIJKjqxWQUj2Wb4iXrEK+zT5jGrWkJEdWbjcLnJJklurrs2bQO9yjw7T
	 6SjtBRqGXiQMG+6r2LAVjwV1NVe2vtn0G4JSogU3qW1JcbakYOT1SynF57mTsL4Depfl1
	 XMDKXcTLimAjoT9MoR3/Hta4w1VsCWt58OkSRC0cdygV4Ed4zdDTnr4cnPwBkd0RA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
	b=JES2ddLxn0Kyj0sX8omHRzpBh3g9dMTwTm4XsCi+K+bg+yEyxnbIqbjPAGe1f71bQfdC
	 9PY6nQy3dL9Qji7ODS/9K9dY6U0fijW2NkJMKfb9W2DbLVqOwfV1/6uc4GyWlh3gsqdyR
	 Qy9qexOEdI9SVhA0JMPoIoHi0lKzhvHN+h54IM2DZl84F9/BzLAXWtbPdCh4f55eD+s+D
	 nrz8JzaFBuURxSXwGWyggVib2hF3wXHvG+bAbJvyoOhWqC/F0jpR9cOUAAHHhJn8mJh4s
	 EZtQkxYAfcraq4EpyQDsthdGgEXQ8U5i8SyVxbgLMfsUo90SBZLHEruYxj0OqTuyUkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKMr0b88;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA5160A5BC2
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA5160A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKMr0b88
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10695200f8f.1
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206268; x=1796811068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
        b=XKMr0b88DgS+8Ku9kDUWTsCASzEqCBmFNpXY7Yn5OVRtGLAz83KSuwFpWT1Or55HLg
         uC6mI1xsFBxPClWp9JqQoKEyHz8OrURAbti58NpaZyWwBoMOrdCT6q6uOlMvBaiNoc4j
         5f2g9+pnDbWbHgFp7IpnbZ/d9VlJO9aAMydaPw5/x/6U7Y96nmUlgQ9mxiAvHVPjyg5v
         xuk+8M3nogj/OvpyfjqRHA7xLevnoS8ukIB4BNbsFdBQWBgWBvSSAuAx2w2XWhwfufgo
         VcRHQDpeKQCFmZ6xdIvCNGcII05UuXYHAgh30MatIflegbOjyQF0hNXSp1yrIqYQbt98
         NC7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206268; x=1796811068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
        b=cb5wA0on9OsilDpCwqb54A4qCEc0lHNbVOUNx2yjo9t7TQ6/8TtSDmAC2drmGYV0/+
         lUU71GhOmcHS9ga9odPqBO6Re8u1obnYmdO4NRflG28QQeta/H3AXF8C1ygRe5BQUjjy
         Zj8efLRIE4tGf6hY7v3oCTdWgYs/CXHH6/XqAA0/xhc3z2iA+S7gkhgYJNL59FT/1knn
         a5RgMLXSZtTJaOy8kjD8pGuqoSnGYkzLGynISGpdF3FFl2e89QTtjbk8fb1knwsGFI13
         olB6VwZwUYt8HHSFy/QWSKyn6d7jjkuURPQddSb/K6VjaI9JK57SsiFBTZQLg4NazQnC
         vWHg==
X-Gm-Message-State: APuU4Z+nRK2L2ldLCo4S7yO6muqx2Pc9WgCE4WND++TyPYu6fbVDJGnG
	vnsN5gX+NpKcjibMt76znOExcVMsXxvV/5buZgOTsZLodoacE/h5jhUW
X-Gm-Gg: AZFdTZc9lmdDQphUCtN/9NHTCE4Qy3V5CCXZSTzO9f9pEoxxW/y2oW14AjBbnHBTNyP
	1SaN4J6GFhImcNq6X90l/7h5LTNSsdoybpaN5daytjAZVPOh3nY0/nI0gtv2y4jrBtZ3BWZd0PM
	cQKJ8pFP2CsAnvB9XIXNdk/HCJLN5z6DBZt6pX9sTHOSaG5Q3zL6rQyYfSpXHnFAg3fgPAtmC14
	1eJ3zBCVq9qCGPWcpD+Jdyi/pCx/nSbmXTaLwHSEc5I+BEzj1/mMHK93l8AYkvHGjQmaCmkfccE
	fmPe5TijXgZz0OXnXcihZuOrtRnuBGR4sDMdXcgeGcMNIE2amCWv22mqkwdmamT3vpH7VVZq4y6
	zyzXLiMSCcHlDFonNVA6zqIrYTRm7aosUgHvbbayH9bgD9Is1Of6eGFzuIINWon9hu3V07Zjn8O
	MAAfVC11tEocQbdB4NssaBJFCaXbL7BXCxRnBqyN4C6XZFAK8eFj1xf07jAyAO2tN6PCwr59P+D
	1TzH/vcRPIDes6/HL2JpvtVS6ju+dEamTQXECDwT4EfCxmCWtau2Vy7qfHslrCTrpFScXmcmRjH
	MTKrMN4fGa9feJztyYJIrSYx73+Zd+x4egkDUnGXwFMwBA==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr826355085e9.35.1796206268157;
        Wed, 02 Dec 2026 02:11:08 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:07 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 34/35] crypto: amlogic: keep the cipher key/IV buffer per request
Date: Wed,  2 Dec 2026 11:10:35 +0100
Message-ID: <20261202101036.116145-14-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

struct meson_cipher_tfm_ctx is shared by all requests of a transform, but
requests are dispatched round-robin across the independent flow engines,
so two requests on the same transform can run concurrently on different
crypto_engine threads and race on op->keyiv (the CBC IV is rewritten for
every request).

Move the DMA-mapped key/IV buffer into the per-request context and use the
DMA-aligned request context accessors so concurrent requests no longer
share it.  The per-tfm key is still kept in meson_cipher_tfm_ctx and
copied into the request buffer.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 20 +++++++++++---------
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 ++
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index e3a0b75c7daf..3264264514f5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -64,7 +64,7 @@ static int meson_cipher_do_fallback(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	int err;
 #ifdef CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -145,7 +145,7 @@ static void meson_unmap_scatterlist(struct skcipher_request *areq, struct meson_
 
 static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
 	struct meson_alg_template *algt = container_of(alg,
@@ -161,7 +161,7 @@ static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 		return;
 
 	if (blockmode == DESC_OPMODE_CBC) {
-		memcpy(op->keyiv + AES_MAX_KEY_SIZE, ctx->areq->iv, ivsize);
+		memcpy(rctx->keyiv + AES_MAX_KEY_SIZE, ctx->areq->iv, ivsize);
 		dma_sync_single_for_device(mc->dev, ctx->keyiv.addr,
 					   ctx->keyiv.len, DMA_TO_DEVICE);
 	}
@@ -185,7 +185,7 @@ static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 
 static bool meson_setup_data_descs(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -228,7 +228,7 @@ static bool meson_setup_data_descs(struct cipher_ctx *ctx)
 
 static int meson_kick_hardware(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -301,7 +301,7 @@ static int meson_cipher(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct meson_dev *mc = op->mc;
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
 	struct meson_alg_template *algt;
@@ -336,7 +336,9 @@ static int meson_cipher(struct skcipher_request *areq)
 	if (algt->blockmode == DESC_OPMODE_CBC)
 		ctx.keyiv.len = AES_MAX_KEY_SIZE + ivsize;
 
-	ctx.keyiv.addr = dma_map_single(mc->dev, op->keyiv, ctx.keyiv.len,
+	memcpy(rctx->keyiv, op->keyiv, AES_MAX_KEY_SIZE);
+
+	ctx.keyiv.addr = dma_map_single(mc->dev, rctx->keyiv, ctx.keyiv.len,
 					DMA_TO_DEVICE);
 	err = dma_mapping_error(mc->dev, ctx.keyiv.addr);
 	if (err) {
@@ -395,7 +397,7 @@ static int meson_skdecrypt(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct crypto_engine *engine;
 	int e;
 
@@ -413,7 +415,7 @@ static int meson_skencrypt(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct crypto_engine *engine;
 	int e;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e76576f05271..2a298763b99b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -125,10 +125,12 @@ struct meson_dev {
 
 /*
  * struct meson_cipher_req_ctx - context for a skcipher request
+ * @keyiv:	per-request key/IV buffer (DMA-mapped)
  * @op_dir:	direction (encrypt vs decrypt) for this request
  * @flow:	the flow to use for this request
  */
 struct meson_cipher_req_ctx {
+	u8 keyiv[AES_MAX_KEY_SIZE + AES_BLOCK_SIZE];
 	u32 op_dir;
 	int flow;
 	struct skcipher_request fallback_req;	// keep at the end
-- 
2.47.3

