Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009414;
	b=bsLAXj0yL97rR6KjHERVluvOXgFsFhbWRhs8ylKqSlsTQ0tdxc7rtcX1VFebzLFQeoTq
	 MrGeyV6QADMKFlmqxqF7GLfpUJiWowR04RglCVsyi9cB8OCi/6GP15viKVioZ0woYK1Dn
	 FOcsf9r8Y6Q1gAu/jMZ8X7DtlzO9/BwalfMfafCtV0Rx9Tk5cs4w+FvEWsYf9hsUZ4smk
	 8mE1pwgZAjnJgJrXfS5vTXbZ+2STvNMzJ69iVO14OW9NPmIaPbpp6syp58TcQdcJL/3PC
	 LoRTCzoU5Tw8mQObgzv+G2wicKGT6sy2Q8ZSfr2vKFkpAEWWq4bDEHSyCslyK4Lw8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WnUjdaEHB+GnZ/GyF9qNiIGcT9R+Vdp4TWiA6lLKduQ=;
	b=V9dUPUh7A4rzAKSTrKYrXVBTT5KKtrsJOQXut3AWBP32FoCvgsSgv4RsBgpf8ECPNsQT
	 yBqhsBhmPEYGTejAdNmva9naReA5d3lARORlUYEQUV8R6JV+chX8QXt0y//B9kjXqNG1f
	 AbqGA2yizUvcxnQTLlcfyQ4AxpmNmfeoSqbovosE2U/VUNh58f5+fc/GXaBvX2kOuIvl4
	 6JWAH7SZZ7O1I9bSRKwez2NNdNyKLZTQIxnuwvW+8JRXFL0yqvnUGb9W0uoAZncNTZ38E
	 CryumLJHuRBvJLsxbj7mQdx5huIcw2DWhnBWnN4bhGECu5kegJ/SwAVmn/gkM55XEjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwBjXNdb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F37A606A31D;
	Fri, 11 Dec 2026 17:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwBjXNdb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86ABF1F01563;
	Fri, 11 Dec 2026 17:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009414;
	bh=WnUjdaEHB+GnZ/GyF9qNiIGcT9R+Vdp4TWiA6lLKduQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OwBjXNdbq4+jFWX8wsjgeI8WGwmtos7x9mnaqbKacmNkLeO7yc7LO35mNfAEZlpLj
	 KC+BqflnmO7tqnJ80NCWnYlgrVFkk2solbM3hghGqzfH8iporCGAfR8HXomKEl+rrD
	 WpHFzq9v6iBRQjgLyaeSyfdUGPRRnlqNich5lTH/TE7xIfS6AJ6lU8uxD2UpGVrbxV
	 E86H4g2bIaIWh/0PHdImdQzdWilX01l/AooabOqm7fBZIzFIu4etHyeW2urU6Iex41
	 P9poJKi2RKOQAi0xEkRVE0I2Qsj0BFjIyeCKQPmvsWxVzXJCYzFSsSFe7mVwzuw5og
	 q0ZTvLimytnGw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Paul Louvel <paul.louvel@bootlin.com>,
	Evgeniy Polyakov <johnpol@2ka.mipt.ru>,
	Kim Phillips <kim.phillips@freescale.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 11/12] crypto: talitos - Check dma_map_sg() return values in common_nonsnoop()
Date: Fri, 11 Dec 2026 17:14:18 +0000
Message-ID: <20261211171522.144882-12-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211171522.144882-1-lee@kernel.org>
References: <20261211171522.144882-1-lee@kernel.org>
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

common_nonsnoop() ignores zero returns from dma_map_sg() when mapping the
source and destination scatterlists, and discards the mapped entry count
for the destination scatterlist.  On DMA mapping failure, descriptors are
submitted with unmapped DMA addresses.

Check both dma_map_sg() calls, capture the mapped destination count, and
unwind any prior DMA mappings and the extended descriptor before returning
-ENOMEM.

Fixes: 6a1e8d14156d ("crypto: talitos - making mapping helpers more generic")
Closes: https://sashiko.dev/#/bug/linux-cfa763b6-400d-4208-9e2f-e96c3d4b7801
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/crypto/talitos.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/talitos.c b/drivers/crypto/talitos.c
index 443b3da7260b..ac5bdbebd391 100644
--- a/drivers/crypto/talitos.c
+++ b/drivers/crypto/talitos.c
@@ -1706,13 +1706,18 @@ static int common_nonsnoop(struct talitos_edesc *edesc,
 	to_talitos_ptr(&desc->ptr[2], ctx->dma_key, ctx->keylen, is_sec1);
 
 	sg_count = edesc->src_nents ?: 1;
-	if (is_sec1 && sg_count > 1)
+	if (is_sec1 && sg_count > 1) {
 		sg_copy_to_buffer(areq->src, sg_count, edesc->buf,
 				  cryptlen);
-	else
+	} else {
 		sg_count = dma_map_sg(dev, areq->src, sg_count,
 				      (areq->src == areq->dst) ?
 				      DMA_BIDIRECTIONAL : DMA_TO_DEVICE);
+		if (!sg_count) {
+			ret = -ENOMEM;
+			goto err_unmap;
+		}
+	}
 	/*
 	 * cipher in
 	 */
@@ -1723,9 +1728,15 @@ static int common_nonsnoop(struct talitos_edesc *edesc,
 
 	/* cipher out */
 	if (areq->src != areq->dst) {
-		sg_count = edesc->dst_nents ? : 1;
-		if (!is_sec1 || sg_count == 1)
-			dma_map_sg(dev, areq->dst, sg_count, DMA_FROM_DEVICE);
+		sg_count = edesc->dst_nents ?: 1;
+		if (!is_sec1 || sg_count == 1) {
+			sg_count = dma_map_sg(dev, areq->dst, sg_count,
+					      DMA_FROM_DEVICE);
+			if (!sg_count) {
+				ret = -ENOMEM;
+				goto err_unmap_src;
+			}
+		}
 	}
 
 	ret = talitos_sg_map(dev, areq->dst, cryptlen, edesc, &desc->ptr[4],
@@ -1749,6 +1760,19 @@ static int common_nonsnoop(struct talitos_edesc *edesc,
 		kfree(edesc);
 	}
 	return ret;
+
+err_unmap_src:
+	if (!is_sec1 || (edesc->src_nents ?: 1) == 1)
+		dma_unmap_sg(dev, areq->src, edesc->src_nents ?: 1,
+			     DMA_TO_DEVICE);
+err_unmap:
+	if (ivsize)
+		dma_unmap_single(dev, edesc->iv_dma, ivsize, DMA_TO_DEVICE);
+	if (edesc->dma_len)
+		dma_unmap_single(dev, edesc->dma_link_tbl, edesc->dma_len,
+				 DMA_BIDIRECTIONAL);
+	kfree(edesc);
+	return ret;
 }
 
 static struct talitos_edesc *skcipher_edesc_alloc(struct skcipher_request *
-- 
2.56.1.987.g2ec0ab4260-goog

