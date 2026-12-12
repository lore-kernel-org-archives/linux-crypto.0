Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065006;
	b=JuR52wDZ1/XFmzu1l/EZ5si9woNrtG+u8l9t7qRhRGdvxxP3cJfPL10rKAu5kcZz6XXK
	 /HQS6TSwqMdqaEkGzWByMgHGwEc0+ANqz88k/i2z4XwMB6+51mg5GE9lWXrFhslBJC4oe
	 Ti9qP8d+cNZgIFXvtO7mbxoNPr8uYpfYdmOiDh9PZ/r8URjLKoFubJa/n0TSE6vN1XAbB
	 0gkovAez4LbQu14Qjoknhi4TR5kKPokl02XTG0tH+VjRyfLvpwEiFKbd0+yGCGPa9RQey
	 sR68yysMu5LZZp8j4m6IpwcnZ7GHeaLBOnx6E89y58Q1EV9Whc7LWRN5uPKwxZguMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065006;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=5XZpIV7FD7jvTlvwS2yr2pcWDp3Pr4g9Li7oVslR3as=;
	b=EVtq4kMnYgZIwgVcS1H4lLw5LS7BThjaHS/8Rc+jaeTvuUw73MZssoYuE71IIcbBXtV5
	 waKJyy6zD3a8lkn+22eI2VsXNqF5rSbhhZYWIl+OtEMiXhGZpsRQfYVu7f+0zcY8l3UST
	 2j4aakxGu+OahPSCTyDkRn71xWdPGao6RMYkkqoowLytvh8XSfI8J51CWHckVECOtjCIz
	 r4tOZQG2go2gVPywb4xkm8vGVFhVIJeDpzHfqvA+4VYsN65A7oA0qfI4nsKvROgP/zpsz
	 dPJyF5wwOZrUlGN4FSYXpSOP8es0JoaQ35YEdInpyqNKV1Yh4PZ/0IQNucAgdxZ5tXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=h8Ar0m+j;
	arc=none smtp.remote-ip=195.10.208.52
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org [195.10.208.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E4D606A325;
	Sat, 12 Dec 2026 08:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E4D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=h8Ar0m+j
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA512)
	(No client certificate requested)
	by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jmg2D01nXzLmGH;
	Sat, 12 Dec 2026 09:43:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797064996;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5XZpIV7FD7jvTlvwS2yr2pcWDp3Pr4g9Li7oVslR3as=;
	b=h8Ar0m+j3aU6i6q9cm8MWzrgTonFbAhgWxu/uuj/yz1sIlRlUGUpLluhYztIk+AHP1cNxX
	jOTty9vjtvdEq/GjW//Yfz1gzjfSZdq5RXExRixUat6JCOjW5J0uIADDWwCKdkvc5mCKl7
	P50HyyjOW3Yhiqs+OkFhfXpqGnWlt5tR6277y1lz007Anrsh1T0cvxZFJ2WtqO5GHJ38Kj
	al7eOkWjPxJtCs0BHsZLlQP8qyC3np4XimY9hL7ckDO0QhjGJZ2N6JJxbl7klz//qd6QIF
	UMyr7mUqg1iv9QeNh3ivvsA0fKgeYk0gFsqx/nrn1VhDu84FnVVCogdEQ+C37w==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: linux-crypto@vger.kernel.org
Cc: Antoine Tenart <atenart@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nikita Zhandarovich <n.zhandarovich@fintech.ru>,
	Antonio Quartulli <antonio@openvpn.net>,
	Christian Marangi <ansuelsmth@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH crypto v3 2/2] crypto: safexcel - Map AEAD buffers with accurate DMA directions
Date: Sat, 12 Dec 2026 09:43:06 +0100
Message-ID: <9700eeb70e49358757490ed4daac6d973093858d.1797064549.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797064549.git.ralf@mandelbit.com>
References: <cover.1797064549.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jmg2D01nXzLmGH

Safexcel maps every entry of an in-place AEAD request with
DMA_BIDIRECTIONAL and every entry of an out-of-place destination with
DMA_FROM_DEVICE, even though the associated data is never written and a
decryption tag is input-only.

This is problematic on non-coherent systems because a small entry that
is not mapped DMA_TO_DEVICE is bounced through SWIOTLB (see
dma_kmalloc_needs_bounce), and unmapping it copies the bounce buffer
back with the CPU. If the entry shares a cache line with output in a
later entry, that copy dirties the stale cached line, and the cache
maintenance when unmapping the later entry writes it back over the
accelerator output. The request completes successfully, but its output
is corrupted.

ovpn hits this in place. It stores a packet as [AAD][tag][payload] and
describes it in logical order as [AAD][payload][tag], so the 8-byte AAD
entry shares a cache line with the start of the payload. On an MT7986
EIP97 (non-coherent Cortex-A53), the first 40, 8 or 38 payload bytes
were corrupted at data offsets 0, 32 and 66 modulo 128, even with a
single request in flight. Fragmented out-of-place encryption failed the
same way, also when the destination was mapped DMA_BIDIRECTIONAL.

Map an out-of-place destination only from past the AAD space reserved
in it, which the engine skips anyway, so that the rest is pure output
and keeps a single DMA_FROM_DEVICE mapping. In place, map each entry
DMA_TO_DEVICE if it holds no output and DMA_BIDIRECTIONAL otherwise.
Devices that need neither cache maintenance nor bouncing are not
affected, so they keep a single DMA_BIDIRECTIONAL mapping.

Fixes: f6beaea30487 ("crypto: inside-secure - authenc(hmac(sha256), cbc(aes)) support")
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
Changes since v2 https://lore.kernel.org/linux-crypto/b17181f83d18c6f7354eb1c17212b9347f7eb3e5.1796286347.git.ralf@mandelbit.com/
- Leave the reserved AAD of an out-of-place destination unmapped and map
  the rest with a single DMA_FROM_DEVICE mapping. (Sashiko)
- Use per-entry directions only when the device needs DMA syncs. This
  uses dma_dev_need_sync rather than dev_is_dma_coherent, which is
  internal to the DMA mapping code (dma-map-ops.h). (Sashiko)

Changes since v1 https://lore.kernel.org/linux-crypto/7bd0c89dd32e9712d7d08393842498698148064b.1789469436.git.ralf@mandelbit.com/
- Explain why DMA_BIDIRECTIONAL is not safe for small entries and name
  the affected in-tree caller. (Herbert)
- Move the test results to the cover letter.

 .../crypto/inside-secure/safexcel_cipher.c    | 135 ++++++++++++++++--
 1 file changed, 126 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/inside-secure/safexcel_cipher.c b/drivers/crypto/inside-secure/safexcel_cipher.c
index b9d8f5179de6..ef5358420a90 100644
--- a/drivers/crypto/inside-secure/safexcel_cipher.c
+++ b/drivers/crypto/inside-secure/safexcel_cipher.c
@@ -19,6 +19,7 @@
 #include <crypto/ghash.h>
 #include <crypto/md5.h>
 #include <crypto/poly1305.h>
+#include <crypto/scatterwalk.h>
 #include <crypto/sha1.h>
 #include <crypto/sha2.h>
 #include <crypto/sm3.h>
@@ -72,7 +73,14 @@ struct safexcel_cipher_req {
 	/* Number of result descriptors associated to the request */
 	unsigned int rdescs;
 	bool needs_inv;
+	/* in-place AEAD entries are mapped with per-entry directions */
+	bool aead_dirs;
 	int  nr_src, nr_dst;
+	unsigned int output_offset;
+	unsigned int output_len;
+	/* destination as mapped, past the AAD when out of place */
+	struct scatterlist *dst;
+	struct scatterlist dst_sg[2];
 };
 
 static int safexcel_skcipher_iv(struct safexcel_cipher_ctx *ctx, u8 *iv,
@@ -606,6 +614,68 @@ static int safexcel_context_control(struct safexcel_cipher_ctx *ctx,
 	return 0;
 }
 
+static enum dma_data_direction safexcel_aead_dma_dir(unsigned int offset,
+						     unsigned int len,
+						     unsigned int output_offset,
+						     unsigned int output_len)
+{
+	unsigned int end = offset + len;
+	unsigned int output_end = output_offset + output_len;
+
+	/* in place, an entry without output is only read by the engine */
+	if (!output_len || offset >= output_end || output_offset >= end)
+		return DMA_TO_DEVICE;
+
+	/* an entry holding output is read and then written by the engine */
+	return DMA_BIDIRECTIONAL;
+}
+
+static void safexcel_unmap_aead(struct device *dev, struct scatterlist *sgl,
+				int nents, unsigned int output_offset,
+				unsigned int output_len)
+{
+	struct scatterlist *sg;
+	unsigned int offset = 0;
+	int i;
+
+	for_each_sg(sgl, sg, nents, i) {
+		enum dma_data_direction dir;
+
+		dir = safexcel_aead_dma_dir(offset, sg->length, output_offset,
+					    output_len);
+		dma_unmap_page(dev, sg_dma_address(sg), sg_dma_len(sg), dir);
+		offset += sg->length;
+	}
+}
+
+static int safexcel_map_aead(struct device *dev, struct scatterlist *sgl,
+			     int nents, unsigned int output_offset,
+			     unsigned int output_len)
+{
+	struct scatterlist *sg;
+	unsigned int offset = 0;
+	int i;
+
+	for_each_sg(sgl, sg, nents, i) {
+		enum dma_data_direction dir;
+
+		dir = safexcel_aead_dma_dir(offset, sg->length, output_offset,
+					    output_len);
+		sg_dma_address(sg) = dma_map_page(dev, sg_page(sg), sg->offset,
+						  sg->length, dir);
+		if (dma_mapping_error(dev, sg_dma_address(sg)))
+			goto err_unmap;
+		sg_dma_len(sg) = sg->length;
+		offset += sg->length;
+	}
+
+	return nents;
+
+err_unmap:
+	safexcel_unmap_aead(dev, sgl, i, output_offset, output_len);
+	return 0;
+}
+
 static int safexcel_handle_req_result(struct safexcel_crypto_priv *priv, int ring,
 				      struct crypto_async_request *async,
 				      struct scatterlist *src,
@@ -643,9 +713,16 @@ static int safexcel_handle_req_result(struct safexcel_crypto_priv *priv, int rin
 	safexcel_complete(priv, ring);
 
 	if (src == dst) {
-		if (sreq->nr_src > 0)
-			dma_unmap_sg(priv->dev, src, sreq->nr_src,
-				     DMA_BIDIRECTIONAL);
+		if (sreq->nr_src > 0) {
+			if (sreq->aead_dirs)
+				safexcel_unmap_aead(priv->dev, src,
+						    sreq->nr_src,
+						    sreq->output_offset,
+						    sreq->output_len);
+			else
+				dma_unmap_sg(priv->dev, src, sreq->nr_src,
+					     DMA_BIDIRECTIONAL);
+		}
 	} else {
 		if (sreq->nr_src > 0)
 			dma_unmap_sg(priv->dev, src, sreq->nr_src,
@@ -735,6 +812,10 @@ static int safexcel_send_req(struct crypto_async_request *base, int ring,
 	 */
 	totlen = totlen_src;
 	queued = totlen_src;
+	if (ctx->aead) {
+		sreq->output_offset = assoclen;
+		sreq->output_len = totlen_dst - assoclen;
+	}
 
 	if (src == dst) {
 		sreq->nr_src = max(sreq->nr_src, sreq->nr_dst);
@@ -746,8 +827,22 @@ static int safexcel_send_req(struct crypto_async_request *base, int ring,
 			return -EINVAL;
 		}
 		if (sreq->nr_src > 0) {
-			src_mapped = dma_map_sg(priv->dev, src, sreq->nr_src,
-						DMA_BIDIRECTIONAL);
+			/*
+			 * Without cache maintenance or bouncing, the
+			 * directions make no difference.
+			 */
+			sreq->aead_dirs = ctx->aead &&
+					  dma_dev_need_sync(priv->dev);
+			if (sreq->aead_dirs)
+				src_mapped =
+					safexcel_map_aead(priv->dev, src,
+							  sreq->nr_src,
+							  sreq->output_offset,
+							  sreq->output_len);
+			else
+				src_mapped = dma_map_sg(priv->dev, src,
+							sreq->nr_src,
+							DMA_BIDIRECTIONAL);
 			if (!src_mapped)
 				return -EIO;
 		}
@@ -772,6 +867,16 @@ static int safexcel_send_req(struct crypto_async_request *base, int ring,
 			goto unmap;
 		}
 
+		if (ctx->aead) {
+			/*
+			 * The engine skips the AAD space reserved in the
+			 * destination, so leave it unmapped.
+			 */
+			dst = scatterwalk_ffwd(sreq->dst_sg, dst, assoclen);
+			totlen_dst -= assoclen;
+			sreq->nr_dst = sg_nents_for_len(dst, totlen_dst);
+		}
+
 		if (sreq->nr_dst > 0) {
 			dst_mapped = dma_map_sg(priv->dev, dst, sreq->nr_dst,
 						DMA_FROM_DEVICE);
@@ -781,6 +886,7 @@ static int safexcel_send_req(struct crypto_async_request *base, int ring,
 			}
 		}
 	}
+	sreq->dst = dst;
 
 	memcpy(ctx->base.ctxr->data, ctx->key, ctx->key_len);
 
@@ -840,6 +946,10 @@ static int safexcel_send_req(struct crypto_async_request *base, int ring,
 		safexcel_skcipher_token(ctx, iv, first_cdesc, atoken,
 					cryptlen);
 
+	/* an out-of-place destination is mapped from past the AAD */
+	if (src != dst)
+		assoclen = 0;
+
 	/* result descriptors */
 	for_each_sg(dst, sg, sreq->nr_dst, i) {
 		bool last = (i == sreq->nr_dst - 1);
@@ -911,9 +1021,16 @@ static int safexcel_send_req(struct crypto_async_request *base, int ring,
 		safexcel_ring_rollback_wptr(priv, &priv->ring[ring].cdr);
 unmap:
 	if (src == dst) {
-		if (src_mapped)
-			dma_unmap_sg(priv->dev, src, sreq->nr_src,
-				     DMA_BIDIRECTIONAL);
+		if (src_mapped) {
+			if (sreq->aead_dirs)
+				safexcel_unmap_aead(priv->dev, src,
+						    sreq->nr_src,
+						    sreq->output_offset,
+						    sreq->output_len);
+			else
+				dma_unmap_sg(priv->dev, src, sreq->nr_src,
+					     DMA_BIDIRECTIONAL);
+		}
 	} else {
 		if (src_mapped)
 			dma_unmap_sg(priv->dev, src, sreq->nr_src,
@@ -1023,7 +1140,7 @@ static int safexcel_aead_handle_result(struct safexcel_crypto_priv *priv,
 						 should_complete, ret);
 	} else {
 		err = safexcel_handle_req_result(priv, ring, async, req->src,
-						 req->dst,
+						 sreq->dst,
 						 req->cryptlen + crypto_aead_authsize(tfm),
 						 sreq, should_complete, ret);
 	}
-- 
2.56.1

