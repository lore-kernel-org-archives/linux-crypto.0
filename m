Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420902;
	b=LW6gIlYh0zQcLqZ74R68/33RHG9oqAG0gB5OS8KqMZlnJD32XgXEDTsv6WXlcLRatta0
	 nXgtFa/nl80mUe0kyXE6JPOX0wGMmwsXZNtCswmMTBQTFEwnIgcPEfeJ5qisoBFcyoPZc
	 kRAU7xFBl5Wxfx9QsWZWLS1PcBxrN6fxo2M0yF6rfx0myNdWEQifVQrbk6BTwl9kGCZOh
	 2dp4XhShRoi3ZFRrxuJN1PBUnwIqhLRzhF+dx5zeOA1kRVWzxYLcArMGaDOcBr84a2YXb
	 hEj3em4dY7aUZFAv+KtPmQpO05eZMk06Rf4VBDPSC/f4zX5QA2sl2GOqMb1oe8T3Tvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fzlnvoPERNcY6UEbTC0HEow8Th4OP5suEvREMsroK1U=;
	b=FFwHBgqTBGNH1uOypjFiXnQMIu23s5BUhIIqnVDA2/VUc5S6hU74h0Pvf3Ll8VOHBP6A
	 /yEvvY2VNHJ51WbTBL7sqzvTZ8jTPH6YYrixTHrNZi6NC55oMVl4b/UltqkxavEBpXzxl
	 4UTe07k3sNjHTRjpYSZpc6JS1Ir9yab1wOHZlj+iA0P/zQAGF9HgnPGMY0bZhGDjhNxKm
	 Jeq2RVGcJXFByhCFIrIASxdS+qk+rWFrjFjPlyQhfxgxAAjUbi+6De34LrX2kn1TSQNFC
	 ZlSIcLpIiwyPgpFA8N3YEvRQUlWcZof3s4ec4OSlvjRDG3D0nvQWjb9KQNrZWvpvgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yhl5WblE;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E685B606A32D
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 11:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E685B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yhl5WblE
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ccca948203aso896858a12.3
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 03:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797420901; x=1798025701; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzlnvoPERNcY6UEbTC0HEow8Th4OP5suEvREMsroK1U=;
        b=Yhl5WblE2K2nchP+QrreIy6J4OyQo4FX6HGiaWDMj3T9sdhGJK0eP9Lyi+RGEHITl3
         yYR3GpYEyuWUFBdTwqreb/c0vetJCG7eAL6QfWk/BTaq8dL9qgmeMi8pq/nHWSZs0Tuh
         MyHY+Hqx5Ymf97ojXGJf3H+NP5BSdSIT+WpxiNYUJuMx4fEDAe4wA3spZ3LJBmDJva7Q
         9CVaHmTS59ubP4N9iJSBsTuWhKj8Qh5dLoCy69yXpd2StuSXkhlsncLHHY081MAX2eq2
         /FUUHqpZ5fiH3zLSP+N709gXdL+KdmbgWE2x/hcPIuUa49T4UM9z4MLqyp5fVCVkWOAI
         DU5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420901; x=1798025701;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzlnvoPERNcY6UEbTC0HEow8Th4OP5suEvREMsroK1U=;
        b=HpHlFfH4RkAQEqnRDaUzgB4UXomTCTr+vDvKLhT45V4edgUxGjk4K/1OrovWTOXNyY
         ZLB2V1NlqRNs2vClyNbO80wnT4q+g2Gzjg7za9yoA0M7bSgUIcLJILP9Ai9tmPwhkElP
         tWn/1+CzRViXwfrBn49YtYO7SytBY2lmhPZOn0K0Ofj85yKWKQfTbH4m67umF2cnrPgV
         xknm9/chsWfXCYcMAoI/rf9Vlkt0+AmXGoQoR9rsUgQbARAaaQ+cQMnoG/x7xlGii/0K
         oYUqjKDqQ3/mkylreRKDYC+BMgYs1b8z4oLa+6DTdxVaV+7InKrZ+3YTJAZ5zut2bigB
         u9tg==
X-Gm-Message-State: AB4q+uEPugplgrcHbLS1GEjK1ejsOBYmCzpUj1uqxPAscOOnaHLQkg2b
	gM0A+dNTUXkwac8jnYg5by15Br1JaevrtArLo50k7XIj9oci+5X6ZLvV
X-Gm-Gg: AZFdTZcb4ZBmOQMMmsF5M84dtuKeAh50TeuTAzh2ZyFOtVzEcKmwBGSua1+HfVNWECA
	BjGutbAO03KJaLdrUZdomZR9xueegsSlhjlpUqh5hn3qWTYe8OgBkSB1MIgtY+7F69lIiUsL5gD
	dCORiAAkUNpmQ1uJo4cg/148CUQlusgOAgPokQEFDfioeMeJPNKyUaSMQd3TjXnvds28PFOhyi9
	86sJitrVwb6qEHyVyzIXQC5jHuPDptFKzJSyddy0hLhUTQCCP5Qo/nuijcS6ocriZsKXEuD5vl+
	tA5jf4dfp/MYBvdMA20z5zjjBFN9Y1683K39dAlmENCeV1v9vzUNSfdBLRtPTO7JSh3z5BbNjLX
	UNAKwAuxpDd5WKK4tbyO6MtOeXuYJn+bZZ02nbTGkvpx3evunOJK47Kh6jlapTLwWFY7/CDzSsa
	GYe+sHQ8lja327FrrpNQbbMue9OiSRHJz+lhZo41tipBC+N91Zxuer8Nf1a4c9MvAvIvt1luRW0
	+hPSYTeoxydgAqTwA5go2K6h7bvcpXdffo0QWGsHYEJOc0QzNk7mbBjOHcM8AXFBa7B44RBM/e/
	M/H/2qOIz/0T5pg+KDxtTg8vCrroiX7aPYFuvYaF3HcweizL819Uq1Hm
X-Received: by 2002:a17:903:fab:b0:2f5:323b:cb50 with SMTP id d9443c01a7336-2f5323bccbdmr7582055ad.42.1797420901141;
        Wed, 16 Dec 2026 03:35:01 -0800 (PST)
Received: from [127.0.1.1] ([2001:fb1:d9:ff42:dddf:39c6:d718:98e9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm48720735ad.28.2026.12.16.03.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:35:00 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Date: Wed, 16 Dec 2026 18:34:25 +0700
Subject: [PATCH 1/4] crypto: sun8i-ce - enable hardware hash padding on
 H6/H616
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
Message-Id: <20261216-hmac-v1-1-c8228105579b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797420894; l=8942;
 i=woradorn.laon@gmail.com; s=20261216; h=from:subject:message-id;
 bh=u7C/QDOyKKAJybVlFOkWaYlSpZPcxy9xQ68KOm/7DWE=;
 b=9n+zXBn+O3iF4Ct15IhxPOBMqkQgWPpvH0ZVUjzrdA8661lZkJBaeIVl5Hg04EuJ7dBIHUhVc
 1B0TIXdYdpZAmom9lyaKLCdja+4VRjrwcsS68Xwk60bdWRKPXm1pIIe
X-Developer-Key: i=woradorn.laon@gmail.com; a=ed25519;
 pk=09CG5tPzKdbxTZ2p/lBj8R4qtV1fkOfvb7kxtXCzPdw=

Allwinner H6/H616 Crypto Engine supports hardware hash padding, which
avoids CPU software padding. This also allows the driver to utilize all
MAX_SG (8) source scatterlist entries instead of MAX_SG - 1 (7).

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  2 +
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 92 +++++++++++++++--------
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h      | 13 +++-
 3 files changed, 76 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 21762bd408e5..4228f0f4197d 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -78,6 +78,7 @@ static const struct ce_variant ce_h6_variant = {
 	.cipher_t_dlen_in_bytes = true,
 	.hash_t_dlen_in_bits = true,
 	.trng_t_dlen_in_bytes = true,
+	.hash_hardware_padding = true,
 	.ce_clks = {
 		{ "bus", 0, 200000000 },
 		{ "mod", 300000000, 0 },
@@ -99,6 +100,7 @@ static const struct ce_variant ce_h616_variant = {
 	.hash_t_dlen_in_bits = true,
 	.trng_t_dlen_in_bytes = true,
 	.needs_word_addresses = true,
+	.hash_hardware_padding = true,
 	.ce_clks = {
 		{ "bus", 0, 200000000 },
 		{ "mod", 300000000, 0 },
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index d01594353d9a..e7f8cbbd6d86 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -201,8 +201,10 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
 	struct sun8i_ce_alg_template *algt;
 	struct scatterlist *sg;
+	int max_sg;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+	max_sg = MAX_SG - !algt->ce->variant->hash_hardware_padding;
 
 	if (areq->nbytes == 0) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
@@ -210,8 +212,8 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 
 		return true;
 	}
-	/* we need to reserve one SG for padding one */
-	if (sg_nents_for_len(areq->src, areq->nbytes) > MAX_SG - 1) {
+	/* Without hardware padding we need to reserve one SG for padding */
+	if (sg_nents_for_len(areq->src, areq->nbytes) > max_sg) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
 			algt->stat_fb_maxsg++;
 
@@ -326,9 +328,11 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	u32 common;
 	u64 byte_count;
 	__le32 *bf;
+	__le64 *total_length;
 	int j, i, todo;
 	u64 bs;
 	int digestsize;
+	bool hardware_padding;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
 	ce = algt->ce;
@@ -341,6 +345,9 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 		digestsize = SHA512_DIGEST_SIZE;
 
 	bf = (__le32 *)rctx->pad;
+	total_length = rctx->total_length;
+
+	hardware_padding = ce->variant->hash_hardware_padding;
 
 	if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
 		algt->stat_req++;
@@ -352,6 +359,10 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	cet->t_id = cpu_to_le32(rctx->flow);
 	common = ce->variant->alg_hash[algt->ce_algo_id];
 	common |= CE_COMM_INT;
+
+	if (hardware_padding)
+		common |= CE_COMM_HASH_LAST;
+
 	cet->t_common_ctl = cpu_to_le32(common);
 
 	cet->t_sym_ctl = 0;
@@ -392,34 +403,50 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	byte_count = areq->nbytes;
 	j = 0;
 
-	switch (algt->ce_algo_id) {
-	case CE_ID_HASH_MD5:
-		j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
-		break;
-	case CE_ID_HASH_SHA1:
-	case CE_ID_HASH_SHA224:
-	case CE_ID_HASH_SHA256:
-		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
-		break;
-	case CE_ID_HASH_SHA384:
-	case CE_ID_HASH_SHA512:
-		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
-		break;
-	}
-	if (!j) {
-		err = -EINVAL;
-		goto err_unmap_result;
-	}
+	if (hardware_padding) {
+		total_length[0] = cpu_to_le64(byte_count << 3);
+		total_length[1] = 0;
+
+		/* 64-bit length for 64-bytes blocks, 128-bit for 128-byte blocks */
+		rctx->total_length_len = bs / 8;
+		rctx->addr_total_length = dma_map_single(ce->dev, total_length,
+			rctx->total_length_len, DMA_TO_DEVICE);
+		if (dma_mapping_error(ce->dev, rctx->addr_total_length)) {
+			dev_err(ce->dev, "DMA map total length\n");
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
+		cet->t_key = desc_addr_val_le32(ce, rctx->addr_total_length);
+	} else {
+		switch (algt->ce_algo_id) {
+		case CE_ID_HASH_MD5:
+			j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
+			break;
+		case CE_ID_HASH_SHA1:
+		case CE_ID_HASH_SHA224:
+		case CE_ID_HASH_SHA256:
+			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
+			break;
+		case CE_ID_HASH_SHA384:
+		case CE_ID_HASH_SHA512:
+			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
+			break;
+		}
+		if (!j) {
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
 
-	rctx->pad_len = j * 4;
-	rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
-					DMA_TO_DEVICE);
-	cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
-	cet->t_src[i].len = cpu_to_le32(j);
-	if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
-		dev_err(ce->dev, "DMA error on padding SG\n");
-		err = -EINVAL;
-		goto err_unmap_result;
+		rctx->pad_len = j * 4;
+		rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
+						DMA_TO_DEVICE);
+		cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
+		cet->t_src[i].len = cpu_to_le32(j);
+		if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
+			dev_err(ce->dev, "DMA error on padding SG\n");
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
 	}
 
 	if (ce->variant->hash_t_dlen_in_bits)
@@ -448,7 +475,12 @@ static void sun8i_ce_hash_unprepare(struct ahash_request *areq,
 	struct sun8i_ce_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	struct sun8i_ce_dev *ce = ctx->ce;
 
-	dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
+	if (ce->variant->hash_hardware_padding)
+		dma_unmap_single(ce->dev, rctx->addr_total_length, rctx->total_length_len,
+				DMA_TO_DEVICE);
+	else
+		dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
+
 	dma_unmap_single(ce->dev, rctx->addr_res, rctx->result_len,
 			 DMA_FROM_DEVICE);
 	dma_unmap_sg(ce->dev, areq->src, rctx->nr_sgs, DMA_TO_DEVICE);
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 468d99bf5bf6..60fdba963023 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -37,6 +37,7 @@
 #define CE_ENCRYPTION		0
 #define CE_DECRYPTION		BIT(8)
 
+#define CE_COMM_HASH_LAST	BIT(15)
 #define CE_COMM_INT		BIT(31)
 
 /* ce_task symmetric */
@@ -131,6 +132,7 @@ struct ce_clock {
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @hash_hardware_padding: Does the hardware support hash auto-padding
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register
  * @trng:	The CE_ALG_XXX value for the TRNG
@@ -143,6 +145,7 @@ struct ce_variant {
 	bool hash_t_dlen_in_bits;
 	bool trng_t_dlen_in_bytes;
 	bool needs_word_addresses;
+	bool hash_hardware_padding;
 	struct ce_clock ce_clks[CE_MAX_CLOCKS];
 	int esr;
 	unsigned char trng;
@@ -298,20 +301,28 @@ struct sun8i_ce_hash_tfm_ctx {
  * @nr_sgs: number of entries in the source scatterlist
  * @result_len: result length in bytes
  * @pad_len: padding length in bytes
+ * @total_length_len: total length buffer size in bytes (8 or 16)
  * @addr_res: DMA address of the result buffer, returned by dma_map_single()
  * @addr_pad: DMA address of the padding buffer, returned by dma_map_single()
+ * @addr_total_length: DMA address of the total length buffer, returned by dma_map_single()
  * @result: per-request result buffer
  * @pad: per-request padding buffer (up to 2 blocks)
+ * @total_length: per-request message bit-length buffer for hardware padding
  */
 struct sun8i_ce_hash_reqctx {
 	int flow;
 	int nr_sgs;
 	size_t result_len;
 	size_t pad_len;
+	size_t total_length_len;
 	dma_addr_t addr_res;
 	dma_addr_t addr_pad;
+	dma_addr_t addr_total_length;
 	u8 result[CE_MAX_HASH_DIGEST_SIZE] __aligned(CRYPTO_DMA_ALIGN);
-	u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
+	union {
+		u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
+		__le64 total_length[2];
+	} __aligned(CRYPTO_DMA_ALIGN);
 	struct ahash_request fallback_req; // keep at the end
 };
 

-- 
2.53.0

