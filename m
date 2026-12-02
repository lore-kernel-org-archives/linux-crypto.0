Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206263;
	b=B7fVupyjxaZbBSOM0F1/SQnaifX0ZiyJ7ry4F7rkwVQosFD/fDU8KdjEfpfOQ8Uk37wq
	 aBD7U40IwnyXdySpHwbI/EJ1aMsSN6jdO6AhddeSIWIpb47bq9DpkFUdGrlP3rCdK634o
	 ndUtZ/gUKnINAyT5pGQ3PcWbdd9gMOr9vUfZXOVxBkw6PtEKiT1NO3pSGZXZrFteEpfD8
	 +YUl2B6yzMCw5pD56sv0bDAheNbhWh5lOWI6rwMf8Lv+yHuoou0eg+NDf3t6moPZ0dDtT
	 L4PVsLETnk2eGeqQcUxNcw3zjxa5/ix8EouAyv3sthRUBLjjGnanFX5MElJbHOsMNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=;
	b=l+K26obCH5eGuDrDdYNHtP/5EfIbH5sIjgh5pk2v4adk2/72iyu/T3uSrCLmgnaOB/bx
	 t/NP3KWzpFtJ3eCHDcYfwJ7hYxW9TUpXva5xWY/IgP0deoaEGmST4rcV74FS3IUm/onNA
	 GypD9KtXURe9Kxdi+Nxejrm1k9A0Q3LmI/j3ZRYjz1guwhGfrThOmjCvgJcXF2zG5v7p5
	 0BZbT9hF+oRvNKQ0yfvJ5LwXeYjF4PG7vbHyjuBTFFE/qPGsRGuVqurF6CA7XG8mI4Rgm
	 E/EtAJhi91rdjGnbp/sZO+Hj6Y9wvVT4Dn8CHD8p2GPzUHPZXoYDWBDBhWE8eZEw6LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReUoMJFg;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BA660A2635
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BA660A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReUoMJFg
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb606491faso66058965e9.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206261; x=1796811061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=;
        b=ReUoMJFgbELuDSOZSITytuoUnyMsVVPx8gSw05VkRX5PBKNatN7P+hdMeb8v75cRoO
         PQI0FGLZDT2O8RUm4j2KcFevefEa9bhfsBBS78qw3bEKFX/e7lB3sFfIaMzMQFGdzh2O
         rqh4DhWp0bQgbT6gXZuTYYI5Bq9CI9KURXrBVWMUMPwgIPLaXJTZjsjYt3iZieri0E2t
         3UZx9fe5IyvUS2fdaQaOFMys5EDyOB5Ye1ml963ETlyhOHHMeI9ddNPN/rtmBanx7Sdw
         2mdmnFPM8bYo7Ak56vzmkgV9KtR+C9QG/sgnMv42aqES4hxN8Ydln7F7qXvDiA8kvLRS
         7sGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206261; x=1796811061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=;
        b=hLG4b71rOQnrArkvPsqRSS9czlmbb9I/ENRS1u6jePP8rbGC6a8FORTQQdQPQXFyh6
         OAPa32NaTJFKYYB/7NkdVO992XqIRyqNdMNFnPpEzsQzNQdmblySqqqpSIvtTlIQXbXH
         wSI6lTPhE9rt3cPeVbjvcI2JcF7IN8D4BtT5CPRS0D3gL+vgiiP9D7BNXHIx8f/qGGj6
         cEcX3+0zbcW2KRyZdYFo/8ZEo0r6j7nhAwSmXaQfAAjJzPNeen1SILqkwwUUT+aZ4DKG
         rpOlqr484okjINbyxr2c+ZOl09NtoamOaWYQ/T88NrToFl/SfzMmISUFqIQtCGJS4KV1
         W7JQ==
X-Gm-Message-State: APuU4Z/g61oEmfkYj8PFXlHAXdaxBq/md5/IrjVwdDb26NLIBx/AXg3G
	16kxLWaNPiCSQLhvxR2S6BVm/Je6oTbuB4+l+NUmThI4fNp63T8todM9RcqIdIKa0Bc=
X-Gm-Gg: AZFdTZfyDFAZNOnoK9sVSvYaTm4HkJv/xPtCN27nj6nGKhB+fmED70qpn6lEV1bvxX8
	EQjxg0foF75pZoDHrCWWXD8DSUz52nMgiXmVLTtw5ZyL8kS/G5Wn2fqwzWad22qgj7O3qTa+fic
	gLHVyTPAs4JQjp5/YD8sBLhxAIQHz7xH109n3vg/dJogE/PTJ2xIrcF8Jd08Rr9F20Wdts0xrU8
	jU/QUCi/SUMJUOWNPrsqhrCAq/yQtxvtU7BwB6Z9ftjzfVzgduvMHLqIb4qzKcP8dKHcgPRVkBB
	Mu3o10it/TV4juq88MgD7IVeYuZZggXcGGeJMwWWszY2/xWb1Dj+raj80/Lsba7tHBOVjKG7ZuS
	oaegAdAmO4d0q/mp1se6t6Dlkmhde3FtRGzp5ykyJlq9DKoNdi0Zzx35LBB9WDVq0GrbTTinbkx
	02CEMPSIbMmIdg//qjfBP7g0eOPArzx2CuKqNKM7sl1QNBLUD83VLS2dBtuunJqRzz3oEz03wGx
	D2hiaBnbuFpEj0CxY6zJC4t96ms8g1annvoUQBhVS3o8QQTeSZTFrIhFtMFqmuPtzdbtuMzv0Rj
	766sPfQtmxQHMd420iKNKnS1/CAG+1oPiAQsj5V8kjLNow==
X-Received: by 2002:a05:600d:82d3:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bb8880f0ebmr826062765e9.9.1796206260656;
        Wed, 02 Dec 2026 02:11:00 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:59 -0800 (PST)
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
Subject: [PATCH v15 30/35] crypto: amlogic: fix hasher request completion and DMA context
Date: Wed,  2 Dec 2026 11:10:31 +0100
Message-ID: <20261202101036.116145-10-jnieto.alaber@gmail.com>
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

Address the review findings on the hardware hasher:

  - Return 0 from meson_hasher_do_one_request() after finalizing the
    request; the crypto engine also completes the request when a negative
    value is returned, leading to a double completion (use-after-free).
  - Fetch the request context with ahash_request_ctx_dma(); the tfm
    request size is reserved with crypto_ahash_set_reqsize_dma() and the
    state/partial buffers are used for DMA.
  - Always unmap the partial buffer in meson_kick_hardware(), including on
    timeout/error.
  - Guard the request scatterlist mapping against a NULL req->src.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-hasher.c | 37 +++++++++++----------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-hasher.c b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
index 710dd413bd51..c8216de20784 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-hasher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
@@ -19,7 +19,7 @@ static int meson_sha_init(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memset(rctx, 0, sizeof(struct meson_hasher_req_ctx));
 
@@ -33,7 +33,7 @@ static int meson_sha_update(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine = tctx->mc->chanlist[rctx->flow].engine;
 
 	return crypto_transfer_hash_request_to_engine(engine, req);
@@ -43,7 +43,7 @@ static int meson_sha_final(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine = tctx->mc->chanlist[rctx->flow].engine;
 
 	rctx->final_req = true;
@@ -55,7 +55,7 @@ static int meson_sha_digest(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine;
 
 	memset(rctx, 0, sizeof(struct meson_hasher_req_ctx));
@@ -77,7 +77,7 @@ static int meson_hasher_req_map(struct ahash_request *req)
 	struct meson_dev *mc = tctx->mc;
 	int ret;
 
-	if (!req->nbytes)
+	if (!req->nbytes || !req->src)
 		return 0;
 
 	ret = dma_map_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE);
@@ -95,7 +95,7 @@ static void meson_hasher_req_unmap(struct ahash_request *req)
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 
-	if (!req->nbytes)
+	if (!req->nbytes || !req->src)
 		return;
 
 	dma_unmap_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE);
@@ -117,7 +117,7 @@ struct hasher_ctx {
 static bool meson_final(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	return !ctx->nbytes && rctx->final_req;
 }
@@ -127,7 +127,7 @@ static int meson_fill_partial_buffer(struct hasher_ctx *ctx, unsigned int len)
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_dev *mc = tctx->mc;
 	unsigned int blocksize = crypto_ahash_blocksize(tfm);
 	unsigned int copy;
@@ -163,7 +163,7 @@ static int meson_fill_partial_buffer(struct hasher_ctx *ctx, unsigned int len)
 static unsigned int meson_setup_data_descs(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
@@ -202,7 +202,7 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 	struct meson_flow *flow = &mc->chanlist[rctx->flow];
@@ -215,10 +215,11 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 					  msecs_to_jiffies(500));
 	if (ret == 0) {
 		dev_err(mc->dev, "DMA timeout for flow %d\n", rctx->flow);
-		return -EINVAL;
+		ret = -EINVAL;
 	} else if (ret < 0) {
 		dev_err(mc->dev, "Waiting for DMA completion is failed (%d)\n", ret);
-		return ret;
+	} else {
+		ret = 0;
 	}
 
 	if (rctx->partial_mapped) {
@@ -231,14 +232,14 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 
 	ctx->tloffset = 0;
 
-	return 0;
+	return ret;
 }
 
 static void meson_setup_state_descs(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 	struct meson_desc *desc;
@@ -266,7 +267,7 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 	struct ahash_request *req = ahash_request_cast(areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_dev *mc = tctx->mc;
 	struct hasher_ctx ctx = {
 		.tloffset = 0,
@@ -358,12 +359,12 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 	crypto_finalize_hash_request(engine, req, ret);
 	local_bh_enable();
 
-	return ret;
+	return 0;
 }
 
 static int meson_hasher_export(struct ahash_request *req, void *out)
 {
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memcpy(out, rctx, sizeof(*rctx));
 	return 0;
@@ -371,7 +372,7 @@ static int meson_hasher_export(struct ahash_request *req, void *out)
 
 static int meson_hasher_import(struct ahash_request *req, const void *in)
 {
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memcpy(rctx, in, sizeof(*rctx));
 	return 0;
-- 
2.47.3

